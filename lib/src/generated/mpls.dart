/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : mpls
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/mpls`.
///
/// See: [RouterOS Manual — MPLS Overview](https://help.mikrotik.com/docs/spaces/ROS/pages/40992794/MPLS%2BOverview)
class MplsEndpoint {
  final MikrotikClient _client;
  const MplsEndpoint(this._client);

  /// Calls `POST /mpls/export` — export.
  ///
  /// See: [RouterOS Manual — MPLS Overview](https://help.mikrotik.com/docs/spaces/ROS/pages/40992794/MPLS%2BOverview)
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
      '/mpls/export',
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

/// Typed endpoints for `/mpls/forwarding-table`.
class MplsForwardingTableEndpoint {
  final MikrotikClient _client;
  const MplsForwardingTableEndpoint(this._client);

  /// Lists all records from `/mpls/forwarding-table`.
  ///
  /// Equivalent to `GET /mpls/forwarding-table`.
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
    return _client.print(
      '/mpls/forwarding-table',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/forwarding-table/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/forwarding-table', itemId, proplist: proplist);
  }

  /// Calls `POST /mpls/forwarding-table/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/forwarding-table/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/forwarding-table/print` — print.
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

    /// Allowed: 'about', 'label', 'ldp', 'nexthops', 'prefix', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'label', 'ldp', 'nexthops', 'prefix', …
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
      '/mpls/forwarding-table/print',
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
}

/// Typed endpoints for `/mpls/interface`.
///
/// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
class MplsInterfaceEndpoint {
  final MikrotikClient _client;
  const MplsInterfaceEndpoint(this._client);

  /// Lists all records from `/mpls/interface`.
  ///
  /// Equivalent to `GET /mpls/interface`.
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
    return _client.print('/mpls/interface', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/mpls/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/interface', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Short description of the interface (string value)
    String? comment,
    String? copyFrom,

    /// If set to yes then this configuration is ignored.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Whether to allow MPLS input on the interface
    /// Allowed: 'no', 'yes'
    String? input,

    /// Name of the interface or interface-list to match.
    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interface$,

    /// The option represents how big packets can be carried over the interface with added MPLS labels.
    String? mplsMtu,
    String? placeBefore,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/interface', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'input': ?input,
      'interface': ?interface$,
      'mpls-mtu': ?mplsMtu,
      'place-before': ?placeBefore,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Short description of the interface (string value)
    String? comment,

    /// If set to yes then this configuration is ignored.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Whether to allow MPLS input on the interface
    /// Allowed: 'no', 'yes'
    String? input,

    /// Name of the interface or interface-list to match.
    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interface$,

    /// The option represents how big packets can be carried over the interface with added MPLS labels.
    String? mplsMtu,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/interface', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'input': ?input,
      'interface': ?interface$,
      'mpls-mtu': ?mplsMtu,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/interface', itemId);
  }

  /// Calls `POST /mpls/interface/comment` — comment.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> comment({
    /// Short description of the interface (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/interface/disable` — disable.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/interface/edit` — edit.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'input', 'interface', 'mpls-mtu'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/interface/enable` — enable.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/interface/export` — export.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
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
      '/mpls/interface/export',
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

  /// Calls `POST /mpls/interface/find` — find.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/interface/move` — move.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/interface/print` — print.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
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

    /// Allowed: 'about', 'builtin', 'comment', 'disabled', 'input', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'builtin', 'comment', 'disabled', 'input', …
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
      '/mpls/interface/print',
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

  /// Calls `POST /mpls/interface/reset` — reset.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> reset({
    /// Short description of the interface (string value)
    String? comment,

    /// If set to yes then this configuration is ignored.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Whether to allow MPLS input on the interface
    /// Allowed: 'no', 'yes'
    String? input,

    /// Name of the interface or interface-list to match.
    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interface$,

    /// The option represents how big packets can be carried over the interface with added MPLS labels.
    String? mplsMtu,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'input': ?input,
        'interface': ?interface$,
        'mpls-mtu': ?mplsMtu,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/interface/unset` — unset.
  ///
  /// See: [RouterOS Manual — MPLS MTU, Forwarding and Label Bindings](https://help.mikrotik.com/docs/spaces/ROS/pages/128974876/MPLS%2BMTU%2C%2BForwarding%2Band%2BLabel%2BBindings)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'input', 'mpls-mtu'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/interface/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/ldp`.
///
/// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
class MplsLdpEndpoint {
  final MikrotikClient _client;
  const MplsLdpEndpoint(this._client);

  /// Lists all records from `/mpls/ldp`.
  ///
  /// Equivalent to `GET /mpls/ldp`.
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
    return _client.print('/mpls/ldp', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/mpls/ldp/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/ldp', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/ldp`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Defines whether to map label for the default route.
    /// Allowed: 'no', 'yes'
    String? distributeForDefault,

    /// Max hop limit used for loop detection. Works in combination with the loop-detect property.
    String? hopLimit,

    /// Defines whether to run LSP loop detection. Will not work correctly if not enabled on all LSRs. Should be used only on non-TTL networks such as ATMs.
    /// Allowed: 'no', 'yes'
    String? loopDetect,

    /// Unique label switching router's ID. (A.B.C.D    (IP address))
    String? lsrId,

    /// Max path vector limit used for loop detection. Works in combination with the loop-detect property.
    String? pathVectorLimit,

    /// Determining which address family connection is preferred. Value is also set in dual-stack element (if used).
    /// Allowed: 'ip', 'ipv6'
    String? preferredAfi,

    /// Specifies LDP session connections origin addresses and also advertises these addresses as transport addresses to LDP neighbors.
    String? transportAddresses,

    /// Whether to distribute explicit-null label bindings.
    /// Allowed: 'no', 'yes'
    String? useExplicitNull,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/ldp', <String, String>{
      'afi': ?afi,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'distribute-for-default': ?distributeForDefault,
      'hop-limit': ?hopLimit,
      'loop-detect': ?loopDetect,
      'lsr-id': ?lsrId,
      'path-vector-limit': ?pathVectorLimit,
      'preferred-afi': ?preferredAfi,
      'transport-addresses': ?transportAddresses,
      'use-explicit-null': ?useExplicitNull,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/ldp/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Defines whether to map label for the default route.
    /// Allowed: 'no', 'yes'
    String? distributeForDefault,

    /// Max hop limit used for loop detection. Works in combination with the loop-detect property.
    String? hopLimit,

    /// Defines whether to run LSP loop detection. Will not work correctly if not enabled on all LSRs. Should be used only on non-TTL networks such as ATMs.
    /// Allowed: 'no', 'yes'
    String? loopDetect,

    /// Unique label switching router's ID. (A.B.C.D    (IP address))
    String? lsrId,
    String? numbers,

    /// Max path vector limit used for loop detection. Works in combination with the loop-detect property.
    String? pathVectorLimit,

    /// Determining which address family connection is preferred. Value is also set in dual-stack element (if used).
    /// Allowed: 'ip', 'ipv6'
    String? preferredAfi,

    /// Specifies LDP session connections origin addresses and also advertises these addresses as transport addresses to LDP neighbors.
    String? transportAddresses,

    /// Whether to distribute explicit-null label bindings.
    /// Allowed: 'no', 'yes'
    String? useExplicitNull,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/ldp', itemId, <String, String>{
      'afi': ?afi,
      'comment': ?comment,
      'disabled': ?disabled,
      'distribute-for-default': ?distributeForDefault,
      'hop-limit': ?hopLimit,
      'loop-detect': ?loopDetect,
      'lsr-id': ?lsrId,
      'numbers': ?numbers,
      'path-vector-limit': ?pathVectorLimit,
      'preferred-afi': ?preferredAfi,
      'transport-addresses': ?transportAddresses,
      'use-explicit-null': ?useExplicitNull,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/ldp`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/ldp', itemId);
  }

  /// Calls `POST /mpls/ldp/comment` — comment.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/disable` — disable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/edit` — edit.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'afi', 'comment', 'distribute-for-default', 'hop-limit', 'loop-detect', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/enable` — enable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/export` — export.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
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
      '/mpls/ldp/export',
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

  /// Calls `POST /mpls/ldp/find` — find.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/print` — print.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,

    /// Short description of the entry
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'afi', 'comment', 'disabled', 'distribute-for-default', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'afi', 'comment', 'disabled', 'distribute-for-default', …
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
      '/mpls/ldp/print',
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

  /// Calls `POST /mpls/ldp/reset` — reset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> reset({
    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Defines whether to map label for the default route.
    /// Allowed: 'no', 'yes'
    String? distributeForDefault,

    /// Max hop limit used for loop detection. Works in combination with the loop-detect property.
    String? hopLimit,

    /// Defines whether to run LSP loop detection. Will not work correctly if not enabled on all LSRs. Should be used only on non-TTL networks such as ATMs.
    /// Allowed: 'no', 'yes'
    String? loopDetect,

    /// Unique label switching router's ID. (A.B.C.D    (IP address))
    String? lsrId,
    String? numbers,

    /// Max path vector limit used for loop detection. Works in combination with the loop-detect property.
    String? pathVectorLimit,

    /// Determining which address family connection is preferred. Value is also set in dual-stack element (if used).
    /// Allowed: 'ip', 'ipv6'
    String? preferredAfi,

    /// Specifies LDP session connections origin addresses and also advertises these addresses as transport addresses to LDP neighbors.
    String? transportAddresses,

    /// Whether to distribute explicit-null label bindings.
    /// Allowed: 'no', 'yes'
    String? useExplicitNull,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/reset',
      params: <String, String>{
        'afi': ?afi,
        'comment': ?comment,
        'disabled': ?disabled,
        'distribute-for-default': ?distributeForDefault,
        'hop-limit': ?hopLimit,
        'loop-detect': ?loopDetect,
        'lsr-id': ?lsrId,
        'numbers': ?numbers,
        'path-vector-limit': ?pathVectorLimit,
        'preferred-afi': ?preferredAfi,
        'transport-addresses': ?transportAddresses,
        'use-explicit-null': ?useExplicitNull,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/unset` — unset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'afi', 'distribute-for-default', 'hop-limit', 'loop-detect', 'lsr-id', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/ldp/accept-filter`.
class MplsLdpAcceptFilterEndpoint {
  final MikrotikClient _client;
  const MplsLdpAcceptFilterEndpoint(this._client);

  /// Lists all records from `/mpls/ldp/accept-filter`.
  ///
  /// Equivalent to `GET /mpls/ldp/accept-filter`.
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
    return _client.print(
      '/mpls/ldp/accept-filter',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/ldp/accept-filter/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/ldp/accept-filter', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/ldp/accept-filter`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'yes'
    String? accept,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? neighbor,
    String? placeBefore,
    String? prefix,

    /// Allowed: 'main', 'any'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/ldp/accept-filter', <String, String>{
      'accept': ?accept,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'neighbor': ?neighbor,
      'place-before': ?placeBefore,
      'prefix': ?prefix,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/ldp/accept-filter/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? accept,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? neighbor,
    String? numbers,
    String? prefix,

    /// Allowed: 'main', 'any'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/ldp/accept-filter', itemId, <String, String>{
      'accept': ?accept,
      'comment': ?comment,
      'disabled': ?disabled,
      'neighbor': ?neighbor,
      'numbers': ?numbers,
      'prefix': ?prefix,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/ldp/accept-filter`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/ldp/accept-filter', itemId);
  }

  /// Calls `POST /mpls/ldp/accept-filter/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/accept-filter/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/accept-filter/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'accept', 'comment', 'neighbor', 'prefix', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/accept-filter/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/accept-filter/export` — export.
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
      '/mpls/ldp/accept-filter/export',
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

  /// Calls `POST /mpls/ldp/accept-filter/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/accept-filter/move` — move.
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/accept-filter/print` — print.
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

    /// Allowed: 'about', 'accept', 'comment', 'disabled', 'neighbor', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'accept', 'comment', 'disabled', 'neighbor', …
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
      '/mpls/ldp/accept-filter/print',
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

  /// Calls `POST /mpls/ldp/accept-filter/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? accept,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? neighbor,
    String? numbers,
    String? prefix,

    /// Allowed: 'main', 'any'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/reset',
      params: <String, String>{
        'accept': ?accept,
        'comment': ?comment,
        'disabled': ?disabled,
        'neighbor': ?neighbor,
        'numbers': ?numbers,
        'prefix': ?prefix,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/accept-filter/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'accept', 'neighbor', 'prefix', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/accept-filter/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/ldp/advertise-filter`.
///
/// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
class MplsLdpAdvertiseFilterEndpoint {
  final MikrotikClient _client;
  const MplsLdpAdvertiseFilterEndpoint(this._client);

  /// Lists all records from `/mpls/ldp/advertise-filter`.
  ///
  /// Equivalent to `GET /mpls/ldp/advertise-filter`.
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
    return _client.print(
      '/mpls/ldp/advertise-filter',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/ldp/advertise-filter/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/mpls/ldp/advertise-filter',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/mpls/ldp/advertise-filter`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Whether to advertise label bindings to the neighbors for the specified prefix.
    /// Allowed: 'no', 'yes'
    String? advertise,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Neighbor to which this filter applies.
    String? neighbor,
    String? placeBefore,

    /// Prefix to match.
    String? prefix,

    /// Allowed: 'main', 'any'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/ldp/advertise-filter', <String, String>{
      'advertise': ?advertise,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'neighbor': ?neighbor,
      'place-before': ?placeBefore,
      'prefix': ?prefix,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/ldp/advertise-filter/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Whether to advertise label bindings to the neighbors for the specified prefix.
    /// Allowed: 'no', 'yes'
    String? advertise,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Neighbor to which this filter applies.
    String? neighbor,
    String? numbers,

    /// Prefix to match.
    String? prefix,

    /// Allowed: 'main', 'any'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/ldp/advertise-filter', itemId, <String, String>{
      'advertise': ?advertise,
      'comment': ?comment,
      'disabled': ?disabled,
      'neighbor': ?neighbor,
      'numbers': ?numbers,
      'prefix': ?prefix,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/ldp/advertise-filter`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/ldp/advertise-filter', itemId);
  }

  /// Calls `POST /mpls/ldp/advertise-filter/comment` — comment.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/advertise-filter/disable` — disable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/advertise-filter/edit` — edit.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'advertise', 'comment', 'neighbor', 'prefix', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/advertise-filter/enable` — enable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/advertise-filter/export` — export.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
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
      '/mpls/ldp/advertise-filter/export',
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

  /// Calls `POST /mpls/ldp/advertise-filter/find` — find.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/advertise-filter/move` — move.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/advertise-filter/print` — print.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,

    /// Short description of the entry
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'advertise', 'comment', 'disabled', 'neighbor', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'advertise', 'comment', 'disabled', 'neighbor', …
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
      '/mpls/ldp/advertise-filter/print',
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

  /// Calls `POST /mpls/ldp/advertise-filter/reset` — reset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> reset({
    /// Whether to advertise label bindings to the neighbors for the specified prefix.
    /// Allowed: 'no', 'yes'
    String? advertise,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Neighbor to which this filter applies.
    String? neighbor,
    String? numbers,

    /// Prefix to match.
    String? prefix,

    /// Allowed: 'main', 'any'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/reset',
      params: <String, String>{
        'advertise': ?advertise,
        'comment': ?comment,
        'disabled': ?disabled,
        'neighbor': ?neighbor,
        'numbers': ?numbers,
        'prefix': ?prefix,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/advertise-filter/unset` — unset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'advertise', 'neighbor', 'prefix', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/advertise-filter/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/ldp/interface`.
class MplsLdpInterfaceEndpoint {
  final MikrotikClient _client;
  const MplsLdpInterfaceEndpoint(this._client);

  /// Lists all records from `/mpls/ldp/interface`.
  ///
  /// Equivalent to `GET /mpls/ldp/interface`.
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
    return _client.print('/mpls/ldp/interface', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/mpls/ldp/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/ldp/interface', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/ldp/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'yes'
    String? acceptDynamicNeighbors,

    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? helloInterval,

    /// time interval
    String? holdTime,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interface$,
    String? transportAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/ldp/interface', <String, String>{
      'accept-dynamic-neighbors': ?acceptDynamicNeighbors,
      'afi': ?afi,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'hello-interval': ?helloInterval,
      'hold-time': ?holdTime,
      'interface': ?interface$,
      'transport-addresses': ?transportAddresses,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/ldp/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? acceptDynamicNeighbors,

    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? helloInterval,

    /// time interval
    String? holdTime,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interface$,
    String? numbers,
    String? transportAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/ldp/interface', itemId, <String, String>{
      'accept-dynamic-neighbors': ?acceptDynamicNeighbors,
      'afi': ?afi,
      'comment': ?comment,
      'disabled': ?disabled,
      'hello-interval': ?helloInterval,
      'hold-time': ?holdTime,
      'interface': ?interface$,
      'numbers': ?numbers,
      'transport-addresses': ?transportAddresses,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/ldp/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/ldp/interface', itemId);
  }

  /// Calls `POST /mpls/ldp/interface/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/interface/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/interface/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'accept-dynamic-neighbors', 'afi', 'comment', 'hello-interval', 'hold-time', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/interface/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/interface/export` — export.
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
      '/mpls/ldp/interface/export',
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

  /// Calls `POST /mpls/ldp/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/interface/print` — print.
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

    /// Allowed: 'about', 'accept-dynamic-neighbors', 'afi', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'accept-dynamic-neighbors', 'afi', 'comment', 'disabled', …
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
      '/mpls/ldp/interface/print',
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

  /// Calls `POST /mpls/ldp/interface/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? acceptDynamicNeighbors,

    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? helloInterval,

    /// time interval
    String? holdTime,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interface$,
    String? numbers,
    String? transportAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/interface/reset',
      params: <String, String>{
        'accept-dynamic-neighbors': ?acceptDynamicNeighbors,
        'afi': ?afi,
        'comment': ?comment,
        'disabled': ?disabled,
        'hello-interval': ?helloInterval,
        'hold-time': ?holdTime,
        'interface': ?interface$,
        'numbers': ?numbers,
        'transport-addresses': ?transportAddresses,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/interface/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'accept-dynamic-neighbors', 'afi', 'hello-interval', 'hold-time', 'transport-addresses'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/interface/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/ldp/local-mapping`.
///
/// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
class MplsLdpLocalMappingEndpoint {
  final MikrotikClient _client;
  const MplsLdpLocalMappingEndpoint(this._client);

  /// Lists all records from `/mpls/ldp/local-mapping`.
  ///
  /// Equivalent to `GET /mpls/ldp/local-mapping`.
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
    return _client.print(
      '/mpls/ldp/local-mapping',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/ldp/local-mapping/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/ldp/local-mapping', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/ldp/local-mapping`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Destination prefix the label is assigned to.
    String? dstAddress,

    /// Label number assigned to destination.
    /// Allowed: 'alert', 'expl-null', 'expl-null6', 'impl-null'
    String? label,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/ldp/local-mapping', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'label': ?label,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/ldp/local-mapping/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Destination prefix the label is assigned to.
    String? dstAddress,

    /// Label number assigned to destination.
    /// Allowed: 'alert', 'expl-null', 'expl-null6', 'impl-null'
    String? label,
    String? numbers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/ldp/local-mapping', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'label': ?label,
      'numbers': ?numbers,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/ldp/local-mapping`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/ldp/local-mapping', itemId);
  }

  /// Calls `POST /mpls/ldp/local-mapping/comment` — comment.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/local-mapping/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/local-mapping/disable` — disable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/local-mapping/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/local-mapping/edit` — edit.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'dst-address', 'label', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/local-mapping/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/local-mapping/enable` — enable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/local-mapping/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/local-mapping/export` — export.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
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
      '/mpls/ldp/local-mapping/export',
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

  /// Calls `POST /mpls/ldp/local-mapping/find` — find.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/local-mapping/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/local-mapping/print` — print.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,

    /// Short description of the entry
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'adv-path', 'comment', 'disabled', 'dst-address', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'adv-path', 'comment', 'disabled', 'dst-address', …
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
      '/mpls/ldp/local-mapping/print',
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

  /// Calls `POST /mpls/ldp/local-mapping/reset` — reset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Destination prefix the label is assigned to.
    String? dstAddress,

    /// Label number assigned to destination.
    /// Allowed: 'alert', 'expl-null', 'expl-null6', 'impl-null'
    String? label,
    String? numbers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/local-mapping/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'dst-address': ?dstAddress,
        'label': ?label,
        'numbers': ?numbers,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/local-mapping/unset` — unset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'dst-address', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/local-mapping/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/ldp/neighbor`.
///
/// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
class MplsLdpNeighborEndpoint {
  final MikrotikClient _client;
  const MplsLdpNeighborEndpoint(this._client);

  /// Lists all records from `/mpls/ldp/neighbor`.
  ///
  /// Equivalent to `GET /mpls/ldp/neighbor`.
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
    return _client.print('/mpls/ldp/neighbor', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/mpls/ldp/neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/ldp/neighbor', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/ldp/neighbor`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Specifies whether to try to send targeted hellos, used for targeted (not directly connected) LDP sessions.
    /// Allowed: 'no', 'yes'
    String? sendTargeted,

    /// Remote transport address.
    /// Allowed: 'ether1', 'lo'
    String? transport,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/ldp/neighbor', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'send-targeted': ?sendTargeted,
      'transport': ?transport,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/ldp/neighbor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Specifies whether to try to send targeted hellos, used for targeted (not directly connected) LDP sessions.
    /// Allowed: 'no', 'yes'
    String? sendTargeted,

    /// Remote transport address.
    /// Allowed: 'ether1', 'lo'
    String? transport,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/ldp/neighbor', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'send-targeted': ?sendTargeted,
      'transport': ?transport,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/ldp/neighbor`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/ldp/neighbor', itemId);
  }

  /// Calls `POST /mpls/ldp/neighbor/comment` — comment.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/neighbor/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/neighbor/disable` — disable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/neighbor/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/neighbor/edit` — edit.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'send-targeted', 'transport'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/neighbor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/neighbor/enable` — enable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/neighbor/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/neighbor/export` — export.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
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
      '/mpls/ldp/neighbor/export',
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

  /// Calls `POST /mpls/ldp/neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,

    /// Short description of the entry
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'active-connect', 'addresses', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active-connect', 'addresses', 'comment', 'disabled', …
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
      '/mpls/ldp/neighbor/print',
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

  /// Calls `POST /mpls/ldp/neighbor/reset` — reset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Specifies whether to try to send targeted hellos, used for targeted (not directly connected) LDP sessions.
    /// Allowed: 'no', 'yes'
    String? sendTargeted,

    /// Remote transport address.
    /// Allowed: 'ether1', 'lo'
    String? transport,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/neighbor/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'send-targeted': ?sendTargeted,
        'transport': ?transport,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/neighbor/unset` — unset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'send-targeted'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/neighbor/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/ldp/remote-mapping`.
///
/// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
class MplsLdpRemoteMappingEndpoint {
  final MikrotikClient _client;
  const MplsLdpRemoteMappingEndpoint(this._client);

  /// Lists all records from `/mpls/ldp/remote-mapping`.
  ///
  /// Equivalent to `GET /mpls/ldp/remote-mapping`.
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
    return _client.print(
      '/mpls/ldp/remote-mapping',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/ldp/remote-mapping/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/ldp/remote-mapping', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/ldp/remote-mapping`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Destination prefix the label is assigned to.
    String? dstAddress,

    /// Label number assigned to destination.
    /// Allowed: 'alert', 'expl-null', 'expl-null6', 'impl-null'
    String? label,

    /// Allowed: 'ether1', 'lo'
    String? nexthop,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/ldp/remote-mapping', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'label': ?label,
      'nexthop': ?nexthop,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/ldp/remote-mapping/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Destination prefix the label is assigned to.
    String? dstAddress,

    /// Label number assigned to destination.
    /// Allowed: 'alert', 'expl-null', 'expl-null6', 'impl-null'
    String? label,

    /// Allowed: 'ether1', 'lo'
    String? nexthop,
    String? numbers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/ldp/remote-mapping', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'label': ?label,
      'nexthop': ?nexthop,
      'numbers': ?numbers,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/ldp/remote-mapping`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/ldp/remote-mapping', itemId);
  }

  /// Calls `POST /mpls/ldp/remote-mapping/comment` — comment.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/remote-mapping/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/remote-mapping/disable` — disable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/remote-mapping/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/remote-mapping/edit` — edit.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'dst-address', 'label', 'nexthop', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/remote-mapping/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/remote-mapping/enable` — enable.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/remote-mapping/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/remote-mapping/export` — export.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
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
      '/mpls/ldp/remote-mapping/export',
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

  /// Calls `POST /mpls/ldp/remote-mapping/find` — find.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/remote-mapping/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/ldp/remote-mapping/print` — print.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,

    /// Short description of the entry
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'dst-address', 'dynamic', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'dst-address', 'dynamic', …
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
      '/mpls/ldp/remote-mapping/print',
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

  /// Calls `POST /mpls/ldp/remote-mapping/reset` — reset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Destination prefix the label is assigned to.
    String? dstAddress,

    /// Label number assigned to destination.
    /// Allowed: 'alert', 'expl-null', 'expl-null6', 'impl-null'
    String? label,

    /// Allowed: 'ether1', 'lo'
    String? nexthop,
    String? numbers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/remote-mapping/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'dst-address': ?dstAddress,
        'label': ?label,
        'nexthop': ?nexthop,
        'numbers': ?numbers,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/ldp/remote-mapping/unset` — unset.
  ///
  /// See: [RouterOS Manual — LDP](https://help.mikrotik.com/docs/spaces/ROS/pages/121995275/LDP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/ldp/remote-mapping/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/mangle`.
///
/// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
class MplsMangleEndpoint {
  final MikrotikClient _client;
  const MplsMangleEndpoint(this._client);

  /// Lists all records from `/mpls/mangle`.
  ///
  /// Equivalent to `GET /mpls/mangle`.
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
    return _client.print('/mpls/mangle', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/mpls/mangle/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/mangle', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/mangle`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// forward|output[,Chain*]
    /// Allowed: 'forward', 'output'
    String? chain,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 0|1|2|3|4|5|6|7[,Exp*]
    /// Allowed: '0', '1', '2', '3', '4', …
    String? exp,

    /// Allowed: '0', '1', '2', '3', '4', …
    String? setExp,

    /// Allowed: 'no-mark'
    String? setMark,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/mangle', <String, String>{
      'chain': ?chain,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'exp': ?exp,
      'set-exp': ?setExp,
      'set-mark': ?setMark,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/mangle/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// forward|output[,Chain*]
    /// Allowed: 'forward', 'output'
    String? chain,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 0|1|2|3|4|5|6|7[,Exp*]
    /// Allowed: '0', '1', '2', '3', '4', …
    String? exp,
    String? numbers,

    /// Allowed: '0', '1', '2', '3', '4', …
    String? setExp,

    /// Allowed: 'no-mark'
    String? setMark,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/mangle', itemId, <String, String>{
      'chain': ?chain,
      'comment': ?comment,
      'disabled': ?disabled,
      'exp': ?exp,
      'numbers': ?numbers,
      'set-exp': ?setExp,
      'set-mark': ?setMark,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/mangle`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/mangle', itemId);
  }

  /// Calls `POST /mpls/mangle/comment` — comment.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/mangle/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/mangle/disable` — disable.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/mangle/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/mangle/edit` — edit.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'chain', 'comment', 'exp', 'set-exp', 'set-mark'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/mangle/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/mangle/enable` — enable.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/mangle/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/mangle/export` — export.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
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
      '/mpls/mangle/export',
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

  /// Calls `POST /mpls/mangle/find` — find.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/mangle/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/mangle/print` — print.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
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

    /// Allowed: 'about', 'chain', 'comment', 'disabled', 'exp', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'chain', 'comment', 'disabled', 'exp', …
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
      '/mpls/mangle/print',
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

  /// Calls `POST /mpls/mangle/reset` — reset.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
  Future<RosResponse> reset({
    /// forward|output[,Chain*]
    /// Allowed: 'forward', 'output'
    String? chain,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 0|1|2|3|4|5|6|7[,Exp*]
    /// Allowed: '0', '1', '2', '3', '4', …
    String? exp,
    String? numbers,

    /// Allowed: '0', '1', '2', '3', '4', …
    String? setExp,

    /// Allowed: 'no-mark'
    String? setMark,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/mangle/reset',
      params: <String, String>{
        'chain': ?chain,
        'comment': ?comment,
        'disabled': ?disabled,
        'exp': ?exp,
        'numbers': ?numbers,
        'set-exp': ?setExp,
        'set-mark': ?setMark,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/mangle/unset` — unset.
  ///
  /// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'chain', 'exp', 'set-exp', 'set-mark'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/mangle/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/mangle/reset-counters`.
///
/// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
class MplsMangleResetCountersEndpoint {
  final MikrotikClient _client;
  const MplsMangleResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/mpls/mangle/reset-counters-all`.
///
/// See: [RouterOS Manual — EXP bit and MPLS Queuing](https://help.mikrotik.com/docs/spaces/ROS/pages/122388503/EXP%2Bbit%2Band%2BMPLS%2BQueuing)
class MplsMangleResetCountersAllEndpoint {
  final MikrotikClient _client;
  const MplsMangleResetCountersAllEndpoint(this._client);
}

/// Typed endpoints for `/mpls/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class MplsSettingsEndpoint {
  final MikrotikClient _client;
  const MplsSettingsEndpoint(this._client);

  /// Lists all records from `/mpls/settings`.
  ///
  /// Equivalent to `GET /mpls/settings`.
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
    return _client.print('/mpls/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/mpls/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/mpls/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allows Fast Path.
    /// Allowed: 'yes', 'no'
    String? allowFastPath,
    String? dynamicLabelRange,

    /// Allowed: 'yes', 'no'
    String? propagateTtl,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/settings', itemId, <String, String>{
      'allow-fast-path': ?allowFastPath,
      'dynamic-label-range': ?dynamicLabelRange,
      'propagate-ttl': ?propagateTtl,
      ...extra,
    });
  }

  /// Calls `POST /mpls/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> edit({
    /// Allowed: 'allow-fast-path', 'dynamic-label-range', 'propagate-ttl'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /mpls/settings/export` — export.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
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
      '/mpls/settings/export',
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

  /// Calls `POST /mpls/settings/print` — print.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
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
      '/mpls/settings/print',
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

  /// Calls `POST /mpls/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> reset({
    /// Allows Fast Path.
    /// Allowed: 'yes', 'no'
    String? allowFastPath,
    String? dynamicLabelRange,

    /// Allowed: 'yes', 'no'
    String? propagateTtl,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/settings/reset',
      params: <String, String>{
        'allow-fast-path': ?allowFastPath,
        'dynamic-label-range': ?dynamicLabelRange,
        'propagate-ttl': ?propagateTtl,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/traffic-eng`.
///
/// See: [RouterOS Manual — Traffic Eng](https://help.mikrotik.com/docs/spaces/ROS/pages/40992796/Traffic%2BEng)
class MplsTrafficEngEndpoint {
  final MikrotikClient _client;
  const MplsTrafficEngEndpoint(this._client);

  /// Calls `POST /mpls/traffic-eng/export` — export.
  ///
  /// See: [RouterOS Manual — Traffic Eng](https://help.mikrotik.com/docs/spaces/ROS/pages/40992796/Traffic%2BEng)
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
      '/mpls/traffic-eng/export',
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

/// Typed endpoints for `/mpls/traffic-eng/flow`.
class MplsTrafficEngFlowEndpoint {
  final MikrotikClient _client;
  const MplsTrafficEngFlowEndpoint(this._client);

  /// Lists all records from `/mpls/traffic-eng/flow`.
  ///
  /// Equivalent to `GET /mpls/traffic-eng/flow`.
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
    return _client.print(
      '/mpls/traffic-eng/flow',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/traffic-eng/flow/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/traffic-eng/flow', itemId, proplist: proplist);
  }

  /// Calls `POST /mpls/traffic-eng/flow/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/flow/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/flow/print` — print.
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

    /// Allowed: 'about', 'blockade', 'bw', 'egress', 'forwarding', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'blockade', 'bw', 'egress', 'forwarding', …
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
      '/mpls/traffic-eng/flow/print',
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
}

/// Typed endpoints for `/mpls/traffic-eng/interface`.
class MplsTrafficEngInterfaceEndpoint {
  final MikrotikClient _client;
  const MplsTrafficEngInterfaceEndpoint(this._client);

  /// Lists all records from `/mpls/traffic-eng/interface`.
  ///
  /// Equivalent to `GET /mpls/traffic-eng/interface`.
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
    return _client.print(
      '/mpls/traffic-eng/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/traffic-eng/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/mpls/traffic-eng/interface',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/mpls/traffic-eng/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? bandwidth,
    String? blockadeKFactor,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? downFloodThresholds,

    /// time interval
    String? igpFloodPeriod,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? kFactor,

    /// time interval
    String? refreshTime,
    String? resourceClass,
    String? teMetric,
    String? upFloodThresholds,

    /// Allowed: 'no', 'yes'
    String? useUdp,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/traffic-eng/interface', <String, String>{
      'bandwidth': ?bandwidth,
      'blockade-k-factor': ?blockadeKFactor,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'down-flood-thresholds': ?downFloodThresholds,
      'igp-flood-period': ?igpFloodPeriod,
      'interface': ?interface$,
      'k-factor': ?kFactor,
      'refresh-time': ?refreshTime,
      'resource-class': ?resourceClass,
      'te-metric': ?teMetric,
      'up-flood-thresholds': ?upFloodThresholds,
      'use-udp': ?useUdp,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/traffic-eng/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? bandwidth,
    String? blockadeKFactor,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? downFloodThresholds,

    /// time interval
    String? igpFloodPeriod,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? kFactor,
    String? numbers,

    /// time interval
    String? refreshTime,
    String? resourceClass,
    String? teMetric,
    String? upFloodThresholds,

    /// Allowed: 'no', 'yes'
    String? useUdp,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/traffic-eng/interface', itemId, <String, String>{
      'bandwidth': ?bandwidth,
      'blockade-k-factor': ?blockadeKFactor,
      'comment': ?comment,
      'disabled': ?disabled,
      'down-flood-thresholds': ?downFloodThresholds,
      'igp-flood-period': ?igpFloodPeriod,
      'interface': ?interface$,
      'k-factor': ?kFactor,
      'numbers': ?numbers,
      'refresh-time': ?refreshTime,
      'resource-class': ?resourceClass,
      'te-metric': ?teMetric,
      'up-flood-thresholds': ?upFloodThresholds,
      'use-udp': ?useUdp,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/traffic-eng/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/traffic-eng/interface', itemId);
  }

  /// Calls `POST /mpls/traffic-eng/interface/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/interface/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/interface/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bandwidth', 'blockade-k-factor', 'comment', 'down-flood-thresholds', 'igp-flood-period', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/interface/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/interface/export` — export.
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
      '/mpls/traffic-eng/interface/export',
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

  /// Calls `POST /mpls/traffic-eng/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/interface/print` — print.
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

    /// Allowed: 'about', 'bandwidth', 'blockade-k-factor', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bandwidth', 'blockade-k-factor', 'comment', 'disabled', …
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
      '/mpls/traffic-eng/interface/print',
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

  /// Calls `POST /mpls/traffic-eng/interface/reset` — reset.
  Future<RosResponse> reset({
    String? bandwidth,
    String? blockadeKFactor,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? downFloodThresholds,

    /// time interval
    String? igpFloodPeriod,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? kFactor,
    String? numbers,

    /// time interval
    String? refreshTime,
    String? resourceClass,
    String? teMetric,
    String? upFloodThresholds,

    /// Allowed: 'no', 'yes'
    String? useUdp,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/interface/reset',
      params: <String, String>{
        'bandwidth': ?bandwidth,
        'blockade-k-factor': ?blockadeKFactor,
        'comment': ?comment,
        'disabled': ?disabled,
        'down-flood-thresholds': ?downFloodThresholds,
        'igp-flood-period': ?igpFloodPeriod,
        'interface': ?interface$,
        'k-factor': ?kFactor,
        'numbers': ?numbers,
        'refresh-time': ?refreshTime,
        'resource-class': ?resourceClass,
        'te-metric': ?teMetric,
        'up-flood-thresholds': ?upFloodThresholds,
        'use-udp': ?useUdp,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/interface/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'bandwidth', 'blockade-k-factor', 'down-flood-thresholds', 'igp-flood-period', 'k-factor', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/interface/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/traffic-eng/path`.
class MplsTrafficEngPathEndpoint {
  final MikrotikClient _client;
  const MplsTrafficEngPathEndpoint(this._client);

  /// Lists all records from `/mpls/traffic-eng/path`.
  ///
  /// Equivalent to `GET /mpls/traffic-eng/path`.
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
    return _client.print(
      '/mpls/traffic-eng/path',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/traffic-eng/path/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/traffic-eng/path', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/traffic-eng/path`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? affinityExclude,
    String? affinityIncludeAll,
    String? affinityIncludeAny,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? holdingPriority,
    String? hops,

    /// string value
    String? name,

    /// Allowed: 'no', 'yes'
    String? recordRoute,

    /// time interval
    String? reoptimizeInterval,
    String? setupPriority,

    /// Allowed: 'no', 'yes'
    String? useCspf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/traffic-eng/path', <String, String>{
      'affinity-exclude': ?affinityExclude,
      'affinity-include-all': ?affinityIncludeAll,
      'affinity-include-any': ?affinityIncludeAny,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'holding-priority': ?holdingPriority,
      'hops': ?hops,
      'name': ?name,
      'record-route': ?recordRoute,
      'reoptimize-interval': ?reoptimizeInterval,
      'setup-priority': ?setupPriority,
      'use-cspf': ?useCspf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/traffic-eng/path/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? affinityExclude,
    String? affinityIncludeAll,
    String? affinityIncludeAny,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? holdingPriority,
    String? hops,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? recordRoute,

    /// time interval
    String? reoptimizeInterval,
    String? setupPriority,

    /// Allowed: 'no', 'yes'
    String? useCspf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/traffic-eng/path', itemId, <String, String>{
      'affinity-exclude': ?affinityExclude,
      'affinity-include-all': ?affinityIncludeAll,
      'affinity-include-any': ?affinityIncludeAny,
      'comment': ?comment,
      'disabled': ?disabled,
      'holding-priority': ?holdingPriority,
      'hops': ?hops,
      'name': ?name,
      'numbers': ?numbers,
      'record-route': ?recordRoute,
      'reoptimize-interval': ?reoptimizeInterval,
      'setup-priority': ?setupPriority,
      'use-cspf': ?useCspf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/traffic-eng/path`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/traffic-eng/path', itemId);
  }

  /// Calls `POST /mpls/traffic-eng/path/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/path/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/path/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/path/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/path/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'comment', 'holding-priority', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/path/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/path/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/path/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/path/export` — export.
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
      '/mpls/traffic-eng/path/export',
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

  /// Calls `POST /mpls/traffic-eng/path/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/path/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/path/print` — print.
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

    /// Allowed: 'about', 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'comment', …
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
      '/mpls/traffic-eng/path/print',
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

  /// Calls `POST /mpls/traffic-eng/path/reset` — reset.
  Future<RosResponse> reset({
    String? affinityExclude,
    String? affinityIncludeAll,
    String? affinityIncludeAny,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? holdingPriority,
    String? hops,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? recordRoute,

    /// time interval
    String? reoptimizeInterval,
    String? setupPriority,

    /// Allowed: 'no', 'yes'
    String? useCspf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/path/reset',
      params: <String, String>{
        'affinity-exclude': ?affinityExclude,
        'affinity-include-all': ?affinityIncludeAll,
        'affinity-include-any': ?affinityIncludeAny,
        'comment': ?comment,
        'disabled': ?disabled,
        'holding-priority': ?holdingPriority,
        'hops': ?hops,
        'name': ?name,
        'numbers': ?numbers,
        'record-route': ?recordRoute,
        'reoptimize-interval': ?reoptimizeInterval,
        'setup-priority': ?setupPriority,
        'use-cspf': ?useCspf,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/path/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'holding-priority', 'hops', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/path/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/traffic-eng/tunnel`.
class MplsTrafficEngTunnelEndpoint {
  final MikrotikClient _client;
  const MplsTrafficEngTunnelEndpoint(this._client);

  /// Lists all records from `/mpls/traffic-eng/tunnel`.
  ///
  /// Equivalent to `GET /mpls/traffic-eng/tunnel`.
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
    return _client.print(
      '/mpls/traffic-eng/tunnel',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/mpls/traffic-eng/tunnel/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/mpls/traffic-eng/tunnel', itemId, proplist: proplist);
  }

  /// Creates a new record at `/mpls/traffic-eng/tunnel`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? affinityExclude,
    String? affinityIncludeAll,
    String? affinityIncludeAny,

    /// 1s..71w2h27m52s950ms    (time interval)
    String? autoBandwidthAvgInterval,
    String? autoBandwidthRange,
    String? autoBandwidthReserve,

    /// 1m..71w2h27m52s950ms    (time interval)
    String? autoBandwidthUpdateInterval,
    String? bandwidth,

    /// Allowed: 'disabled'
    String? bandwidthLimit,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? fromAddress,
    String? holdingPriority,

    /// string value
    String? name,
    String? primaryPath,

    /// time interval
    String? primaryRetryInterval,

    /// Allowed: 'no', 'yes'
    String? recordRoute,

    /// time interval
    String? reoptimizeInterval,
    String? secondaryPaths,

    /// Allowed: 'no', 'yes'
    String? secondaryStandby,
    String? setupPriority,
    String? toAddress,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/mpls/traffic-eng/tunnel', <String, String>{
      'affinity-exclude': ?affinityExclude,
      'affinity-include-all': ?affinityIncludeAll,
      'affinity-include-any': ?affinityIncludeAny,
      'auto-bandwidth-avg-interval': ?autoBandwidthAvgInterval,
      'auto-bandwidth-range': ?autoBandwidthRange,
      'auto-bandwidth-reserve': ?autoBandwidthReserve,
      'auto-bandwidth-update-interval': ?autoBandwidthUpdateInterval,
      'bandwidth': ?bandwidth,
      'bandwidth-limit': ?bandwidthLimit,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'from-address': ?fromAddress,
      'holding-priority': ?holdingPriority,
      'name': ?name,
      'primary-path': ?primaryPath,
      'primary-retry-interval': ?primaryRetryInterval,
      'record-route': ?recordRoute,
      'reoptimize-interval': ?reoptimizeInterval,
      'secondary-paths': ?secondaryPaths,
      'secondary-standby': ?secondaryStandby,
      'setup-priority': ?setupPriority,
      'to-address': ?toAddress,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/mpls/traffic-eng/tunnel/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? affinityExclude,
    String? affinityIncludeAll,
    String? affinityIncludeAny,

    /// 1s..71w2h27m52s950ms    (time interval)
    String? autoBandwidthAvgInterval,
    String? autoBandwidthRange,
    String? autoBandwidthReserve,

    /// 1m..71w2h27m52s950ms    (time interval)
    String? autoBandwidthUpdateInterval,
    String? bandwidth,

    /// Allowed: 'disabled'
    String? bandwidthLimit,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? fromAddress,
    String? holdingPriority,

    /// string value
    String? name,
    String? numbers,
    String? primaryPath,

    /// time interval
    String? primaryRetryInterval,

    /// Allowed: 'no', 'yes'
    String? recordRoute,

    /// time interval
    String? reoptimizeInterval,
    String? secondaryPaths,

    /// Allowed: 'no', 'yes'
    String? secondaryStandby,
    String? setupPriority,
    String? toAddress,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/mpls/traffic-eng/tunnel', itemId, <String, String>{
      'affinity-exclude': ?affinityExclude,
      'affinity-include-all': ?affinityIncludeAll,
      'affinity-include-any': ?affinityIncludeAny,
      'auto-bandwidth-avg-interval': ?autoBandwidthAvgInterval,
      'auto-bandwidth-range': ?autoBandwidthRange,
      'auto-bandwidth-reserve': ?autoBandwidthReserve,
      'auto-bandwidth-update-interval': ?autoBandwidthUpdateInterval,
      'bandwidth': ?bandwidth,
      'bandwidth-limit': ?bandwidthLimit,
      'comment': ?comment,
      'disabled': ?disabled,
      'from-address': ?fromAddress,
      'holding-priority': ?holdingPriority,
      'name': ?name,
      'numbers': ?numbers,
      'primary-path': ?primaryPath,
      'primary-retry-interval': ?primaryRetryInterval,
      'record-route': ?recordRoute,
      'reoptimize-interval': ?reoptimizeInterval,
      'secondary-paths': ?secondaryPaths,
      'secondary-standby': ?secondaryStandby,
      'setup-priority': ?setupPriority,
      'to-address': ?toAddress,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/mpls/traffic-eng/tunnel`.
  Future<void> remove(String itemId) {
    return _client.remove('/mpls/traffic-eng/tunnel', itemId);
  }

  /// Calls `POST /mpls/traffic-eng/tunnel/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/tunnel/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/tunnel/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/tunnel/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/tunnel/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'auto-bandwidth-avg-interval', 'auto-bandwidth-range', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/tunnel/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/tunnel/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/tunnel/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/tunnel/export` — export.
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
      '/mpls/traffic-eng/tunnel/export',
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

  /// Calls `POST /mpls/traffic-eng/tunnel/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/tunnel/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /mpls/traffic-eng/tunnel/print` — print.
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

    /// Allowed: 'about', 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'auto-bandwidth-avg-interval', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'auto-bandwidth-avg-interval', …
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
      '/mpls/traffic-eng/tunnel/print',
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

  /// Calls `POST /mpls/traffic-eng/tunnel/reset` — reset.
  Future<RosResponse> reset({
    String? affinityExclude,
    String? affinityIncludeAll,
    String? affinityIncludeAny,

    /// 1s..71w2h27m52s950ms    (time interval)
    String? autoBandwidthAvgInterval,
    String? autoBandwidthRange,
    String? autoBandwidthReserve,

    /// 1m..71w2h27m52s950ms    (time interval)
    String? autoBandwidthUpdateInterval,
    String? bandwidth,

    /// Allowed: 'disabled'
    String? bandwidthLimit,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? fromAddress,
    String? holdingPriority,

    /// string value
    String? name,
    String? numbers,
    String? primaryPath,

    /// time interval
    String? primaryRetryInterval,

    /// Allowed: 'no', 'yes'
    String? recordRoute,

    /// time interval
    String? reoptimizeInterval,
    String? secondaryPaths,

    /// Allowed: 'no', 'yes'
    String? secondaryStandby,
    String? setupPriority,
    String? toAddress,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/tunnel/reset',
      params: <String, String>{
        'affinity-exclude': ?affinityExclude,
        'affinity-include-all': ?affinityIncludeAll,
        'affinity-include-any': ?affinityIncludeAny,
        'auto-bandwidth-avg-interval': ?autoBandwidthAvgInterval,
        'auto-bandwidth-range': ?autoBandwidthRange,
        'auto-bandwidth-reserve': ?autoBandwidthReserve,
        'auto-bandwidth-update-interval': ?autoBandwidthUpdateInterval,
        'bandwidth': ?bandwidth,
        'bandwidth-limit': ?bandwidthLimit,
        'comment': ?comment,
        'disabled': ?disabled,
        'from-address': ?fromAddress,
        'holding-priority': ?holdingPriority,
        'name': ?name,
        'numbers': ?numbers,
        'primary-path': ?primaryPath,
        'primary-retry-interval': ?primaryRetryInterval,
        'record-route': ?recordRoute,
        'reoptimize-interval': ?reoptimizeInterval,
        'secondary-paths': ?secondaryPaths,
        'secondary-standby': ?secondaryStandby,
        'setup-priority': ?setupPriority,
        'to-address': ?toAddress,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /mpls/traffic-eng/tunnel/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'affinity-exclude', 'affinity-include-all', 'affinity-include-any', 'auto-bandwidth-avg-interval', 'auto-bandwidth-range', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/mpls/traffic-eng/tunnel/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/mpls/traffic-eng/tunnel/reoptimize`.
class MplsTrafficEngTunnelReoptimizeEndpoint {
  final MikrotikClient _client;
  const MplsTrafficEngTunnelReoptimizeEndpoint(this._client);
}

/// Typed access to all `/mpls/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Mpls(client);
/// ros.mpls.list();
/// ros.mplsForwardingTable.list();
/// ```
class Mpls {
  final MikrotikClient _client;
  Mpls(this._client);

  /// `/mpls` menu endpoints.
  late final MplsEndpoint mpls = MplsEndpoint(_client);

  /// `/mpls/forwarding-table` menu endpoints.
  late final MplsForwardingTableEndpoint mplsForwardingTable =
      MplsForwardingTableEndpoint(_client);

  /// `/mpls/interface` menu endpoints.
  late final MplsInterfaceEndpoint mplsInterface = MplsInterfaceEndpoint(
    _client,
  );

  /// `/mpls/ldp` menu endpoints.
  late final MplsLdpEndpoint mplsLdp = MplsLdpEndpoint(_client);

  /// `/mpls/ldp/accept-filter` menu endpoints.
  late final MplsLdpAcceptFilterEndpoint mplsLdpAcceptFilter =
      MplsLdpAcceptFilterEndpoint(_client);

  /// `/mpls/ldp/advertise-filter` menu endpoints.
  late final MplsLdpAdvertiseFilterEndpoint mplsLdpAdvertiseFilter =
      MplsLdpAdvertiseFilterEndpoint(_client);

  /// `/mpls/ldp/interface` menu endpoints.
  late final MplsLdpInterfaceEndpoint mplsLdpInterface =
      MplsLdpInterfaceEndpoint(_client);

  /// `/mpls/ldp/local-mapping` menu endpoints.
  late final MplsLdpLocalMappingEndpoint mplsLdpLocalMapping =
      MplsLdpLocalMappingEndpoint(_client);

  /// `/mpls/ldp/neighbor` menu endpoints.
  late final MplsLdpNeighborEndpoint mplsLdpNeighbor = MplsLdpNeighborEndpoint(
    _client,
  );

  /// `/mpls/ldp/remote-mapping` menu endpoints.
  late final MplsLdpRemoteMappingEndpoint mplsLdpRemoteMapping =
      MplsLdpRemoteMappingEndpoint(_client);

  /// `/mpls/mangle` menu endpoints.
  late final MplsMangleEndpoint mplsMangle = MplsMangleEndpoint(_client);

  /// `/mpls/mangle/reset-counters` menu endpoints.
  late final MplsMangleResetCountersEndpoint mplsMangleResetCounters =
      MplsMangleResetCountersEndpoint(_client);

  /// `/mpls/mangle/reset-counters-all` menu endpoints.
  late final MplsMangleResetCountersAllEndpoint mplsMangleResetCountersAll =
      MplsMangleResetCountersAllEndpoint(_client);

  /// `/mpls/settings` menu endpoints.
  late final MplsSettingsEndpoint mplsSettings = MplsSettingsEndpoint(_client);

  /// `/mpls/traffic-eng` menu endpoints.
  late final MplsTrafficEngEndpoint mplsTrafficEng = MplsTrafficEngEndpoint(
    _client,
  );

  /// `/mpls/traffic-eng/flow` menu endpoints.
  late final MplsTrafficEngFlowEndpoint mplsTrafficEngFlow =
      MplsTrafficEngFlowEndpoint(_client);

  /// `/mpls/traffic-eng/interface` menu endpoints.
  late final MplsTrafficEngInterfaceEndpoint mplsTrafficEngInterface =
      MplsTrafficEngInterfaceEndpoint(_client);

  /// `/mpls/traffic-eng/path` menu endpoints.
  late final MplsTrafficEngPathEndpoint mplsTrafficEngPath =
      MplsTrafficEngPathEndpoint(_client);

  /// `/mpls/traffic-eng/tunnel` menu endpoints.
  late final MplsTrafficEngTunnelEndpoint mplsTrafficEngTunnel =
      MplsTrafficEngTunnelEndpoint(_client);

  /// `/mpls/traffic-eng/tunnel/reoptimize` menu endpoints.
  late final MplsTrafficEngTunnelReoptimizeEndpoint
  mplsTrafficEngTunnelReoptimize = MplsTrafficEngTunnelReoptimizeEndpoint(
    _client,
  );
}
