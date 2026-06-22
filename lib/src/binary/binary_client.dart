import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'dart:convert';

import '../models/ros_error.dart';
import '../models/ros_response.dart';
import '../models/ros_sentence.dart';
import '../version.dart';
import 'sentence_builder.dart';
import 'sentence_reader.dart';

/// Low-level RouterOS binary API client (TCP port 8728 / 8729 with TLS).
///
/// Supports all RouterOS versions including pre-6.43 MD5 challenge-response
/// authentication and post-6.43 plain-text password login.
///
/// Usage:
/// ```dart
/// final client = BinaryClient(host: '192.168.88.1');
/// await client.connect(username: 'admin', password: '');
///
/// final response = await client.call('/ip/address/print');
/// for (final record in response.records) {
///   print(record);
/// }
///
/// await client.disconnect();
/// ```
class BinaryClient {
  /// Router IP or hostname.
  final String host;

  /// API port — defaults to 8728 (plain) or 8729 (TLS).
  final int port;

  /// Use TLS (port 8729). If [true] and no [securityContext] is given,
  /// the certificate is accepted without validation (useful for self-signed).
  final bool useTls;

  /// Optional TLS context for certificate pinning / custom CAs.
  final SecurityContext? securityContext;

  /// Connection timeout.
  final Duration connectTimeout;

  /// Optional known RouterOS version used to choose the login method.
  /// If `null` the client auto-detects by trying the post-6.43 method first.
  RouterOsVersion? routerOsVersion;

  Socket? _socket;
  SentenceReader? _reader;

  // Tag counter for concurrent commands.
  int _nextTag = 1;

  // Map from tag → completer that resolves when !done is received.
  final _pending = <int, _PendingCommand>{};

  // Subscription to the sentence stream.
  StreamSubscription<RosSentence>? _sub;

  bool _connected = false;

  BinaryClient({
    required this.host,
    int? port,
    this.useTls = false,
    this.securityContext,
    this.connectTimeout = const Duration(seconds: 10),
    this.routerOsVersion,
  }) : port = port ?? (useTls ? 8729 : 8728);

  /// Whether the connection is active and authenticated.
  bool get isConnected => _connected;

  // ── Connection lifecycle ────────────────────────────────────────────────────

  /// Connects to the router and authenticates with [username] / [password].
  ///
  /// Throws [RosConnectionException] on network errors and
  /// [RosAuthException] when credentials are rejected.
  Future<void> connect({required String username, String password = ''}) async {
    if (_connected) return;

    try {
      if (useTls) {
        final ctx = securityContext ?? SecurityContext.defaultContext;
        _socket = await SecureSocket.connect(
          host,
          port,
          context: ctx,
          onBadCertificate: securityContext == null ? (_) => true : null,
          timeout: connectTimeout,
        );
      } else {
        _socket = await Socket.connect(host, port, timeout: connectTimeout);
      }
    } on SocketException catch (e) {
      throw RosConnectionException(
        'Failed to connect to $host:$port',
        cause: e,
      );
    }

    _reader = SentenceReader(_socket!);

    _sub = _reader!.sentences.listen(
      _onSentence,
      onError: _onStreamError,
      onDone: _onStreamDone,
    );

    await _login(username, password);
    _connected = true;
  }

  /// Closes the connection gracefully.
  Future<void> disconnect() async {
    _connected = false;
    await _sub?.cancel();
    await _reader?.close();
    _socket?.destroy();
    _socket = null;
    // Fail any pending commands.
    for (final pending in _pending.values) {
      pending.completer.completeError(
        const RosConnectionException('Connection closed'),
      );
    }
    _pending.clear();
  }

  // ── Public API ──────────────────────────────────────────────────────────────

  /// Sends a command and waits for the full response (`!done` or `!trap`).
  ///
  /// [command] should be a RouterOS path like `/ip/address/print`.
  /// [attributes] is a map of `=name=value` pairs.
  /// [queries] is a list of raw query words (without the leading `?`).
  /// [proplist] limits the returned properties.
  ///
  /// Throws [RosApiException] on `!trap`, [RosConnectionException] on network
  /// errors.
  Future<RosResponse> call(
    String command, {
    Map<String, String> attributes = const {},
    List<String> queries = const [],
    List<String> proplist = const [],
    int? tag,
  }) async {
    _assertConnected();

    final effectiveTag = tag ?? _nextTag++;
    final builder = SentenceBuilder().addCommand(command);

    for (final entry in attributes.entries) {
      builder.addAttribute(entry.key, entry.value);
    }
    for (final q in queries) {
      if (q.startsWith('#')) {
        builder.addQueryOp(q.substring(1));
      } else {
        final opAndRest = _parseQueryWord(q);
        builder.addRaw('?$opAndRest');
      }
    }
    builder.addProplist(proplist);
    builder.addTag(effectiveTag);

    final pending = _PendingCommand(effectiveTag);
    _pending[effectiveTag] = pending;

    _writeBytes(builder.build());

    return pending.completer.future;
  }

  /// Sends a `/cancel` for the given [tag].
  Future<void> cancel(int tag) async {
    _assertConnected();
    final bytes = SentenceBuilder()
        .addCommand('/cancel')
        .addAttribute('tag', '$tag')
        .addTag(_nextTag++)
        .build();
    _writeBytes(bytes);
  }

  // ── Login ──────────────────────────────────────────────────────────────────

  Future<void> _login(String username, String password) async {
    // Determine which login scheme to use:
    //   - post-6.43: single sentence with =name= and =password= (plain text)
    //   - pre-6.43 : two-step MD5 challenge-response
    //
    // If the version is unknown, try post-6.43 first; fall back to pre-6.43
    // when the router returns an error.
    final version = routerOsVersion;

    if (version == null || version.usesPlainTextLogin) {
      final success = await _loginPlainText(username, password);
      if (success) return;
      if (version != null) {
        // Version is explicitly set but login failed.
        throw RosAuthException('Authentication failed for user "$username"');
      }
      // Version unknown — fall through to legacy login.
    }

    await _loginLegacy(username, password);
  }

  /// Post-6.43 single-round plain-text login.
  Future<bool> _loginPlainText(String username, String password) async {
    final tag = _nextTag++;
    final pending = _PendingCommand(tag);
    _pending[tag] = pending;

    final bytes = SentenceBuilder()
        .addCommand('/login')
        .addAttribute('name', username)
        .addAttribute('password', password)
        .addTag(tag)
        .build();

    _writeBytes(bytes);

    try {
      final response = await pending.completer.future;
      return response.isSuccess;
    } on RosApiException {
      return false;
    }
  }

  /// Pre-6.43 two-step MD5 challenge-response login.
  Future<void> _loginLegacy(String username, String password) async {
    // Step 1: send /login to get the challenge.
    final challengeTag = _nextTag++;
    final pending1 = _PendingCommand(challengeTag);
    _pending[challengeTag] = pending1;

    _writeBytes(
      SentenceBuilder().addCommand('/login').addTag(challengeTag).build(),
    );

    final challengeResponse = await pending1.completer.future;
    if (!challengeResponse.isSuccess) {
      throw RosAuthException('Challenge request failed');
    }

    final ret = challengeResponse.doneAttributes['ret'];
    if (ret == null || ret.isEmpty) {
      throw RosAuthException('Router did not provide a challenge token');
    }

    // Step 2: compute MD5( 0x00 + password + hex_bytes(ret) ) and send.
    final response = _computeMd5Response(password, ret);

    final loginTag = _nextTag++;
    final pending2 = _PendingCommand(loginTag);
    _pending[loginTag] = pending2;

    _writeBytes(
      SentenceBuilder()
          .addCommand('/login')
          .addAttribute('name', username)
          .addAttribute('response', '00$response')
          .addTag(loginTag)
          .build(),
    );

    final loginResponse = await pending2.completer.future;
    if (!loginResponse.isSuccess) {
      throw RosAuthException(
        loginResponse.errorMessage ?? 'Authentication failed',
      );
    }
  }

  /// Computes the MD5 challenge response: `md5(0x00 + password + challenge_bytes)`.
  String _computeMd5Response(String password, String challenge) {
    // Decode hex challenge string to bytes.
    final challengeBytes = _hexToBytes(challenge);
    final data = <int>[0x00, ...utf8.encode(password), ...challengeBytes];
    final digest = md5.convert(data);
    return digest.toString(); // already lowercase hex
  }

  static List<int> _hexToBytes(String hex) {
    final result = <int>[];
    for (var i = 0; i < hex.length - 1; i += 2) {
      result.add(int.parse(hex.substring(i, i + 2), radix: 16));
    }
    return result;
  }

  // ── Sentence dispatch ──────────────────────────────────────────────────────

  void _onSentence(RosSentence sentence) {
    final tagStr = sentence.tag;
    final tag = tagStr != null ? int.tryParse(tagStr) : null;

    if (tag == null) return; // ignore untagged sentences (shouldn't happen)

    final pending = _pending[tag];
    if (pending == null) return; // no one is waiting for this tag

    if (sentence.isRe) {
      pending.records.add(sentence.attributes);
      pending.rawSentences.add(sentence);
    } else if (sentence.isDone) {
      pending.rawSentences.add(sentence);
      _pending.remove(tag);
      pending.completer.complete(
        RosResponse(
          records: List.unmodifiable(pending.records),
          doneAttributes: sentence.attributes,
          rawSentences: List.unmodifiable(pending.rawSentences),
        ),
      );
    } else if (sentence.isTrap) {
      pending.rawSentences.add(sentence);
      _pending.remove(tag);
      pending.completer.completeError(
        RosApiException(
          sentence.attributes['message'] ?? 'Unknown error',
          category: int.tryParse(sentence.attributes['category'] ?? ''),
        ),
      );
    } else if (sentence.isFatal) {
      _onStreamError(
        RosConnectionException(
          sentence.attributes['message'] ??
              'Fatal: connection closed by router',
        ),
      );
    }
  }

  void _onStreamError(Object error) {
    _connected = false;
    for (final pending in _pending.values) {
      pending.completer.completeError(error);
    }
    _pending.clear();
  }

  void _onStreamDone() {
    _connected = false;
    _onStreamError(const RosConnectionException('Connection closed by router'));
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  void _writeBytes(Uint8List bytes) {
    _socket?.add(bytes);
  }

  void _assertConnected() {
    if (!_connected || _socket == null) {
      throw const RosConnectionException('Not connected');
    }
  }

  /// Strips the leading operator from a query string if present.
  String _parseQueryWord(String q) {
    if (q.startsWith('=') || q.startsWith('<') || q.startsWith('>')) {
      return q;
    }
    // Bare name = existence check
    return q;
  }
}

// ── Internal helpers ──────────────────────────────────────────────────────────

class _PendingCommand {
  final int tag;
  final completer = Completer<RosResponse>();
  final records = <Map<String, String>>[];
  final rawSentences = <RosSentence>[];

  _PendingCommand(this.tag);
}
