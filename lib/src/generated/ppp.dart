/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : ppp
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/ppp`.
///
/// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
class PppEndpoint {
  final MikrotikClient _client;
  const PppEndpoint(this._client);

  /// Calls `POST /ppp/export` — export.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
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
      '/ppp/export',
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
}

/// Typed endpoints for `/ppp/aaa`.
class PppAaaEndpoint {
  final MikrotikClient _client;
  const PppAaaEndpoint(this._client);

  /// Lists all records from `/ppp/aaa`.
  ///
  /// Equivalent to `GET /ppp/aaa`.
  Future<List<Map<String, String>>> list({
    Map<String, String> filter = const {},
    List<String> proplist = const [],
    String? asString,
    String? asStringValue,
    String? valueName,
  }) {
    final f = <String, String>{...filter};
    if (asString != null) f['as-string'] = asString;
    if (asStringValue != null) f['as-string-value'] = asStringValue;
    if (valueName != null) f['value-name'] = valueName;
    return _client.print('/ppp/aaa', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ppp/aaa/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ppp/aaa', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/ppp/aaa/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? accounting,

    /// Allowed: 'no', 'yes'
    String? enableIpv6Accounting,

    /// time interval
    String? interimUpdate,

    /// Allowed: 'no', 'yes'
    String? useCircuitIdInNasPortId,

    /// Allowed: 'no', 'yes'
    String? useRadius,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ppp/aaa', itemId, <String, String>{
      'accounting': ?accounting,
      'enable-ipv6-accounting': ?enableIpv6Accounting,
      'interim-update': ?interimUpdate,
      'use-circuit-id-in-nas-port-id': ?useCircuitIdInNasPortId,
      'use-radius': ?useRadius,
      ...extra,
    });
  }

  /// Calls `POST /ppp/aaa/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'accounting', 'enable-ipv6-accounting', 'interim-update', 'use-circuit-id-in-nas-port-id', 'use-radius'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/aaa/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /ppp/aaa/export` — export.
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
      '/ppp/aaa/export',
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

  /// Calls `POST /ppp/aaa/print` — print.
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/aaa/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/aaa/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? accounting,

    /// Allowed: 'no', 'yes'
    String? enableIpv6Accounting,

    /// time interval
    String? interimUpdate,

    /// Allowed: 'no', 'yes'
    String? useCircuitIdInNasPortId,

    /// Allowed: 'no', 'yes'
    String? useRadius,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/aaa/reset',
      params: <String, String>{
        'accounting': ?accounting,
        'enable-ipv6-accounting': ?enableIpv6Accounting,
        'interim-update': ?interimUpdate,
        'use-circuit-id-in-nas-port-id': ?useCircuitIdInNasPortId,
        'use-radius': ?useRadius,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ppp/active`.
class PppActiveEndpoint {
  final MikrotikClient _client;
  const PppActiveEndpoint(this._client);

  /// Lists all records from `/ppp/active`.
  ///
  /// Equivalent to `GET /ppp/active`.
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
    return _client.print('/ppp/active', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ppp/active/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ppp/active', itemId, proplist: proplist);
  }

  /// Removes the record with [itemId] from `/ppp/active`.
  Future<void> remove(String itemId) {
    return _client.remove('/ppp/active', itemId);
  }

  /// Calls `POST /ppp/active/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/active/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ppp/active/print` — print.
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

    /// Allowed: 'about', 'address', 'caller-id', 'comment', 'encoding', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'caller-id', 'comment', 'encoding', …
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
      '/ppp/active/print',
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

  /// Calls `POST /ppp/active/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/active/reset',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ppp/l2tp-secret`.
class PppL2tpSecretEndpoint {
  final MikrotikClient _client;
  const PppL2tpSecretEndpoint(this._client);

  /// Lists all records from `/ppp/l2tp-secret`.
  ///
  /// Equivalent to `GET /ppp/l2tp-secret`.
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
    return _client.print('/ppp/l2tp-secret', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ppp/l2tp-secret/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ppp/l2tp-secret', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ppp/l2tp-secret`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// A.B.C.D/M    (IP prefix)
    String? address,

    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? secret,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ppp/l2tp-secret', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'secret': ?secret,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ppp/l2tp-secret/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// A.B.C.D/M    (IP prefix)
    String? address,

    /// string value
    String? comment,
    String? numbers,

    /// string value
    String? secret,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ppp/l2tp-secret', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'numbers': ?numbers,
      'secret': ?secret,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ppp/l2tp-secret`.
  Future<void> remove(String itemId) {
    return _client.remove('/ppp/l2tp-secret', itemId);
  }

  /// Calls `POST /ppp/l2tp-secret/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/l2tp-secret/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/l2tp-secret/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'comment', 'secret'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/l2tp-secret/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/l2tp-secret/export` — export.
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
      '/ppp/l2tp-secret/export',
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

  /// Calls `POST /ppp/l2tp-secret/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/l2tp-secret/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ppp/l2tp-secret/print` — print.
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

    /// Allowed: 'about', 'address', 'comment', 'secret'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'comment', 'secret'
    String? proplist,
    String? showIds,
    String? showSensitive,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/l2tp-secret/print',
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
        'show-sensitive': ?showSensitive,
        'terse': ?terse,
        'timestamp': ?timestamp,
        'value-list': ?valueList,
        'where': ?where,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/l2tp-secret/reset` — reset.
  Future<RosResponse> reset({
    /// A.B.C.D/M    (IP prefix)
    String? address,

    /// string value
    String? comment,
    String? numbers,

    /// string value
    String? secret,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/l2tp-secret/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'numbers': ?numbers,
        'secret': ?secret,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ppp/profile`.
///
/// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
class PppProfileEndpoint {
  final MikrotikClient _client;
  const PppProfileEndpoint(this._client);

  /// Lists all records from `/ppp/profile`.
  ///
  /// Equivalent to `GET /ppp/profile`.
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
    return _client.print('/ppp/profile', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ppp/profile/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ppp/profile', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ppp/profile`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? addressList,
    String? bridge,
    String? bridgeHorizon,

    /// Allowed: 'default', 'no', 'yes'
    String? bridgeLearning,
    String? bridgePathCost,
    String? bridgePortPriority,

    /// Allowed: 'no', 'yes'
    String? bridgePortTrusted,
    String? bridgePortVid,

    /// Allowed: 'default', 'no', 'yes'
    String? changeTcpMss,

    /// string value
    String? comment,

    /// Allowed: 'default', 'default-encryption'
    String? copyFrom,

    /// time interval
    String? dhcpv6LeaseTime,
    String? dhcpv6PdPool,

    /// Allowed: 'no', 'yes'
    String? dhcpv6UseRadius,

    /// A.B.C.D    (IP address)
    String? dnsServer,

    /// time interval
    String? idleTimeout,

    /// Allowed: 'forward', 'input', 'output'
    String? incomingFilter,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? interfaceList,

    /// IP Address allocated to client
    String? localAddress,

    /// name of the PPPoE interface, generated by RouterOS if not specified (string value)
    String? name,

    /// string value
    String? onDown,

    /// string value
    String? onUp,

    /// Allowed: 'default', 'no', 'yes'
    String? onlyOne,

    /// Allowed: 'forward', 'input', 'output'
    String? outgoingFilter,

    /// Allowed: 'none'
    String? parentQueue,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queueType,

    /// string value
    String? rateLimit,

    /// Remote IP Address allocated to server (ie gateway address)
    String? remoteAddress,
    String? remoteIpv6PrefixPool,

    /// Allowed: 'no', 'yes'
    String? remoteIpv6PrefixReuse,

    /// time interval
    String? sessionTimeout,

    /// Allowed: 'default', 'no', 'yes'
    String? useCompression,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useEncryption,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useIpv6,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useMpls,

    /// Allowed: 'default', 'no', 'yes'
    String? useUpnp,

    /// A.B.C.D    (IP address)
    String? winsServer,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ppp/profile', <String, String>{
      'address-list': ?addressList,
      'bridge': ?bridge,
      'bridge-horizon': ?bridgeHorizon,
      'bridge-learning': ?bridgeLearning,
      'bridge-path-cost': ?bridgePathCost,
      'bridge-port-priority': ?bridgePortPriority,
      'bridge-port-trusted': ?bridgePortTrusted,
      'bridge-port-vid': ?bridgePortVid,
      'change-tcp-mss': ?changeTcpMss,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'dhcpv6-lease-time': ?dhcpv6LeaseTime,
      'dhcpv6-pd-pool': ?dhcpv6PdPool,
      'dhcpv6-use-radius': ?dhcpv6UseRadius,
      'dns-server': ?dnsServer,
      'idle-timeout': ?idleTimeout,
      'incoming-filter': ?incomingFilter,
      'insert-queue-before': ?insertQueueBefore,
      'interface-list': ?interfaceList,
      'local-address': ?localAddress,
      'name': ?name,
      'on-down': ?onDown,
      'on-up': ?onUp,
      'only-one': ?onlyOne,
      'outgoing-filter': ?outgoingFilter,
      'parent-queue': ?parentQueue,
      'queue-type': ?queueType,
      'rate-limit': ?rateLimit,
      'remote-address': ?remoteAddress,
      'remote-ipv6-prefix-pool': ?remoteIpv6PrefixPool,
      'remote-ipv6-prefix-reuse': ?remoteIpv6PrefixReuse,
      'session-timeout': ?sessionTimeout,
      'use-compression': ?useCompression,
      'use-encryption': ?useEncryption,
      'use-ipv6': ?useIpv6,
      'use-mpls': ?useMpls,
      'use-upnp': ?useUpnp,
      'wins-server': ?winsServer,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ppp/profile/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? addressList,
    String? bridge,
    String? bridgeHorizon,

    /// Allowed: 'default', 'no', 'yes'
    String? bridgeLearning,
    String? bridgePathCost,
    String? bridgePortPriority,

    /// Allowed: 'no', 'yes'
    String? bridgePortTrusted,
    String? bridgePortVid,

    /// Allowed: 'default', 'no', 'yes'
    String? changeTcpMss,

    /// string value
    String? comment,

    /// time interval
    String? dhcpv6LeaseTime,
    String? dhcpv6PdPool,

    /// Allowed: 'no', 'yes'
    String? dhcpv6UseRadius,

    /// A.B.C.D    (IP address)
    String? dnsServer,

    /// time interval
    String? idleTimeout,

    /// Allowed: 'forward', 'input', 'output'
    String? incomingFilter,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? interfaceList,

    /// IP Address allocated to client
    String? localAddress,

    /// name of the PPPoE interface, generated by RouterOS if not specified (string value)
    String? name,

    /// Allowed: 'default', 'default-encryption'
    String? numbers,

    /// string value
    String? onDown,

    /// string value
    String? onUp,

    /// Allowed: 'default', 'no', 'yes'
    String? onlyOne,

    /// Allowed: 'forward', 'input', 'output'
    String? outgoingFilter,

    /// Allowed: 'none'
    String? parentQueue,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queueType,

    /// string value
    String? rateLimit,

    /// Remote IP Address allocated to server (ie gateway address)
    String? remoteAddress,
    String? remoteIpv6PrefixPool,

    /// Allowed: 'no', 'yes'
    String? remoteIpv6PrefixReuse,

    /// time interval
    String? sessionTimeout,

    /// Allowed: 'default', 'no', 'yes'
    String? useCompression,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useEncryption,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useIpv6,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useMpls,

    /// Allowed: 'default', 'no', 'yes'
    String? useUpnp,

    /// A.B.C.D    (IP address)
    String? winsServer,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ppp/profile', itemId, <String, String>{
      'address-list': ?addressList,
      'bridge': ?bridge,
      'bridge-horizon': ?bridgeHorizon,
      'bridge-learning': ?bridgeLearning,
      'bridge-path-cost': ?bridgePathCost,
      'bridge-port-priority': ?bridgePortPriority,
      'bridge-port-trusted': ?bridgePortTrusted,
      'bridge-port-vid': ?bridgePortVid,
      'change-tcp-mss': ?changeTcpMss,
      'comment': ?comment,
      'dhcpv6-lease-time': ?dhcpv6LeaseTime,
      'dhcpv6-pd-pool': ?dhcpv6PdPool,
      'dhcpv6-use-radius': ?dhcpv6UseRadius,
      'dns-server': ?dnsServer,
      'idle-timeout': ?idleTimeout,
      'incoming-filter': ?incomingFilter,
      'insert-queue-before': ?insertQueueBefore,
      'interface-list': ?interfaceList,
      'local-address': ?localAddress,
      'name': ?name,
      'numbers': ?numbers,
      'on-down': ?onDown,
      'on-up': ?onUp,
      'only-one': ?onlyOne,
      'outgoing-filter': ?outgoingFilter,
      'parent-queue': ?parentQueue,
      'queue-type': ?queueType,
      'rate-limit': ?rateLimit,
      'remote-address': ?remoteAddress,
      'remote-ipv6-prefix-pool': ?remoteIpv6PrefixPool,
      'remote-ipv6-prefix-reuse': ?remoteIpv6PrefixReuse,
      'session-timeout': ?sessionTimeout,
      'use-compression': ?useCompression,
      'use-encryption': ?useEncryption,
      'use-ipv6': ?useIpv6,
      'use-mpls': ?useMpls,
      'use-upnp': ?useUpnp,
      'wins-server': ?winsServer,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ppp/profile`.
  Future<void> remove(String itemId) {
    return _client.remove('/ppp/profile', itemId);
  }

  /// Calls `POST /ppp/profile/comment` — comment.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// Allowed: 'default', 'default-encryption'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/profile/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/profile/edit` — edit.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> edit({
    /// Allowed: 'default', 'default-encryption'
    String? number,

    /// Allowed: 'address-list', 'bridge', 'bridge-horizon', 'bridge-learning', 'bridge-path-cost', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/profile/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/profile/export` — export.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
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
      '/ppp/profile/export',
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

  /// Calls `POST /ppp/profile/find` — find.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/profile/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ppp/profile/print` — print.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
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

    /// Allowed: 'default', 'default-encryption'
    String? from,

    /// Allowed: 'about', 'address-list', 'bridge', 'bridge-horizon', 'bridge-learning', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address-list', 'bridge', 'bridge-horizon', 'bridge-learning', …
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
      '/ppp/profile/print',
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

  /// Calls `POST /ppp/profile/reset` — reset.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> reset({
    String? addressList,
    String? bridge,
    String? bridgeHorizon,

    /// Allowed: 'default', 'no', 'yes'
    String? bridgeLearning,
    String? bridgePathCost,
    String? bridgePortPriority,

    /// Allowed: 'no', 'yes'
    String? bridgePortTrusted,
    String? bridgePortVid,

    /// Allowed: 'default', 'no', 'yes'
    String? changeTcpMss,

    /// string value
    String? comment,

    /// time interval
    String? dhcpv6LeaseTime,
    String? dhcpv6PdPool,

    /// Allowed: 'no', 'yes'
    String? dhcpv6UseRadius,

    /// A.B.C.D    (IP address)
    String? dnsServer,

    /// time interval
    String? idleTimeout,

    /// Allowed: 'forward', 'input', 'output'
    String? incomingFilter,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? interfaceList,

    /// IP Address allocated to client
    String? localAddress,

    /// name of the PPPoE interface, generated by RouterOS if not specified (string value)
    String? name,

    /// Allowed: 'default', 'default-encryption'
    String? numbers,

    /// string value
    String? onDown,

    /// string value
    String? onUp,

    /// Allowed: 'default', 'no', 'yes'
    String? onlyOne,

    /// Allowed: 'forward', 'input', 'output'
    String? outgoingFilter,

    /// Allowed: 'none'
    String? parentQueue,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queueType,

    /// string value
    String? rateLimit,

    /// Remote IP Address allocated to server (ie gateway address)
    String? remoteAddress,
    String? remoteIpv6PrefixPool,

    /// Allowed: 'no', 'yes'
    String? remoteIpv6PrefixReuse,

    /// time interval
    String? sessionTimeout,

    /// Allowed: 'default', 'no', 'yes'
    String? useCompression,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useEncryption,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useIpv6,

    /// Allowed: 'default', 'no', 'required', 'yes'
    String? useMpls,

    /// Allowed: 'default', 'no', 'yes'
    String? useUpnp,

    /// A.B.C.D    (IP address)
    String? winsServer,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/profile/reset',
      params: <String, String>{
        'address-list': ?addressList,
        'bridge': ?bridge,
        'bridge-horizon': ?bridgeHorizon,
        'bridge-learning': ?bridgeLearning,
        'bridge-path-cost': ?bridgePathCost,
        'bridge-port-priority': ?bridgePortPriority,
        'bridge-port-trusted': ?bridgePortTrusted,
        'bridge-port-vid': ?bridgePortVid,
        'change-tcp-mss': ?changeTcpMss,
        'comment': ?comment,
        'dhcpv6-lease-time': ?dhcpv6LeaseTime,
        'dhcpv6-pd-pool': ?dhcpv6PdPool,
        'dhcpv6-use-radius': ?dhcpv6UseRadius,
        'dns-server': ?dnsServer,
        'idle-timeout': ?idleTimeout,
        'incoming-filter': ?incomingFilter,
        'insert-queue-before': ?insertQueueBefore,
        'interface-list': ?interfaceList,
        'local-address': ?localAddress,
        'name': ?name,
        'numbers': ?numbers,
        'on-down': ?onDown,
        'on-up': ?onUp,
        'only-one': ?onlyOne,
        'outgoing-filter': ?outgoingFilter,
        'parent-queue': ?parentQueue,
        'queue-type': ?queueType,
        'rate-limit': ?rateLimit,
        'remote-address': ?remoteAddress,
        'remote-ipv6-prefix-pool': ?remoteIpv6PrefixPool,
        'remote-ipv6-prefix-reuse': ?remoteIpv6PrefixReuse,
        'session-timeout': ?sessionTimeout,
        'use-compression': ?useCompression,
        'use-encryption': ?useEncryption,
        'use-ipv6': ?useIpv6,
        'use-mpls': ?useMpls,
        'use-upnp': ?useUpnp,
        'wins-server': ?winsServer,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/profile/unset` — unset.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> unset({
    /// Allowed: 'default', 'default-encryption'
    String? numbers,

    /// Allowed: 'bridge', 'bridge-horizon', 'bridge-path-cost', 'bridge-port-priority', 'bridge-port-trusted', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/profile/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ppp/secret`.
///
/// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
class PppSecretEndpoint {
  final MikrotikClient _client;
  const PppSecretEndpoint(this._client);

  /// Lists all records from `/ppp/secret`.
  ///
  /// Equivalent to `GET /ppp/secret`.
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
    return _client.print('/ppp/secret', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ppp/secret/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ppp/secret', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ppp/secret`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? callerId,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? ipv6Routes,
    String? limitBytesIn,
    String? limitBytesOut,

    /// IP Address allocated to client (A.B.C.D    (IP address))
    String? localAddress,

    /// name of the PPPoE interface, generated by RouterOS if not specified (string value, min length 1)
    String? name,

    /// password used to authenticate (string value)
    String? password,

    /// Specifies which PPP profile configuration will be used when establishing the tunnel.
    /// Allowed: 'default', 'default-encryption'
    String? profile,

    /// Remote IP Address allocated to server (ie gateway address) (A.B.C.D    (IP address))
    String? remoteAddress,

    /// IPv6/0..128    (IPv6 prefix)
    String? remoteIpv6Prefix,

    /// string value
    String? routes,

    /// Service name configured on server
    /// Allowed: 'any', 'async', 'l2tp', 'ovpn', 'pppoe', …
    String? service,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ppp/secret', <String, String>{
      'caller-id': ?callerId,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'ipv6-routes': ?ipv6Routes,
      'limit-bytes-in': ?limitBytesIn,
      'limit-bytes-out': ?limitBytesOut,
      'local-address': ?localAddress,
      'name': ?name,
      'password': ?password,
      'profile': ?profile,
      'remote-address': ?remoteAddress,
      'remote-ipv6-prefix': ?remoteIpv6Prefix,
      'routes': ?routes,
      'service': ?service,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ppp/secret/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? callerId,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? ipv6Routes,
    String? limitBytesIn,
    String? limitBytesOut,

    /// IP Address allocated to client (A.B.C.D    (IP address))
    String? localAddress,

    /// name of the PPPoE interface, generated by RouterOS if not specified (string value, min length 1)
    String? name,
    String? numbers,

    /// password used to authenticate (string value)
    String? password,

    /// Specifies which PPP profile configuration will be used when establishing the tunnel.
    /// Allowed: 'default', 'default-encryption'
    String? profile,

    /// Remote IP Address allocated to server (ie gateway address) (A.B.C.D    (IP address))
    String? remoteAddress,

    /// IPv6/0..128    (IPv6 prefix)
    String? remoteIpv6Prefix,

    /// string value
    String? routes,

    /// Service name configured on server
    /// Allowed: 'any', 'async', 'l2tp', 'ovpn', 'pppoe', …
    String? service,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ppp/secret', itemId, <String, String>{
      'caller-id': ?callerId,
      'comment': ?comment,
      'disabled': ?disabled,
      'ipv6-routes': ?ipv6Routes,
      'limit-bytes-in': ?limitBytesIn,
      'limit-bytes-out': ?limitBytesOut,
      'local-address': ?localAddress,
      'name': ?name,
      'numbers': ?numbers,
      'password': ?password,
      'profile': ?profile,
      'remote-address': ?remoteAddress,
      'remote-ipv6-prefix': ?remoteIpv6Prefix,
      'routes': ?routes,
      'service': ?service,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ppp/secret`.
  Future<void> remove(String itemId) {
    return _client.remove('/ppp/secret', itemId);
  }

  /// Calls `POST /ppp/secret/comment` — comment.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/secret/disable` — disable.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ppp/secret/edit` — edit.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'caller-id', 'comment', 'ipv6-routes', 'limit-bytes-in', 'limit-bytes-out', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/secret/enable` — enable.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ppp/secret/export` — export.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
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
      '/ppp/secret/export',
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

  /// Calls `POST /ppp/secret/find` — find.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ppp/secret/print` — print.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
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

    /// Allowed: 'about', 'caller-id', 'comment', 'disabled', 'ipv6-routes', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'caller-id', 'comment', 'disabled', 'ipv6-routes', …
    String? proplist,
    String? showIds,
    String? showSensitive,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/print',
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
        'show-sensitive': ?showSensitive,
        'terse': ?terse,
        'timestamp': ?timestamp,
        'value-list': ?valueList,
        'where': ?where,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/secret/reset` — reset.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> reset({
    /// string value
    String? callerId,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? ipv6Routes,
    String? limitBytesIn,
    String? limitBytesOut,

    /// IP Address allocated to client (A.B.C.D    (IP address))
    String? localAddress,

    /// name of the PPPoE interface, generated by RouterOS if not specified (string value, min length 1)
    String? name,
    String? numbers,

    /// password used to authenticate (string value)
    String? password,

    /// Specifies which PPP profile configuration will be used when establishing the tunnel.
    /// Allowed: 'default', 'default-encryption'
    String? profile,

    /// Remote IP Address allocated to server (ie gateway address) (A.B.C.D    (IP address))
    String? remoteAddress,

    /// IPv6/0..128    (IPv6 prefix)
    String? remoteIpv6Prefix,

    /// string value
    String? routes,

    /// Service name configured on server
    /// Allowed: 'any', 'async', 'l2tp', 'ovpn', 'pppoe', …
    String? service,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/reset',
      params: <String, String>{
        'caller-id': ?callerId,
        'comment': ?comment,
        'disabled': ?disabled,
        'ipv6-routes': ?ipv6Routes,
        'limit-bytes-in': ?limitBytesIn,
        'limit-bytes-out': ?limitBytesOut,
        'local-address': ?localAddress,
        'name': ?name,
        'numbers': ?numbers,
        'password': ?password,
        'profile': ?profile,
        'remote-address': ?remoteAddress,
        'remote-ipv6-prefix': ?remoteIpv6Prefix,
        'routes': ?routes,
        'service': ?service,
        ...extra,
      },
    );
  }

  /// Calls `POST /ppp/secret/unset` — unset.
  ///
  /// See: [RouterOS Manual — PPPoE](https://help.mikrotik.com/docs/spaces/ROS/pages/2031625/PPPoE)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'local-address', 'remote-address', 'remote-ipv6-prefix'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ppp/secret/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/ppp/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Ppp(client);
/// ros.ppp.list();
/// ros.pppAaa.list();
/// ```
class Ppp {
  final MikrotikClient _client;
  Ppp(this._client);

  /// `/ppp` menu endpoints.
  late final PppEndpoint ppp = PppEndpoint(_client);

  /// `/ppp/aaa` menu endpoints.
  late final PppAaaEndpoint pppAaa = PppAaaEndpoint(_client);

  /// `/ppp/active` menu endpoints.
  late final PppActiveEndpoint pppActive = PppActiveEndpoint(_client);

  /// `/ppp/l2tp-secret` menu endpoints.
  late final PppL2tpSecretEndpoint pppL2tpSecret = PppL2tpSecretEndpoint(
    _client,
  );

  /// `/ppp/profile` menu endpoints.
  late final PppProfileEndpoint pppProfile = PppProfileEndpoint(_client);

  /// `/ppp/secret` menu endpoints.
  late final PppSecretEndpoint pppSecret = PppSecretEndpoint(_client);
}
