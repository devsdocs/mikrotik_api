import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/ros_error.dart';
import '../models/ros_response.dart';

/// RouterOS REST API client (HTTP/HTTPS, available from RouterOS v7.1beta4).
///
/// Wraps the JSON-over-HTTP interface exposed at `<base>/rest/`.
///
/// Usage:
/// ```dart
/// final client = RestClient(
///   host: '192.168.88.1',
///   username: 'admin',
///   password: '',
///   useHttps: true,
///   ignoreCertificate: true,  // for self-signed certs in dev
/// );
///
/// final records = await client.get('/ip/address');
/// for (final r in records) print(r);
///
/// await client.put('/ip/address', {'address': '10.0.0.1/24', 'interface': 'ether1'});
/// ```
class RestClient {
  /// Router IP or hostname.
  final String host;

  /// Port — defaults to 443 (HTTPS) or 80 (HTTP).
  final int port;

  /// Use HTTPS. Recommended; required before RouterOS v7.9.
  final bool useHttps;

  /// Accept self-signed / untrusted TLS certificates.
  /// Only for development/testing; do NOT set true in production.
  final bool ignoreCertificate;

  final String _username;
  final String _password;

  late final http.Client _httpClient;

  RestClient({
    required this.host,
    required this._username,
    required this._password,
    int? port,
    this.useHttps = true,
    this.ignoreCertificate = false,
    http.Client? httpClient,
  }) : port = port ?? (useHttps ? 443 : 80) {
    _httpClient = httpClient ?? _buildClient();
  }

  http.Client _buildClient() {
    // For Dart IO: a custom HttpClient that optionally skips cert verification.
    // Using http.Client() directly works for verified certs; for self-signed
    // the caller should pass a pre-configured httpClient.
    return http.Client();
  }

  // ── URL construction ───────────────────────────────────────────────────────

  Uri _uri(String path, [Map<String, String>? queryParams]) {
    // path should be like /ip/address  → becomes  rest/ip/address
    final clean = path.startsWith('/') ? path.substring(1) : path;
    final segments = ['rest', ...clean.split('/').where((s) => s.isNotEmpty)];

    if (useHttps) {
      return Uri.https('$host:$port', '/${segments.join('/')}', queryParams);
    }
    return Uri.http('$host:$port', '/${segments.join('/')}', queryParams);
  }

  Map<String, String> get _authHeader {
    final credentials = base64Encode(utf8.encode('$_username:$_password'));
    return {
      'Authorization': 'Basic $credentials',
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  // ── HTTP verbs ─────────────────────────────────────────────────────────────

  /// **GET** — retrieves one or more records.
  ///
  /// [path] is the menu path, e.g. `/ip/address`.
  /// Append the record ID or name to fetch a single item, e.g. `/ip/address/*1`.
  /// [filter] maps query-string filter params, e.g. `{'dynamic': 'true'}`.
  /// [proplist] limits returned properties.
  Future<List<Map<String, dynamic>>> get(
    String path, {
    Map<String, String> filter = const {},
    List<String> proplist = const [],
  }) async {
    final params = <String, String>{...filter};
    if (proplist.isNotEmpty) params['.proplist'] = proplist.join(',');

    final uri = _uri(path, params.isEmpty ? null : params);
    final resp = await _httpClient.get(uri, headers: _authHeader);
    return _parseList(resp);
  }

  /// **PATCH** — updates a single record.
  ///
  /// [path] must include the record ID, e.g. `/ip/address/*3`.
  /// [fields] are the properties to update.
  /// Returns the updated record.
  Future<Map<String, dynamic>> patch(
    String path,
    Map<String, dynamic> fields,
  ) async {
    final uri = _uri(path);
    final resp = await _httpClient.patch(
      uri,
      headers: _authHeader,
      body: jsonEncode(fields),
    );
    return _parseObject(resp);
  }

  /// **PUT** — creates a new record.
  ///
  /// [path] is the menu path, e.g. `/ip/address`.
  /// [fields] are the properties for the new record.
  /// Returns the created record.
  Future<Map<String, dynamic>> put(
    String path,
    Map<String, dynamic> fields,
  ) async {
    final uri = _uri(path);
    final resp = await _httpClient.put(
      uri,
      headers: _authHeader,
      body: jsonEncode(fields),
    );
    return _parseObject(resp);
  }

  /// **DELETE** — removes a record.
  ///
  /// [path] must include the record ID, e.g. `/ip/address/*9`.
  Future<void> delete(String path) async {
    final uri = _uri(path);
    final resp = await _httpClient.delete(uri, headers: _authHeader);
    _checkStatus(resp);
  }

  /// **POST** — calls any console command.
  ///
  /// This is the most versatile method; it maps to the underlying binary API.
  /// [path] is the full command path, e.g. `/ip/address/print`.
  /// [params] are the command parameters; use `.proplist` and `.query` keys for
  /// the special API attributes.
  ///
  /// Returns either a list of records or a single object, wrapped as a
  /// [RosResponse].
  Future<RosResponse> post(
    String path, [
    Map<String, dynamic> params = const {},
  ]) async {
    final uri = _uri(path);
    final resp = await _httpClient.post(
      uri,
      headers: _authHeader,
      body: jsonEncode(params),
    );
    _checkStatus(resp);

    final body = resp.body.trim();
    if (body.isEmpty || body == '[]') {
      return const RosResponse(
        records: [],
        doneAttributes: {},
        rawSentences: [],
      );
    }

    final decoded = jsonDecode(body);
    if (decoded is List) {
      final records = decoded.cast<Map<String, dynamic>>().map((m) {
        return m.map((k, v) => MapEntry(k, v?.toString() ?? ''));
      }).toList();
      return RosResponse(
        records: records,
        doneAttributes: const {},
        rawSentences: const [],
      );
    }
    if (decoded is Map<String, dynamic>) {
      // Single object (done with data)
      final attrs = decoded.map((k, v) => MapEntry(k, v?.toString() ?? ''));
      return RosResponse(
        records: [attrs],
        doneAttributes: attrs,
        rawSentences: const [],
      );
    }

    return const RosResponse(records: [], doneAttributes: {}, rawSentences: []);
  }

  // ── Parse helpers ──────────────────────────────────────────────────────────

  List<Map<String, dynamic>> _parseList(http.Response resp) {
    _checkStatus(resp);
    final decoded = jsonDecode(resp.body);
    if (decoded is List) return decoded.cast<Map<String, dynamic>>();
    if (decoded is Map<String, dynamic>) return [decoded];
    return [];
  }

  Map<String, dynamic> _parseObject(http.Response resp) {
    _checkStatus(resp);
    final decoded = jsonDecode(resp.body);
    if (decoded is Map<String, dynamic>) return decoded;
    throw RosApiException(
      'Expected JSON object, got ${decoded.runtimeType}',
      category: resp.statusCode,
    );
  }

  void _checkStatus(http.Response resp) {
    if (resp.statusCode >= 200 && resp.statusCode < 300) return;

    String message = 'HTTP ${resp.statusCode}';
    String? detail;

    if (resp.body.isNotEmpty) {
      try {
        final body = jsonDecode(resp.body) as Map<String, dynamic>;
        message = body['message']?.toString() ?? message;
        detail = body['detail']?.toString();
      } catch (_) {
        // Non-JSON error body
        detail = resp.body;
      }
    }

    throw RosApiException(message, category: resp.statusCode, detail: detail);
  }

  void close() => _httpClient.close();
}
