/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : port
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/port`.
class PortEndpoint {
  final MikrotikClient _client;
  const PortEndpoint(this._client);

  /// Lists all records from `/port`.
  ///
  /// Equivalent to `GET /port`.
  Future<List<Map<String, String>>> list({
    Map<String, String> filter = const {},
    List<String> proplist = const [],
    String? asString,
    String? asStringValue,
    String? number,
    String? valueName,
  }) {
    final f = <String, String>{...filter};
    if (asString != null) f['as-string'] = asString;
    if (asStringValue != null) f['as-string-value'] = asStringValue;
    if (number != null) f['number'] = number;
    if (valueName != null) f['value-name'] = valueName;
    return _client.print('/port', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/port/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/port', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/port/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: '50', '75', '110', '134', '150', …
    String? baudRate,

    /// Allowed: '7', '8'
    String? dataBits,

    /// Allowed: 'off', 'on'
    String? dtr,

    /// Allowed: 'hardware', 'none', 'xon-xoff'
    String? flowControl,

    /// string value
    String? name,

    /// see documentation
    /// Allowed: 'serial0'
    String? numbers,

    /// Allowed: 'even', 'none', 'odd'
    String? parity,

    /// Allowed: 'off', 'on'
    String? rts,

    /// Allowed: '1', '2'
    String? stopBits,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/port', itemId, <String, String>{
      'baud-rate': ?baudRate,
      'data-bits': ?dataBits,
      'dtr': ?dtr,
      'flow-control': ?flowControl,
      'name': ?name,
      'numbers': ?numbers,
      'parity': ?parity,
      'rts': ?rts,
      'stop-bits': ?stopBits,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/port`.
  Future<void> remove(String itemId) {
    return _client.remove('/port', itemId);
  }

  /// Calls `POST /port/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'serial0'
    String? number,

    /// Allowed: 'baud-rate', 'data-bits', 'flow-control', 'name', 'parity', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/export` — export.
  Future<RosResponse> export$({
    String? compact,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? hideSensitive,

    /// Allowed: '!', '/', 'app', 'caps-man', 'certificate', …
    String? path,
    String? showSensitive,
    String? terse,
    String? verbose,
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/export',
      params: <String, String>{
        'compact': ?compact,
        'file': ?file,
        'hide-sensitive': ?hideSensitive,
        'path': ?path,
        'show-sensitive': ?showSensitive,
        'terse': ?terse,
        'verbose': ?verbose,
        'where': ?where,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /port/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,

    /// see documentation
    /// Allowed: 'serial0'
    String? from,

    /// Allowed: 'about', 'baud-rate', 'channels', 'data-bits', 'device', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'baud-rate', 'channels', 'data-bits', 'device', …
    String? proplist,
    String? showIds,
    String? stats,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'brief': ?brief,
        'comments': ?comments,
        'count-only': ?countOnly,
        'detail': ?detail,
        'file': ?file,
        'follow': ?follow,
        'follow-only': ?followOnly,
        'from': ?from,
        'group-by': ?groupBy,
        'interval': ?interval,
        'on-event': ?onEvent,
        'proplist': ?proplist,
        'show-ids': ?showIds,
        'stats': ?stats,
        'terse': ?terse,
        'timestamp': ?timestamp,
        'value-list': ?valueList,
        'where': ?where,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: '50', '75', '110', '134', '150', …
    String? baudRate,

    /// Allowed: '7', '8'
    String? dataBits,

    /// Allowed: 'hardware', 'none', 'xon-xoff'
    String? flowControl,

    /// string value
    String? name,

    /// see documentation
    /// Allowed: 'serial0'
    String? numbers,

    /// Allowed: 'even', 'none', 'odd'
    String? parity,

    /// Allowed: '1', '2'
    String? stopBits,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/reset',
      params: <String, String>{
        'baud-rate': ?baudRate,
        'data-bits': ?dataBits,
        'flow-control': ?flowControl,
        'name': ?name,
        'numbers': ?numbers,
        'parity': ?parity,
        'stop-bits': ?stopBits,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/port/remote-access`.
///
/// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
class PortRemoteAccessEndpoint {
  final MikrotikClient _client;
  const PortRemoteAccessEndpoint(this._client);

  /// Lists all records from `/port/remote-access`.
  ///
  /// Equivalent to `GET /port/remote-access`.
  Future<List<Map<String, String>>> list({
    Map<String, String> filter = const {},
    List<String> proplist = const [],
    String? asString,
    String? asStringValue,
    String? number,
    String? valueName,
  }) {
    final f = <String, String>{...filter};
    if (asString != null) f['as-string'] = asString;
    if (asStringValue != null) f['as-string-value'] = asStringValue;
    if (number != null) f['number'] = number;
    if (valueName != null) f['value-name'] = valueName;
    return _client.print('/port/remote-access', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/port/remote-access/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/port/remote-access', itemId, proplist: proplist);
  }

  /// Creates a new record at `/port/remote-access`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Port channel that will be used. If port has only one channel then channel number should always be 0.
    String? channel,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? ipPort,

    /// IP address used as source address. (A.B.C.D    (IP address))
    String? localAddress,

    /// Name of the file, where communication will be logged. By default logging is disabled. (string value)
    String? logFile,

    /// Name of the port from Port list.
    /// Allowed: 'serial0'
    String? port,

    /// RFC 2217 defines a protocol to transfer data from/to a serial device over TCP. If set to raw, then data is sent to serial as is.
    /// Allowed: 'rfc2217', 'tcp-client', 'tcp-server', 'udp'
    String? protocol,
    String? remoteAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/port/remote-access', <String, String>{
      'channel': ?channel,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'ip-port': ?ipPort,
      'local-address': ?localAddress,
      'log-file': ?logFile,
      'port': ?port,
      'protocol': ?protocol,
      'remote-addresses': ?remoteAddresses,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/port/remote-access/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Port channel that will be used. If port has only one channel then channel number should always be 0.
    String? channel,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? ipPort,

    /// IP address used as source address. (A.B.C.D    (IP address))
    String? localAddress,

    /// Name of the file, where communication will be logged. By default logging is disabled. (string value)
    String? logFile,
    String? numbers,

    /// Name of the port from Port list.
    /// Allowed: 'serial0'
    String? port,

    /// RFC 2217 defines a protocol to transfer data from/to a serial device over TCP. If set to raw, then data is sent to serial as is.
    /// Allowed: 'rfc2217', 'tcp-client', 'tcp-server', 'udp'
    String? protocol,
    String? remoteAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/port/remote-access', itemId, <String, String>{
      'channel': ?channel,
      'comment': ?comment,
      'disabled': ?disabled,
      'ip-port': ?ipPort,
      'local-address': ?localAddress,
      'log-file': ?logFile,
      'numbers': ?numbers,
      'port': ?port,
      'protocol': ?protocol,
      'remote-addresses': ?remoteAddresses,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/port/remote-access`.
  Future<void> remove(String itemId) {
    return _client.remove('/port/remote-access', itemId);
  }

  /// Calls `POST /port/remote-access/comment` — comment.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/remote-access/disable` — disable.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /port/remote-access/edit` — edit.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'channel', 'comment', 'ip-port', 'local-address', 'log-file', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/remote-access/enable` — enable.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /port/remote-access/export` — export.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> export$({
    String? compact,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? hideSensitive,

    /// Allowed: '!', '/', 'app', 'caps-man', 'certificate', …
    String? path,
    String? showSensitive,
    String? terse,
    String? verbose,
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/export',
      params: <String, String>{
        'compact': ?compact,
        'file': ?file,
        'hide-sensitive': ?hideSensitive,
        'path': ?path,
        'show-sensitive': ?showSensitive,
        'terse': ?terse,
        'verbose': ?verbose,
        'where': ?where,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/remote-access/find` — find.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /port/remote-access/print` — print.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'active', 'active-peer', 'active-peer-port', 'busy', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active', 'active-peer', 'active-peer-port', 'busy', …
    String? proplist,
    String? showIds,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'brief': ?brief,
        'comments': ?comments,
        'count-only': ?countOnly,
        'detail': ?detail,
        'file': ?file,
        'follow': ?follow,
        'follow-only': ?followOnly,
        'from': ?from,
        'group-by': ?groupBy,
        'interval': ?interval,
        'on-event': ?onEvent,
        'proplist': ?proplist,
        'show-ids': ?showIds,
        'terse': ?terse,
        'timestamp': ?timestamp,
        'value-list': ?valueList,
        'where': ?where,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/remote-access/reset` — reset.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> reset({
    /// Port channel that will be used. If port has only one channel then channel number should always be 0.
    String? channel,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? ipPort,

    /// IP address used as source address. (A.B.C.D    (IP address))
    String? localAddress,

    /// Name of the file, where communication will be logged. By default logging is disabled. (string value)
    String? logFile,
    String? numbers,

    /// Name of the port from Port list.
    /// Allowed: 'serial0'
    String? port,

    /// RFC 2217 defines a protocol to transfer data from/to a serial device over TCP. If set to raw, then data is sent to serial as is.
    /// Allowed: 'rfc2217', 'tcp-client', 'tcp-server', 'udp'
    String? protocol,
    String? remoteAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/reset',
      params: <String, String>{
        'channel': ?channel,
        'comment': ?comment,
        'disabled': ?disabled,
        'ip-port': ?ipPort,
        'local-address': ?localAddress,
        'log-file': ?logFile,
        'numbers': ?numbers,
        'port': ?port,
        'protocol': ?protocol,
        'remote-addresses': ?remoteAddresses,
        ...extra,
      },
    );
  }

  /// Calls `POST /port/remote-access/unset` — unset.
  ///
  /// See: [RouterOS Manual — Ports](https://help.mikrotik.com/docs/spaces/ROS/pages/8978525/Ports)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'local-address'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/port/remote-access/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/port/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Port(client);
/// ros.port.list();
/// ros.portRemoteAccess.list();
/// ```
class Port {
  final MikrotikClient _client;
  Port(this._client);

  /// `/port` menu endpoints.
  late final PortEndpoint port = PortEndpoint(_client);

  /// `/port/remote-access` menu endpoints.
  late final PortRemoteAccessEndpoint portRemoteAccess =
      PortRemoteAccessEndpoint(_client);
}
