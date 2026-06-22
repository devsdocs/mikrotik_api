import 'binary/binary_client.dart';
import 'models/ros_error.dart';
import 'models/ros_response.dart';
import 'query_builder.dart';
import 'rest/rest_client.dart';
import 'version.dart';

/// Transport protocol selection.
enum RouterOsTransport {
  /// Binary TCP API (port 8728/8729). Works with all RouterOS versions.
  binary,

  /// REST (HTTP/HTTPS) API. Requires RouterOS v7.1beta4 or later.
  rest,

  /// Automatically use REST when the detected/given version supports it,
  /// otherwise fall back to the binary API.
  auto,
}

/// Unified MikroTik RouterOS client with version-aware transport selection.
///
/// Provides a single consistent interface regardless of whether the binary TCP
/// API or the REST API is used under the hood.
///
/// ## Quick start
///
/// ```dart
/// final client = MikrotikClient(
///   host: '192.168.88.1',
///   username: 'admin',
///   password: '',
///   transport: RouterOsTransport.auto, // default
/// );
///
/// await client.connect();
///
/// // List all IP addresses
/// final addresses = await client.print('/ip/address');
/// for (final addr in addresses) {
///   print('${addr['address']} on ${addr['interface']}');
/// }
///
/// // Create a new address
/// await client.add('/ip/address', {
///   'address': '192.168.10.1/24',
///   'interface': 'ether2',
/// });
///
/// await client.disconnect();
/// ```
class MikrotikClient {
  final String host;
  final String username;
  final String password;
  final int? port;
  final RouterOsTransport transport;
  final bool useTls;
  final bool ignoreCertificate;
  final Duration connectTimeout;

  /// Explicit RouterOS version.  When set, skip auto-detection.
  RouterOsVersion? routerOsVersion;

  // Internal transport clients — at most one is active at a time.
  BinaryClient? _binary;
  RestClient? _rest;

  bool _connected = false;

  MikrotikClient({
    required this.host,
    this.username = 'admin',
    this.password = '',
    this.port,
    this.transport = RouterOsTransport.auto,
    this.useTls = false,
    this.ignoreCertificate = false,
    this.connectTimeout = const Duration(seconds: 10),
    this.routerOsVersion,
  });

  /// Whether the client is connected.
  bool get isConnected => _connected;

  /// The transport currently in use (`null` before [connect]).
  RouterOsTransport? get activeTransport {
    if (_binary != null) return RouterOsTransport.binary;
    if (_rest != null) return RouterOsTransport.rest;
    return null;
  }

  // ── Lifecycle ───────────────────────────────────────────────────────────────

  /// Connects and authenticates.
  ///
  /// When [transport] is [RouterOsTransport.auto]:
  /// - Uses REST if [routerOsVersion] is known and supports it.
  /// - Otherwise establishes a binary connection first, probes the version via
  ///   `/system/resource/print`, then upgrades to REST if available.
  Future<void> connect() async {
    if (_connected) return;

    final resolved = transport == RouterOsTransport.auto
        ? await _resolveAutoTransport()
        : transport;

    if (resolved == RouterOsTransport.rest) {
      _rest = RestClient(
        host: host,
        port: port,
        username: username,
        password: password,
        useHttps: useTls,
        ignoreCertificate: ignoreCertificate,
      );
      // Ping the router to verify credentials.
      await _rest!.get('/system/identity');
    } else {
      _binary = BinaryClient(
        host: host,
        port: port ?? (useTls ? 8729 : 8728),
        useTls: useTls,
        connectTimeout: connectTimeout,
        routerOsVersion: routerOsVersion,
      );
      await _binary!.connect(username: username, password: password);
    }

    _connected = true;
  }

  /// Closes the connection.
  Future<void> disconnect() async {
    _connected = false;
    await _binary?.disconnect();
    _rest?.close();
    _binary = null;
    _rest = null;
  }

  // ── High-level CRUD helpers ─────────────────────────────────────────────────

  /// Gets a single record by its [id] from [menu].
  ///
  /// Equivalent to `/<menu>/print ?.id=<id>` in the CLI, or `GET /<menu>/<id>` in REST.
  Future<Map<String, String>?> get(
    String menu,
    String id, {
    List<String> proplist = const [],
  }) async {
    _assertConnected();

    if (_rest != null) {
      try {
        final res = await _rest!.get('$menu/$id', proplist: proplist);
        if (res.isEmpty) return null;
        return res.first.map((k, v) => MapEntry(k, v.toString()));
      } catch (_) {
        return null;
      }
    }

    final response = await _binary!.call(
      _toCommand(menu, 'print'),
      queries: ['=.id=$id'],
      proplist: proplist,
    );
    if (response.records.isEmpty) return null;
    return response.records.first;
  }

  /// Executes an action command on [commandPath].
  ///
  /// Equivalent to calling a command like `/ip/address/disable`.
  Future<RosResponse> command(
    String commandPath, {
    Map<String, String> params = const {},
  }) async {
    _assertConnected();

    if (_rest != null) {
      return await _rest!.post(commandPath, params);
    }

    return await _binary!.call(commandPath, attributes: params);
  }

  /// Prints (lists) all records from [menu].
  ///
  /// Equivalent to `/<menu>/print` in the CLI.
  ///
  /// [filter] allows simple equality filters (key=value).
  /// [proplist] limits returned properties.
  /// [query] is an optional [QueryBuilder] for complex filters.
  Future<List<Map<String, String>>> print(
    String menu, {
    Map<String, String> filter = const {},
    List<String> proplist = const [],
    QueryBuilder? query,
  }) async {
    _assertConnected();

    if (_rest != null) {
      final result = await _rest!.get(menu, filter: filter, proplist: proplist);
      return result
          .map((m) => m.map((k, v) => MapEntry(k, v.toString())))
          .toList();
    }

    final queries = <String>[
      ...filter.entries.map((e) => '=${e.key}=${e.value}'),
      if (query != null) ...query.build(),
    ];
    final response = await _binary!.call(
      _toCommand(menu, 'print'),
      queries: queries,
      proplist: proplist,
    );
    return response.records;
  }

  /// Adds a new record to [menu].
  ///
  /// Equivalent to `/<menu>/add` in the CLI.
  /// Returns the new record's `.id`.
  Future<String?> add(String menu, Map<String, String> fields) async {
    _assertConnected();

    if (_rest != null) {
      final result = await _rest!.put(menu, fields);
      return result['.id']?.toString();
    }

    final response = await _binary!.call(
      _toCommand(menu, 'add'),
      attributes: fields,
    );
    return response.doneAttributes['ret'];
  }

  /// Updates the record with [id] in [menu].
  ///
  /// Equivalent to `/<menu>/set .id=<id>` in the CLI.
  Future<void> set(String menu, String id, Map<String, String> fields) async {
    _assertConnected();

    if (_rest != null) {
      await _rest!.patch('$menu/$id', fields);
      return;
    }

    await _binary!.call(
      _toCommand(menu, 'set'),
      attributes: {'.id': id, ...fields},
    );
  }

  /// Removes the record with [id] from [menu].
  ///
  /// Equivalent to `/<menu>/remove .id=<id>` in the CLI.
  Future<void> remove(String menu, String id) async {
    _assertConnected();

    if (_rest != null) {
      await _rest!.delete('$menu/$id');
      return;
    }

    await _binary!.call(_toCommand(menu, 'remove'), attributes: {'.id': id});
  }

  // ── Low-level access ────────────────────────────────────────────────────────

  /// Executes a raw binary API command.
  ///
  /// Only available when the binary transport is active.
  /// Throws [StateError] when using the REST transport.
  Future<RosResponse> rawCall(
    String command, {
    Map<String, String> attributes = const {},
    List<String> queries = const [],
    List<String> proplist = const [],
  }) {
    _assertConnected();
    if (_binary == null) {
      throw StateError(
        'rawCall() is only supported with the binary transport. '
        'Use post() for the REST transport.',
      );
    }
    return _binary!.call(
      command,
      attributes: attributes,
      queries: queries,
      proplist: proplist,
    );
  }

  /// Executes a raw REST POST command.
  ///
  /// Only available when the REST transport is active.
  Future<RosResponse> post(
    String path, [
    Map<String, dynamic> params = const {},
  ]) {
    _assertConnected();
    if (_rest == null) {
      throw StateError(
        'post() is only supported with the REST transport. '
        'Use rawCall() for the binary transport.',
      );
    }
    return _rest!.post(path, params);
  }

  // ── Transport resolution ────────────────────────────────────────────────────

  Future<RouterOsTransport> _resolveAutoTransport() async {
    final knownVersion = routerOsVersion;
    if (knownVersion != null) {
      return knownVersion.supportsRestApi
          ? RouterOsTransport.rest
          : RouterOsTransport.binary;
    }

    // Probe via binary API to discover version.
    final probe = BinaryClient(
      host: host,
      useTls: useTls,
      connectTimeout: connectTimeout,
    );

    try {
      await probe.connect(username: username, password: password);
      final response = await probe.call(
        '/system/resource/print',
        proplist: ['version'],
      );

      final versionStr = response.records.firstOrNull?['version'];
      if (versionStr != null) {
        routerOsVersion = RouterOsVersion.tryParse(versionStr);
      }

      await probe.disconnect();

      if (routerOsVersion?.supportsRestApi ?? false) {
        return RouterOsTransport.rest;
      }
    } catch (_) {
      await probe.disconnect();
    }

    return RouterOsTransport.binary;
  }

  // ── Utilities ───────────────────────────────────────────────────────────────

  void _assertConnected() {
    if (!_connected) {
      throw const RosConnectionException(
        'Not connected. Call connect() first.',
      );
    }
  }

  /// Converts a menu path like `/ip/address` and a verb like `print` into
  /// a binary API command like `/ip/address/print`.
  static String _toCommand(String menu, String verb) {
    final clean = menu.startsWith('/') ? menu : '/$menu';
    return '$clean/$verb';
  }
}
