/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : routing
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/routing`.
///
/// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
class RoutingEndpoint {
  final MikrotikClient _client;
  const RoutingEndpoint(this._client);

  /// Calls `POST /routing/export` — export.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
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
      '/routing/export',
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

/// Typed endpoints for `/routing/bfd`.
///
/// See: [RouterOS Manual — /routing/bfd](https://help.mikrotik.com/docs/spaces/ROS/pages/331612210/%2Frouting%2Fbfd)
class RoutingBfdEndpoint {
  final MikrotikClient _client;
  const RoutingBfdEndpoint(this._client);

  /// Calls `POST /routing/bfd/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/bfd](https://help.mikrotik.com/docs/spaces/ROS/pages/331612210/%2Frouting%2Fbfd)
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
      '/routing/bfd/export',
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

/// Typed endpoints for `/routing/bfd/configuration`.
///
/// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
class RoutingBfdConfigurationEndpoint {
  final MikrotikClient _client;
  const RoutingBfdConfigurationEndpoint(this._client);

  /// Lists all records from `/routing/bfd/configuration`.
  ///
  /// Equivalent to `GET /routing/bfd/configuration`.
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
      '/routing/bfd/configuration',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/bfd/configuration/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/bfd/configuration',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/bfd/configuration`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? addressList,

    /// IPv6/0..128    (IPv6 prefix)
    String? addresses,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbidBfd,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// time interval
    String? minRx,

    /// time interval
    String? minTx,
    String? multiplier,
    String? placeBefore,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/bfd/configuration', <String, String>{
      'address-list': ?addressList,
      'addresses': ?addresses,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'forbid-bfd': ?forbidBfd,
      'interfaces': ?interfaces,
      'min-rx': ?minRx,
      'min-tx': ?minTx,
      'multiplier': ?multiplier,
      'place-before': ?placeBefore,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/bfd/configuration/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? addressList,

    /// IPv6/0..128    (IPv6 prefix)
    String? addresses,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbidBfd,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// time interval
    String? minRx,

    /// time interval
    String? minTx,
    String? multiplier,
    String? numbers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/bfd/configuration', itemId, <String, String>{
      'address-list': ?addressList,
      'addresses': ?addresses,
      'comment': ?comment,
      'disabled': ?disabled,
      'forbid-bfd': ?forbidBfd,
      'interfaces': ?interfaces,
      'min-rx': ?minRx,
      'min-tx': ?minTx,
      'multiplier': ?multiplier,
      'numbers': ?numbers,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/bfd/configuration`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/bfd/configuration', itemId);
  }

  /// Calls `POST /routing/bfd/configuration/comment` — comment.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bfd/configuration/disable` — disable.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bfd/configuration/edit` — edit.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address-list', 'addresses', 'comment', 'forbid-bfd', 'interfaces', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bfd/configuration/enable` — enable.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bfd/configuration/export` — export.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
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
      '/routing/bfd/configuration/export',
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

  /// Calls `POST /routing/bfd/configuration/find` — find.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bfd/configuration/move` — move.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bfd/configuration/print` — print.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address-list', 'addresses', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address-list', 'addresses', 'comment', 'disabled', …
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
      '/routing/bfd/configuration/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/bfd/configuration/reset` — reset.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> reset({
    String? addressList,

    /// IPv6/0..128    (IPv6 prefix)
    String? addresses,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbidBfd,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// time interval
    String? minRx,

    /// time interval
    String? minTx,
    String? multiplier,
    String? numbers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/reset',
      params: <String, String>{
        'address-list': ?addressList,
        'addresses': ?addresses,
        'comment': ?comment,
        'disabled': ?disabled,
        'forbid-bfd': ?forbidBfd,
        'interfaces': ?interfaces,
        'min-rx': ?minRx,
        'min-tx': ?minTx,
        'multiplier': ?multiplier,
        'numbers': ?numbers,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bfd/configuration/unset` — unset.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'address-list', 'addresses', 'forbid-bfd', 'interfaces', 'min-rx', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/configuration/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/bfd/session`.
///
/// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
class RoutingBfdSessionEndpoint {
  final MikrotikClient _client;
  const RoutingBfdSessionEndpoint(this._client);

  /// Lists all records from `/routing/bfd/session`.
  ///
  /// Equivalent to `GET /routing/bfd/session`.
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
    return _client.print('/routing/bfd/session', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/bfd/session/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bfd/session', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/bfd/session/find` — find.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bfd/session/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bfd/session/print` — print.
  ///
  /// See: [RouterOS Manual — BFD](https://help.mikrotik.com/docs/spaces/ROS/pages/191299691/BFD)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'actual-tx-interval', 'desired-tx-interval', 'hold-time', 'inactive', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'actual-tx-interval', 'desired-tx-interval', 'hold-time', 'inactive', …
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
      '/routing/bfd/session/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/bgp`.
///
/// See: [RouterOS Manual — /routing/bgp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612228/%2Frouting%2Fbgp)
class RoutingBgpEndpoint {
  final MikrotikClient _client;
  const RoutingBgpEndpoint(this._client);

  /// Calls `POST /routing/bgp/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/bgp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612228/%2Frouting%2Fbgp)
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
      '/routing/bgp/export',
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

/// Typed endpoints for `/routing/bgp/advertisements`.
class RoutingBgpAdvertisementsEndpoint {
  final MikrotikClient _client;
  const RoutingBgpAdvertisementsEndpoint(this._client);

  /// Lists all records from `/routing/bgp/advertisements`.
  ///
  /// Equivalent to `GET /routing/bgp/advertisements`.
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
      '/routing/bgp/advertisements',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/bgp/advertisements/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/bgp/advertisements',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /routing/bgp/advertisements/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/advertisements/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/advertisements/print` — print.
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

    /// Allowed: 'about', 'afi', 'aggregator', 'as-path', 'as4-aggregator', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'afi', 'aggregator', 'as-path', 'as4-aggregator', …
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
      '/routing/bgp/advertisements/print',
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

/// Typed endpoints for `/routing/bgp/connection`.
class RoutingBgpConnectionEndpoint {
  final MikrotikClient _client;
  const RoutingBgpConnectionEndpoint(this._client);

  /// Lists all records from `/routing/bgp/connection`.
  ///
  /// Equivalent to `GET /routing/bgp/connection`.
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
      '/routing/bgp/connection',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/bgp/connection/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bgp/connection', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/bgp/connection`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// ip|ipv6|l2vpn|l2vpn-cisco|vpnv4|vpnv6|evpn[,Afi*]
    /// Allowed: 'ip', 'ipv6', 'l2vpn', 'l2vpn-cisco', 'vpnv4', …
    String? afi,

    /// 0..4294967295
    String? as$,

    /// Allowed: 'auto-bits', 'auto-bytes', 'bits', 'bytes'
    String? ciscoVplsNlriLenFmt,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? connect,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 3s..18h12m15s    (time interval)
    /// Allowed: 'infinity'
    String? holdTime,
    String? inputAcceptCommunities,
    String? inputAcceptExtCommunities,
    String? inputAcceptLargeCommunities,
    String? inputAcceptNlri,

    /// ip|ipv6[,InputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? inputAddPath,

    /// Allowed: 'afi', 'alone', 'instance', 'main', 'remote-as', …
    String? inputAffinity,
    String? inputAllowAs,

    /// Allowed: 'default', 'revised'
    String? inputAttrErrorHandling,
    String? inputFilter,
    String? inputFilterCommunities,
    String? inputFilterExtCommunities,
    String? inputFilterLargeCommunities,
    String? inputFilterNlri,
    String? inputFilterUnknown,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv4,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv6,
    String? instance,

    /// 1s..30m    (time interval)
    String? keepaliveTime,

    /// Allowed: 'no', 'yes'
    String? listen,

    /// Allowed: 'ether1', 'lo'
    String? localAddress,
    String? localPort,

    /// Allowed: 'ebgp', 'ebgp-customer', 'ebgp-peer', 'ebgp-provider', 'ebgp-rs', …
    String? localRole,
    String? localTtl,

    /// Allowed: 'no', 'yes'
    String? multihop,

    /// string value
    String? name,

    /// Allowed: 'default', 'force-self', 'propagate'
    String? nexthopChoice,

    /// ip|ipv6[,OutputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? outputAddPath,

    /// Allowed: 'afi', 'alone', 'input', 'instance', 'main', …
    String? outputAffinity,

    /// Allowed: 'no', 'yes'
    String? outputAsOverride,

    /// Allowed: 'always', 'if-installed', 'never'
    String? outputDefaultOriginate,
    String? outputDefaultPrepend,
    String? outputFilterChain,
    String? outputFilterSelect,

    /// Allowed: 'no', 'yes'
    String? outputKeepSentAttributes,
    String? outputNetwork,

    /// Allowed: 'no', 'yes'
    String? outputNetworkBlackhole,

    /// Allowed: 'no', 'yes'
    String? outputNoClientToClientReflection,

    /// Allowed: 'no', 'yes'
    String? outputNoEarlyCut,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,OutputRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? outputRedistribute,

    /// Allowed: 'no', 'yes'
    String? outputRemovePrivateAs,

    /// Allowed: 'ether1', 'lo'
    String? remoteAddress,
    String? remoteAllowedAs,

    /// 0..4294967295
    String? remoteAs,
    String? remotePort,
    String? remoteTtl,

    /// Allowed: 'main'
    String? routingTable,

    /// string value
    String? saveTo,

    /// string value, max length 80
    String? tcpMd5Key,

    /// Allowed: 'default', ','
    String? templates,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/bgp/connection', <String, String>{
      'afi': ?afi,
      'as': ?as$,
      'cisco-vpls-nlri-len-fmt': ?ciscoVplsNlriLenFmt,
      'comment': ?comment,
      'connect': ?connect,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'hold-time': ?holdTime,
      'input.accept-communities': ?inputAcceptCommunities,
      'input.accept-ext-communities': ?inputAcceptExtCommunities,
      'input.accept-large-communities': ?inputAcceptLargeCommunities,
      'input.accept-nlri': ?inputAcceptNlri,
      'input.add-path': ?inputAddPath,
      'input.affinity': ?inputAffinity,
      'input.allow-as': ?inputAllowAs,
      'input.attr-error-handling': ?inputAttrErrorHandling,
      'input.filter': ?inputFilter,
      'input.filter-communities': ?inputFilterCommunities,
      'input.filter-ext-communities': ?inputFilterExtCommunities,
      'input.filter-large-communities': ?inputFilterLargeCommunities,
      'input.filter-nlri': ?inputFilterNlri,
      'input.filter-unknown': ?inputFilterUnknown,
      'input.limit-process-routes-ipv4': ?inputLimitProcessRoutesIpv4,
      'input.limit-process-routes-ipv6': ?inputLimitProcessRoutesIpv6,
      'instance': ?instance,
      'keepalive-time': ?keepaliveTime,
      'listen': ?listen,
      'local.address': ?localAddress,
      'local.port': ?localPort,
      'local.role': ?localRole,
      'local.ttl': ?localTtl,
      'multihop': ?multihop,
      'name': ?name,
      'nexthop-choice': ?nexthopChoice,
      'output.add-path': ?outputAddPath,
      'output.affinity': ?outputAffinity,
      'output.as-override': ?outputAsOverride,
      'output.default-originate': ?outputDefaultOriginate,
      'output.default-prepend': ?outputDefaultPrepend,
      'output.filter-chain': ?outputFilterChain,
      'output.filter-select': ?outputFilterSelect,
      'output.keep-sent-attributes': ?outputKeepSentAttributes,
      'output.network': ?outputNetwork,
      'output.network-blackhole': ?outputNetworkBlackhole,
      'output.no-client-to-client-reflection':
          ?outputNoClientToClientReflection,
      'output.no-early-cut': ?outputNoEarlyCut,
      'output.redistribute': ?outputRedistribute,
      'output.remove-private-as': ?outputRemovePrivateAs,
      'remote.address': ?remoteAddress,
      'remote.allowed-as': ?remoteAllowedAs,
      'remote.as': ?remoteAs,
      'remote.port': ?remotePort,
      'remote.ttl': ?remoteTtl,
      'routing-table': ?routingTable,
      'save-to': ?saveTo,
      'tcp-md5-key': ?tcpMd5Key,
      'templates': ?templates,
      'use-bfd': ?useBfd,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/bgp/connection/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// ip|ipv6|l2vpn|l2vpn-cisco|vpnv4|vpnv6|evpn[,Afi*]
    /// Allowed: 'ip', 'ipv6', 'l2vpn', 'l2vpn-cisco', 'vpnv4', …
    String? afi,

    /// 0..4294967295
    String? as$,

    /// Allowed: 'auto-bits', 'auto-bytes', 'bits', 'bytes'
    String? ciscoVplsNlriLenFmt,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? connect,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 3s..18h12m15s    (time interval)
    /// Allowed: 'infinity'
    String? holdTime,
    String? inputAcceptCommunities,
    String? inputAcceptExtCommunities,
    String? inputAcceptLargeCommunities,
    String? inputAcceptNlri,

    /// ip|ipv6[,InputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? inputAddPath,

    /// Allowed: 'afi', 'alone', 'instance', 'main', 'remote-as', …
    String? inputAffinity,
    String? inputAllowAs,

    /// Allowed: 'default', 'revised'
    String? inputAttrErrorHandling,
    String? inputFilter,
    String? inputFilterCommunities,
    String? inputFilterExtCommunities,
    String? inputFilterLargeCommunities,
    String? inputFilterNlri,
    String? inputFilterUnknown,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv4,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv6,
    String? instance,

    /// 1s..30m    (time interval)
    String? keepaliveTime,

    /// Allowed: 'no', 'yes'
    String? listen,

    /// Allowed: 'ether1', 'lo'
    String? localAddress,
    String? localPort,

    /// Allowed: 'ebgp', 'ebgp-customer', 'ebgp-peer', 'ebgp-provider', 'ebgp-rs', …
    String? localRole,
    String? localTtl,

    /// Allowed: 'no', 'yes'
    String? multihop,

    /// string value
    String? name,

    /// Allowed: 'default', 'force-self', 'propagate'
    String? nexthopChoice,
    String? numbers,

    /// ip|ipv6[,OutputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? outputAddPath,

    /// Allowed: 'afi', 'alone', 'input', 'instance', 'main', …
    String? outputAffinity,

    /// Allowed: 'no', 'yes'
    String? outputAsOverride,

    /// Allowed: 'always', 'if-installed', 'never'
    String? outputDefaultOriginate,
    String? outputDefaultPrepend,
    String? outputFilterChain,
    String? outputFilterSelect,

    /// Allowed: 'no', 'yes'
    String? outputKeepSentAttributes,
    String? outputNetwork,

    /// Allowed: 'no', 'yes'
    String? outputNetworkBlackhole,

    /// Allowed: 'no', 'yes'
    String? outputNoClientToClientReflection,

    /// Allowed: 'no', 'yes'
    String? outputNoEarlyCut,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,OutputRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? outputRedistribute,

    /// Allowed: 'no', 'yes'
    String? outputRemovePrivateAs,

    /// Allowed: 'ether1', 'lo'
    String? remoteAddress,
    String? remoteAllowedAs,

    /// 0..4294967295
    String? remoteAs,
    String? remotePort,
    String? remoteTtl,

    /// Allowed: 'main'
    String? routingTable,

    /// string value
    String? saveTo,

    /// string value, max length 80
    String? tcpMd5Key,

    /// Allowed: 'default', ','
    String? templates,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/bgp/connection', itemId, <String, String>{
      'afi': ?afi,
      'as': ?as$,
      'cisco-vpls-nlri-len-fmt': ?ciscoVplsNlriLenFmt,
      'comment': ?comment,
      'connect': ?connect,
      'disabled': ?disabled,
      'hold-time': ?holdTime,
      'input.accept-communities': ?inputAcceptCommunities,
      'input.accept-ext-communities': ?inputAcceptExtCommunities,
      'input.accept-large-communities': ?inputAcceptLargeCommunities,
      'input.accept-nlri': ?inputAcceptNlri,
      'input.add-path': ?inputAddPath,
      'input.affinity': ?inputAffinity,
      'input.allow-as': ?inputAllowAs,
      'input.attr-error-handling': ?inputAttrErrorHandling,
      'input.filter': ?inputFilter,
      'input.filter-communities': ?inputFilterCommunities,
      'input.filter-ext-communities': ?inputFilterExtCommunities,
      'input.filter-large-communities': ?inputFilterLargeCommunities,
      'input.filter-nlri': ?inputFilterNlri,
      'input.filter-unknown': ?inputFilterUnknown,
      'input.limit-process-routes-ipv4': ?inputLimitProcessRoutesIpv4,
      'input.limit-process-routes-ipv6': ?inputLimitProcessRoutesIpv6,
      'instance': ?instance,
      'keepalive-time': ?keepaliveTime,
      'listen': ?listen,
      'local.address': ?localAddress,
      'local.port': ?localPort,
      'local.role': ?localRole,
      'local.ttl': ?localTtl,
      'multihop': ?multihop,
      'name': ?name,
      'nexthop-choice': ?nexthopChoice,
      'numbers': ?numbers,
      'output.add-path': ?outputAddPath,
      'output.affinity': ?outputAffinity,
      'output.as-override': ?outputAsOverride,
      'output.default-originate': ?outputDefaultOriginate,
      'output.default-prepend': ?outputDefaultPrepend,
      'output.filter-chain': ?outputFilterChain,
      'output.filter-select': ?outputFilterSelect,
      'output.keep-sent-attributes': ?outputKeepSentAttributes,
      'output.network': ?outputNetwork,
      'output.network-blackhole': ?outputNetworkBlackhole,
      'output.no-client-to-client-reflection':
          ?outputNoClientToClientReflection,
      'output.no-early-cut': ?outputNoEarlyCut,
      'output.redistribute': ?outputRedistribute,
      'output.remove-private-as': ?outputRemovePrivateAs,
      'remote.address': ?remoteAddress,
      'remote.allowed-as': ?remoteAllowedAs,
      'remote.as': ?remoteAs,
      'remote.port': ?remotePort,
      'remote.ttl': ?remoteTtl,
      'routing-table': ?routingTable,
      'save-to': ?saveTo,
      'tcp-md5-key': ?tcpMd5Key,
      'templates': ?templates,
      'use-bfd': ?useBfd,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/bgp/connection`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/bgp/connection', itemId);
  }

  /// Calls `POST /routing/bgp/connection/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/connection/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/connection/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/connection/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/connection/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'comment', 'connect', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/connection/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/connection/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/connection/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/connection/export` — export.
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
      '/routing/bgp/connection/export',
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

  /// Calls `POST /routing/bgp/connection/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/connection/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/connection/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'comment', …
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
      '/routing/bgp/connection/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/bgp/connection/reset` — reset.
  Future<RosResponse> reset({
    /// ip|ipv6|l2vpn|l2vpn-cisco|vpnv4|vpnv6|evpn[,Afi*]
    /// Allowed: 'ip', 'ipv6', 'l2vpn', 'l2vpn-cisco', 'vpnv4', …
    String? afi,

    /// 0..4294967295
    String? as$,

    /// Allowed: 'auto-bits', 'auto-bytes', 'bits', 'bytes'
    String? ciscoVplsNlriLenFmt,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? connect,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 3s..18h12m15s    (time interval)
    /// Allowed: 'infinity'
    String? holdTime,
    String? inputAcceptCommunities,
    String? inputAcceptExtCommunities,
    String? inputAcceptLargeCommunities,
    String? inputAcceptNlri,

    /// ip|ipv6[,InputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? inputAddPath,

    /// Allowed: 'afi', 'alone', 'instance', 'main', 'remote-as', …
    String? inputAffinity,
    String? inputAllowAs,

    /// Allowed: 'default', 'revised'
    String? inputAttrErrorHandling,
    String? inputFilter,
    String? inputFilterCommunities,
    String? inputFilterExtCommunities,
    String? inputFilterLargeCommunities,
    String? inputFilterNlri,
    String? inputFilterUnknown,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv4,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv6,
    String? instance,

    /// 1s..30m    (time interval)
    String? keepaliveTime,

    /// Allowed: 'no', 'yes'
    String? listen,

    /// Allowed: 'ether1', 'lo'
    String? localAddress,
    String? localPort,

    /// Allowed: 'ebgp', 'ebgp-customer', 'ebgp-peer', 'ebgp-provider', 'ebgp-rs', …
    String? localRole,
    String? localTtl,

    /// Allowed: 'no', 'yes'
    String? multihop,

    /// string value
    String? name,

    /// Allowed: 'default', 'force-self', 'propagate'
    String? nexthopChoice,
    String? numbers,

    /// ip|ipv6[,OutputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? outputAddPath,

    /// Allowed: 'afi', 'alone', 'input', 'instance', 'main', …
    String? outputAffinity,

    /// Allowed: 'no', 'yes'
    String? outputAsOverride,

    /// Allowed: 'always', 'if-installed', 'never'
    String? outputDefaultOriginate,
    String? outputDefaultPrepend,
    String? outputFilterChain,
    String? outputFilterSelect,

    /// Allowed: 'no', 'yes'
    String? outputKeepSentAttributes,
    String? outputNetwork,

    /// Allowed: 'no', 'yes'
    String? outputNetworkBlackhole,

    /// Allowed: 'no', 'yes'
    String? outputNoClientToClientReflection,

    /// Allowed: 'no', 'yes'
    String? outputNoEarlyCut,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,OutputRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? outputRedistribute,

    /// Allowed: 'no', 'yes'
    String? outputRemovePrivateAs,

    /// Allowed: 'ether1', 'lo'
    String? remoteAddress,
    String? remoteAllowedAs,

    /// 0..4294967295
    String? remoteAs,
    String? remotePort,
    String? remoteTtl,

    /// Allowed: 'main'
    String? routingTable,

    /// string value
    String? saveTo,

    /// string value, max length 80
    String? tcpMd5Key,

    /// Allowed: 'default', ','
    String? templates,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/connection/reset',
      params: <String, String>{
        'afi': ?afi,
        'as': ?as$,
        'cisco-vpls-nlri-len-fmt': ?ciscoVplsNlriLenFmt,
        'comment': ?comment,
        'connect': ?connect,
        'disabled': ?disabled,
        'hold-time': ?holdTime,
        'input.accept-communities': ?inputAcceptCommunities,
        'input.accept-ext-communities': ?inputAcceptExtCommunities,
        'input.accept-large-communities': ?inputAcceptLargeCommunities,
        'input.accept-nlri': ?inputAcceptNlri,
        'input.add-path': ?inputAddPath,
        'input.affinity': ?inputAffinity,
        'input.allow-as': ?inputAllowAs,
        'input.attr-error-handling': ?inputAttrErrorHandling,
        'input.filter': ?inputFilter,
        'input.filter-communities': ?inputFilterCommunities,
        'input.filter-ext-communities': ?inputFilterExtCommunities,
        'input.filter-large-communities': ?inputFilterLargeCommunities,
        'input.filter-nlri': ?inputFilterNlri,
        'input.filter-unknown': ?inputFilterUnknown,
        'input.limit-process-routes-ipv4': ?inputLimitProcessRoutesIpv4,
        'input.limit-process-routes-ipv6': ?inputLimitProcessRoutesIpv6,
        'instance': ?instance,
        'keepalive-time': ?keepaliveTime,
        'listen': ?listen,
        'local.address': ?localAddress,
        'local.port': ?localPort,
        'local.role': ?localRole,
        'local.ttl': ?localTtl,
        'multihop': ?multihop,
        'name': ?name,
        'nexthop-choice': ?nexthopChoice,
        'numbers': ?numbers,
        'output.add-path': ?outputAddPath,
        'output.affinity': ?outputAffinity,
        'output.as-override': ?outputAsOverride,
        'output.default-originate': ?outputDefaultOriginate,
        'output.default-prepend': ?outputDefaultPrepend,
        'output.filter-chain': ?outputFilterChain,
        'output.filter-select': ?outputFilterSelect,
        'output.keep-sent-attributes': ?outputKeepSentAttributes,
        'output.network': ?outputNetwork,
        'output.network-blackhole': ?outputNetworkBlackhole,
        'output.no-client-to-client-reflection':
            ?outputNoClientToClientReflection,
        'output.no-early-cut': ?outputNoEarlyCut,
        'output.redistribute': ?outputRedistribute,
        'output.remove-private-as': ?outputRemovePrivateAs,
        'remote.address': ?remoteAddress,
        'remote.allowed-as': ?remoteAllowedAs,
        'remote.as': ?remoteAs,
        'remote.port': ?remotePort,
        'remote.ttl': ?remoteTtl,
        'routing-table': ?routingTable,
        'save-to': ?saveTo,
        'tcp-md5-key': ?tcpMd5Key,
        'templates': ?templates,
        'use-bfd': ?useBfd,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/connection/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'hold-time', 'input.accept-communities', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/connection/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/bgp/evpn`.
///
/// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
class RoutingBgpEvpnEndpoint {
  final MikrotikClient _client;
  const RoutingBgpEvpnEndpoint(this._client);

  /// Lists all records from `/routing/bgp/evpn`.
  ///
  /// Equivalent to `GET /routing/bgp/evpn`.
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
    return _client.print('/routing/bgp/evpn', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/bgp/evpn/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bgp/evpn', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/bgp/evpn`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportRouteTargets,
    String? importRouteTargets,
    String? instance,

    /// string value
    String? name,
    String? placeBefore,
    String? rd,
    String? vni,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/bgp/evpn', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'export.route-targets': ?exportRouteTargets,
      'import.route-targets': ?importRouteTargets,
      'instance': ?instance,
      'name': ?name,
      'place-before': ?placeBefore,
      'rd': ?rd,
      'vni': ?vni,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/bgp/evpn/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportRouteTargets,
    String? importRouteTargets,
    String? instance,

    /// string value
    String? name,
    String? numbers,
    String? rd,
    String? vni,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/bgp/evpn', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'export.route-targets': ?exportRouteTargets,
      'import.route-targets': ?importRouteTargets,
      'instance': ?instance,
      'name': ?name,
      'numbers': ?numbers,
      'rd': ?rd,
      'vni': ?vni,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/bgp/evpn`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/bgp/evpn', itemId);
  }

  /// Calls `POST /routing/bgp/evpn/comment` — comment.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/evpn/disable` — disable.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/evpn/edit` — edit.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'export.route-targets', 'import.route-targets', 'instance', 'name', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/evpn/enable` — enable.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/evpn/export` — export.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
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
      '/routing/bgp/evpn/export',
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

  /// Calls `POST /routing/bgp/evpn/find` — find.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/evpn/move` — move.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/evpn/print` — print.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'export.route-targets', 'import.route-targets', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'export.route-targets', 'import.route-targets', …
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
      '/routing/bgp/evpn/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/bgp/evpn/reset` — reset.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportRouteTargets,
    String? importRouteTargets,
    String? instance,

    /// string value
    String? name,
    String? numbers,
    String? rd,
    String? vni,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'export.route-targets': ?exportRouteTargets,
        'import.route-targets': ?importRouteTargets,
        'instance': ?instance,
        'name': ?name,
        'numbers': ?numbers,
        'rd': ?rd,
        'vni': ?vni,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/evpn/unset` — unset.
  ///
  /// See: [RouterOS Manual — EVPN](https://help.mikrotik.com/docs/spaces/ROS/pages/315883568/EVPN)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'export.route-targets', 'import.route-targets', 'name', 'rd', 'vni', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/evpn/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/bgp/instance`.
///
/// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
class RoutingBgpInstanceEndpoint {
  final MikrotikClient _client;
  const RoutingBgpInstanceEndpoint(this._client);

  /// Lists all records from `/routing/bgp/instance`.
  ///
  /// Equivalent to `GET /routing/bgp/instance`.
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
      '/routing/bgp/instance',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/bgp/instance/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bgp/instance', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/bgp/instance`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// 0..4294967295
    String? as$,

    /// A.B.C.D    (IP address)
    String? clusterId,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? ignoreAsPathLen,
    String? multipath,

    /// string value
    String? name,

    /// A.B.C.D    (IP address)
    /// Allowed: 'main'
    String? routerId,

    /// Allowed: 'main'
    String? routingTable,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/bgp/instance', <String, String>{
      'as': ?as$,
      'cluster-id': ?clusterId,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'ignore-as-path-len': ?ignoreAsPathLen,
      'multipath': ?multipath,
      'name': ?name,
      'router-id': ?routerId,
      'routing-table': ?routingTable,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/bgp/instance/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// 0..4294967295
    String? as$,

    /// A.B.C.D    (IP address)
    String? clusterId,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? ignoreAsPathLen,
    String? multipath,

    /// string value
    String? name,
    String? numbers,

    /// A.B.C.D    (IP address)
    /// Allowed: 'main'
    String? routerId,

    /// Allowed: 'main'
    String? routingTable,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/bgp/instance', itemId, <String, String>{
      'as': ?as$,
      'cluster-id': ?clusterId,
      'comment': ?comment,
      'disabled': ?disabled,
      'ignore-as-path-len': ?ignoreAsPathLen,
      'multipath': ?multipath,
      'name': ?name,
      'numbers': ?numbers,
      'router-id': ?routerId,
      'routing-table': ?routingTable,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/bgp/instance`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/bgp/instance', itemId);
  }

  /// Calls `POST /routing/bgp/instance/comment` — comment.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/instance/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/instance/disable` — disable.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/instance/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/instance/edit` — edit.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'as', 'cluster-id', 'comment', 'ignore-as-path-len', 'multipath', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/instance/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/instance/enable` — enable.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/instance/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/instance/export` — export.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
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
      '/routing/bgp/instance/export',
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

  /// Calls `POST /routing/bgp/instance/find` — find.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/instance/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/instance/print` — print.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'as', 'cluster-id', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'as', 'cluster-id', 'comment', 'disabled', …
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
      '/routing/bgp/instance/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/bgp/instance/reset` — reset.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> reset({
    /// 0..4294967295
    String? as$,

    /// A.B.C.D    (IP address)
    String? clusterId,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? ignoreAsPathLen,
    String? multipath,

    /// string value
    String? name,
    String? numbers,

    /// A.B.C.D    (IP address)
    /// Allowed: 'main'
    String? routerId,

    /// Allowed: 'main'
    String? routingTable,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/instance/reset',
      params: <String, String>{
        'as': ?as$,
        'cluster-id': ?clusterId,
        'comment': ?comment,
        'disabled': ?disabled,
        'ignore-as-path-len': ?ignoreAsPathLen,
        'multipath': ?multipath,
        'name': ?name,
        'numbers': ?numbers,
        'router-id': ?routerId,
        'routing-table': ?routingTable,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/instance/unset` — unset.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'as', 'cluster-id', 'ignore-as-path-len', 'multipath', 'router-id', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/instance/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/bgp/session`.
///
/// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
class RoutingBgpSessionEndpoint {
  final MikrotikClient _client;
  const RoutingBgpSessionEndpoint(this._client);

  /// Lists all records from `/routing/bgp/session`.
  ///
  /// Equivalent to `GET /routing/bgp/session`.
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
    return _client.print('/routing/bgp/session', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/bgp/session/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bgp/session', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/bgp/session/find` — find.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/session/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/session/print` — print.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'cisco-vpls-nlri-len-fmt', 'ebgp', 'established', 'hold-time', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'cisco-vpls-nlri-len-fmt', 'ebgp', 'established', 'hold-time', …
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
      '/routing/bgp/session/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/bgp/session/refresh` — refresh.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> refresh({
    /// Allowed: 'ip', 'ipv6', 'l2vpn', 'vpnv4'
    String? afi,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/session/refresh',
      params: <String, String>{'afi': ?afi, 'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/session/stop` — stop.
  Future<RosResponse> stop({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/session/stop',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/session/unset` — unset.
  ///
  /// See: [RouterOS Manual — BGP](https://help.mikrotik.com/docs/spaces/ROS/pages/328220/BGP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'ebgp', 'ibgp', 'limit-exceeded', 'stopped'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/session/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/bgp/session/clear`.
class RoutingBgpSessionClearEndpoint {
  final MikrotikClient _client;
  const RoutingBgpSessionClearEndpoint(this._client);
}

/// Typed endpoints for `/routing/bgp/session/dump-saved-advertisements`.
class RoutingBgpSessionDumpSavedAdvertisementsEndpoint {
  final MikrotikClient _client;
  const RoutingBgpSessionDumpSavedAdvertisementsEndpoint(this._client);
}

/// Typed endpoints for `/routing/bgp/session/resend`.
class RoutingBgpSessionResendEndpoint {
  final MikrotikClient _client;
  const RoutingBgpSessionResendEndpoint(this._client);
}

/// Typed endpoints for `/routing/bgp/template`.
class RoutingBgpTemplateEndpoint {
  final MikrotikClient _client;
  const RoutingBgpTemplateEndpoint(this._client);

  /// Lists all records from `/routing/bgp/template`.
  ///
  /// Equivalent to `GET /routing/bgp/template`.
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
      '/routing/bgp/template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/bgp/template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bgp/template', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/bgp/template`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// ip|ipv6|l2vpn|l2vpn-cisco|vpnv4|vpnv6|evpn[,Afi*]
    /// Allowed: 'ip', 'ipv6', 'l2vpn', 'l2vpn-cisco', 'vpnv4', …
    String? afi,

    /// 0..4294967295
    String? as$,

    /// Allowed: 'auto-bits', 'auto-bytes', 'bits', 'bytes'
    String? ciscoVplsNlriLenFmt,

    /// string value
    String? comment,

    /// Allowed: 'default'
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 3s..18h12m15s    (time interval)
    /// Allowed: 'infinity'
    String? holdTime,
    String? inputAcceptCommunities,
    String? inputAcceptExtCommunities,
    String? inputAcceptLargeCommunities,
    String? inputAcceptNlri,

    /// ip|ipv6[,InputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? inputAddPath,

    /// Allowed: 'afi', 'alone', 'instance', 'main', 'remote-as', …
    String? inputAffinity,
    String? inputAllowAs,

    /// Allowed: 'default', 'revised'
    String? inputAttrErrorHandling,
    String? inputFilter,
    String? inputFilterCommunities,
    String? inputFilterExtCommunities,
    String? inputFilterLargeCommunities,
    String? inputFilterNlri,
    String? inputFilterUnknown,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv4,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv6,

    /// 1s..30m    (time interval)
    String? keepaliveTime,

    /// Allowed: 'no', 'yes'
    String? multihop,

    /// string value
    String? name,

    /// Allowed: 'default', 'force-self', 'propagate'
    String? nexthopChoice,

    /// ip|ipv6[,OutputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? outputAddPath,

    /// Allowed: 'afi', 'alone', 'input', 'instance', 'main', …
    String? outputAffinity,

    /// Allowed: 'no', 'yes'
    String? outputAsOverride,

    /// Allowed: 'always', 'if-installed', 'never'
    String? outputDefaultOriginate,
    String? outputDefaultPrepend,
    String? outputFilterChain,
    String? outputFilterSelect,

    /// Allowed: 'no', 'yes'
    String? outputKeepSentAttributes,
    String? outputNetwork,

    /// Allowed: 'no', 'yes'
    String? outputNetworkBlackhole,

    /// Allowed: 'no', 'yes'
    String? outputNoClientToClientReflection,

    /// Allowed: 'no', 'yes'
    String? outputNoEarlyCut,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,OutputRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? outputRedistribute,

    /// Allowed: 'no', 'yes'
    String? outputRemovePrivateAs,

    /// Allowed: 'main'
    String? routingTable,

    /// string value
    String? saveTo,

    /// Allowed: 'default', ','
    String? templates,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/bgp/template', <String, String>{
      'afi': ?afi,
      'as': ?as$,
      'cisco-vpls-nlri-len-fmt': ?ciscoVplsNlriLenFmt,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'hold-time': ?holdTime,
      'input.accept-communities': ?inputAcceptCommunities,
      'input.accept-ext-communities': ?inputAcceptExtCommunities,
      'input.accept-large-communities': ?inputAcceptLargeCommunities,
      'input.accept-nlri': ?inputAcceptNlri,
      'input.add-path': ?inputAddPath,
      'input.affinity': ?inputAffinity,
      'input.allow-as': ?inputAllowAs,
      'input.attr-error-handling': ?inputAttrErrorHandling,
      'input.filter': ?inputFilter,
      'input.filter-communities': ?inputFilterCommunities,
      'input.filter-ext-communities': ?inputFilterExtCommunities,
      'input.filter-large-communities': ?inputFilterLargeCommunities,
      'input.filter-nlri': ?inputFilterNlri,
      'input.filter-unknown': ?inputFilterUnknown,
      'input.limit-process-routes-ipv4': ?inputLimitProcessRoutesIpv4,
      'input.limit-process-routes-ipv6': ?inputLimitProcessRoutesIpv6,
      'keepalive-time': ?keepaliveTime,
      'multihop': ?multihop,
      'name': ?name,
      'nexthop-choice': ?nexthopChoice,
      'output.add-path': ?outputAddPath,
      'output.affinity': ?outputAffinity,
      'output.as-override': ?outputAsOverride,
      'output.default-originate': ?outputDefaultOriginate,
      'output.default-prepend': ?outputDefaultPrepend,
      'output.filter-chain': ?outputFilterChain,
      'output.filter-select': ?outputFilterSelect,
      'output.keep-sent-attributes': ?outputKeepSentAttributes,
      'output.network': ?outputNetwork,
      'output.network-blackhole': ?outputNetworkBlackhole,
      'output.no-client-to-client-reflection':
          ?outputNoClientToClientReflection,
      'output.no-early-cut': ?outputNoEarlyCut,
      'output.redistribute': ?outputRedistribute,
      'output.remove-private-as': ?outputRemovePrivateAs,
      'routing-table': ?routingTable,
      'save-to': ?saveTo,
      'templates': ?templates,
      'use-bfd': ?useBfd,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/bgp/template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// ip|ipv6|l2vpn|l2vpn-cisco|vpnv4|vpnv6|evpn[,Afi*]
    /// Allowed: 'ip', 'ipv6', 'l2vpn', 'l2vpn-cisco', 'vpnv4', …
    String? afi,

    /// 0..4294967295
    String? as$,

    /// Allowed: 'auto-bits', 'auto-bytes', 'bits', 'bytes'
    String? ciscoVplsNlriLenFmt,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 3s..18h12m15s    (time interval)
    /// Allowed: 'infinity'
    String? holdTime,
    String? inputAcceptCommunities,
    String? inputAcceptExtCommunities,
    String? inputAcceptLargeCommunities,
    String? inputAcceptNlri,

    /// ip|ipv6[,InputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? inputAddPath,

    /// Allowed: 'afi', 'alone', 'instance', 'main', 'remote-as', …
    String? inputAffinity,
    String? inputAllowAs,

    /// Allowed: 'default', 'revised'
    String? inputAttrErrorHandling,
    String? inputFilter,
    String? inputFilterCommunities,
    String? inputFilterExtCommunities,
    String? inputFilterLargeCommunities,
    String? inputFilterNlri,
    String? inputFilterUnknown,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv4,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv6,

    /// 1s..30m    (time interval)
    String? keepaliveTime,

    /// Allowed: 'no', 'yes'
    String? multihop,

    /// string value
    String? name,

    /// Allowed: 'default', 'force-self', 'propagate'
    String? nexthopChoice,

    /// see documentation
    /// Allowed: 'default'
    String? numbers,

    /// ip|ipv6[,OutputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? outputAddPath,

    /// Allowed: 'afi', 'alone', 'input', 'instance', 'main', …
    String? outputAffinity,

    /// Allowed: 'no', 'yes'
    String? outputAsOverride,

    /// Allowed: 'always', 'if-installed', 'never'
    String? outputDefaultOriginate,
    String? outputDefaultPrepend,
    String? outputFilterChain,
    String? outputFilterSelect,

    /// Allowed: 'no', 'yes'
    String? outputKeepSentAttributes,
    String? outputNetwork,

    /// Allowed: 'no', 'yes'
    String? outputNetworkBlackhole,

    /// Allowed: 'no', 'yes'
    String? outputNoClientToClientReflection,

    /// Allowed: 'no', 'yes'
    String? outputNoEarlyCut,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,OutputRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? outputRedistribute,

    /// Allowed: 'no', 'yes'
    String? outputRemovePrivateAs,

    /// Allowed: 'main'
    String? routingTable,

    /// string value
    String? saveTo,

    /// Allowed: 'default', ','
    String? templates,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/bgp/template', itemId, <String, String>{
      'afi': ?afi,
      'as': ?as$,
      'cisco-vpls-nlri-len-fmt': ?ciscoVplsNlriLenFmt,
      'comment': ?comment,
      'disabled': ?disabled,
      'hold-time': ?holdTime,
      'input.accept-communities': ?inputAcceptCommunities,
      'input.accept-ext-communities': ?inputAcceptExtCommunities,
      'input.accept-large-communities': ?inputAcceptLargeCommunities,
      'input.accept-nlri': ?inputAcceptNlri,
      'input.add-path': ?inputAddPath,
      'input.affinity': ?inputAffinity,
      'input.allow-as': ?inputAllowAs,
      'input.attr-error-handling': ?inputAttrErrorHandling,
      'input.filter': ?inputFilter,
      'input.filter-communities': ?inputFilterCommunities,
      'input.filter-ext-communities': ?inputFilterExtCommunities,
      'input.filter-large-communities': ?inputFilterLargeCommunities,
      'input.filter-nlri': ?inputFilterNlri,
      'input.filter-unknown': ?inputFilterUnknown,
      'input.limit-process-routes-ipv4': ?inputLimitProcessRoutesIpv4,
      'input.limit-process-routes-ipv6': ?inputLimitProcessRoutesIpv6,
      'keepalive-time': ?keepaliveTime,
      'multihop': ?multihop,
      'name': ?name,
      'nexthop-choice': ?nexthopChoice,
      'numbers': ?numbers,
      'output.add-path': ?outputAddPath,
      'output.affinity': ?outputAffinity,
      'output.as-override': ?outputAsOverride,
      'output.default-originate': ?outputDefaultOriginate,
      'output.default-prepend': ?outputDefaultPrepend,
      'output.filter-chain': ?outputFilterChain,
      'output.filter-select': ?outputFilterSelect,
      'output.keep-sent-attributes': ?outputKeepSentAttributes,
      'output.network': ?outputNetwork,
      'output.network-blackhole': ?outputNetworkBlackhole,
      'output.no-client-to-client-reflection':
          ?outputNoClientToClientReflection,
      'output.no-early-cut': ?outputNoEarlyCut,
      'output.redistribute': ?outputRedistribute,
      'output.remove-private-as': ?outputRemovePrivateAs,
      'routing-table': ?routingTable,
      'save-to': ?saveTo,
      'templates': ?templates,
      'use-bfd': ?useBfd,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/bgp/template`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/bgp/template', itemId);
  }

  /// Calls `POST /routing/bgp/template/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// see documentation
    /// Allowed: 'default'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/template/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/template/disable` — disable.
  Future<RosResponse> disable({
    /// see documentation
    /// Allowed: 'default'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/template/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/template/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'default'
    String? number,

    /// Allowed: 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'comment', 'hold-time', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/template/enable` — enable.
  Future<RosResponse> enable({
    /// see documentation
    /// Allowed: 'default'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/template/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/template/export` — export.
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
      '/routing/bgp/template/export',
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

  /// Calls `POST /routing/bgp/template/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/template/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,

    /// see documentation
    /// Allowed: 'default'
    String? from,

    /// Allowed: 'about', 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'comment', …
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
      '/routing/bgp/template/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/bgp/template/reset` — reset.
  Future<RosResponse> reset({
    /// ip|ipv6|l2vpn|l2vpn-cisco|vpnv4|vpnv6|evpn[,Afi*]
    /// Allowed: 'ip', 'ipv6', 'l2vpn', 'l2vpn-cisco', 'vpnv4', …
    String? afi,

    /// 0..4294967295
    String? as$,

    /// Allowed: 'auto-bits', 'auto-bytes', 'bits', 'bytes'
    String? ciscoVplsNlriLenFmt,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 3s..18h12m15s    (time interval)
    /// Allowed: 'infinity'
    String? holdTime,
    String? inputAcceptCommunities,
    String? inputAcceptExtCommunities,
    String? inputAcceptLargeCommunities,
    String? inputAcceptNlri,

    /// ip|ipv6[,InputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? inputAddPath,

    /// Allowed: 'afi', 'alone', 'instance', 'main', 'remote-as', …
    String? inputAffinity,
    String? inputAllowAs,

    /// Allowed: 'default', 'revised'
    String? inputAttrErrorHandling,
    String? inputFilter,
    String? inputFilterCommunities,
    String? inputFilterExtCommunities,
    String? inputFilterLargeCommunities,
    String? inputFilterNlri,
    String? inputFilterUnknown,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv4,

    /// Allowed: '10', '100', '1000', '10000', '100000', …
    String? inputLimitProcessRoutesIpv6,

    /// 1s..30m    (time interval)
    String? keepaliveTime,

    /// Allowed: 'no', 'yes'
    String? multihop,

    /// string value
    String? name,

    /// Allowed: 'default', 'force-self', 'propagate'
    String? nexthopChoice,

    /// see documentation
    /// Allowed: 'default'
    String? numbers,

    /// ip|ipv6[,OutputAddPath*]
    /// Allowed: 'ip', 'ipv6'
    String? outputAddPath,

    /// Allowed: 'afi', 'alone', 'input', 'instance', 'main', …
    String? outputAffinity,

    /// Allowed: 'no', 'yes'
    String? outputAsOverride,

    /// Allowed: 'always', 'if-installed', 'never'
    String? outputDefaultOriginate,
    String? outputDefaultPrepend,
    String? outputFilterChain,
    String? outputFilterSelect,

    /// Allowed: 'no', 'yes'
    String? outputKeepSentAttributes,
    String? outputNetwork,

    /// Allowed: 'no', 'yes'
    String? outputNetworkBlackhole,

    /// Allowed: 'no', 'yes'
    String? outputNoClientToClientReflection,

    /// Allowed: 'no', 'yes'
    String? outputNoEarlyCut,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,OutputRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? outputRedistribute,

    /// Allowed: 'no', 'yes'
    String? outputRemovePrivateAs,

    /// Allowed: 'main'
    String? routingTable,

    /// string value
    String? saveTo,

    /// Allowed: 'default', ','
    String? templates,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/template/reset',
      params: <String, String>{
        'afi': ?afi,
        'as': ?as$,
        'cisco-vpls-nlri-len-fmt': ?ciscoVplsNlriLenFmt,
        'comment': ?comment,
        'disabled': ?disabled,
        'hold-time': ?holdTime,
        'input.accept-communities': ?inputAcceptCommunities,
        'input.accept-ext-communities': ?inputAcceptExtCommunities,
        'input.accept-large-communities': ?inputAcceptLargeCommunities,
        'input.accept-nlri': ?inputAcceptNlri,
        'input.add-path': ?inputAddPath,
        'input.affinity': ?inputAffinity,
        'input.allow-as': ?inputAllowAs,
        'input.attr-error-handling': ?inputAttrErrorHandling,
        'input.filter': ?inputFilter,
        'input.filter-communities': ?inputFilterCommunities,
        'input.filter-ext-communities': ?inputFilterExtCommunities,
        'input.filter-large-communities': ?inputFilterLargeCommunities,
        'input.filter-nlri': ?inputFilterNlri,
        'input.filter-unknown': ?inputFilterUnknown,
        'input.limit-process-routes-ipv4': ?inputLimitProcessRoutesIpv4,
        'input.limit-process-routes-ipv6': ?inputLimitProcessRoutesIpv6,
        'keepalive-time': ?keepaliveTime,
        'multihop': ?multihop,
        'name': ?name,
        'nexthop-choice': ?nexthopChoice,
        'numbers': ?numbers,
        'output.add-path': ?outputAddPath,
        'output.affinity': ?outputAffinity,
        'output.as-override': ?outputAsOverride,
        'output.default-originate': ?outputDefaultOriginate,
        'output.default-prepend': ?outputDefaultPrepend,
        'output.filter-chain': ?outputFilterChain,
        'output.filter-select': ?outputFilterSelect,
        'output.keep-sent-attributes': ?outputKeepSentAttributes,
        'output.network': ?outputNetwork,
        'output.network-blackhole': ?outputNetworkBlackhole,
        'output.no-client-to-client-reflection':
            ?outputNoClientToClientReflection,
        'output.no-early-cut': ?outputNoEarlyCut,
        'output.redistribute': ?outputRedistribute,
        'output.remove-private-as': ?outputRemovePrivateAs,
        'routing-table': ?routingTable,
        'save-to': ?saveTo,
        'templates': ?templates,
        'use-bfd': ?useBfd,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/template/unset` — unset.
  Future<RosResponse> unset({
    /// see documentation
    /// Allowed: 'default'
    String? numbers,

    /// Allowed: 'afi', 'as', 'cisco-vpls-nlri-len-fmt', 'hold-time', 'input.accept-communities', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/bgp/vpls`.
///
/// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
class RoutingBgpVplsEndpoint {
  final MikrotikClient _client;
  const RoutingBgpVplsEndpoint(this._client);

  /// Lists all records from `/routing/bgp/vpls`.
  ///
  /// Equivalent to `GET /routing/bgp/vpls`.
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
    return _client.print('/routing/bgp/vpls', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/bgp/vpls/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bgp/vpls', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/bgp/vpls`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? bridge,

    /// Cost of the bridge port.
    String? bridgeCost,

    /// If set to none bridge horizon will not be used.
    /// Allowed: 'none'
    String? bridgeHorizon,

    /// Used to assign port VLAN ID (pvid) for dynamically bridged interface. This property only has an effect when bridge vlan-filtering is set to yes.
    String? bridgePvid,
    String? ciscoId,

    /// Short description of the item (string value)
    String? comment,
    String? copyFrom,

    /// Defines whether an item is ignored or used. By default VPLS interface is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportRouteTargets,
    String? importRouteTargets,
    String? localPref,

    /// Name of the interface (string value)
    String? name,

    /// Enables/disables Control Word usage. Default values for regular and cisco style VPLS tunnels differ. Cisco style by default has control word usage disabled. Read more in the VPLS Control Word article.
    /// Allowed: 'default', 'disabled', 'enabled'
    String? pwControlWord,

    /// L2MTU value advertised to a remote peer.
    String? pwL2mtu,

    /// Pseudowire type.
    /// Allowed: 'raw-ethernet', 'tagged-ethernet', 'vpls'
    String? pwType,
    String? rd,
    String? siteId,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/bgp/vpls', <String, String>{
      'bridge': ?bridge,
      'bridge-cost': ?bridgeCost,
      'bridge-horizon': ?bridgeHorizon,
      'bridge-pvid': ?bridgePvid,
      'cisco-id': ?ciscoId,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'export-route-targets': ?exportRouteTargets,
      'import-route-targets': ?importRouteTargets,
      'local-pref': ?localPref,
      'name': ?name,
      'pw-control-word': ?pwControlWord,
      'pw-l2mtu': ?pwL2mtu,
      'pw-type': ?pwType,
      'rd': ?rd,
      'site-id': ?siteId,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/bgp/vpls/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? bridge,

    /// Cost of the bridge port.
    String? bridgeCost,

    /// If set to none bridge horizon will not be used.
    /// Allowed: 'none'
    String? bridgeHorizon,

    /// Used to assign port VLAN ID (pvid) for dynamically bridged interface. This property only has an effect when bridge vlan-filtering is set to yes.
    String? bridgePvid,
    String? ciscoId,

    /// Short description of the item (string value)
    String? comment,

    /// Defines whether an item is ignored or used. By default VPLS interface is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportRouteTargets,
    String? importRouteTargets,
    String? localPref,

    /// Name of the interface (string value)
    String? name,
    String? numbers,

    /// Enables/disables Control Word usage. Default values for regular and cisco style VPLS tunnels differ. Cisco style by default has control word usage disabled. Read more in the VPLS Control Word article.
    /// Allowed: 'default', 'disabled', 'enabled'
    String? pwControlWord,

    /// L2MTU value advertised to a remote peer.
    String? pwL2mtu,

    /// Pseudowire type.
    /// Allowed: 'raw-ethernet', 'tagged-ethernet', 'vpls'
    String? pwType,
    String? rd,
    String? siteId,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/bgp/vpls', itemId, <String, String>{
      'bridge': ?bridge,
      'bridge-cost': ?bridgeCost,
      'bridge-horizon': ?bridgeHorizon,
      'bridge-pvid': ?bridgePvid,
      'cisco-id': ?ciscoId,
      'comment': ?comment,
      'disabled': ?disabled,
      'export-route-targets': ?exportRouteTargets,
      'import-route-targets': ?importRouteTargets,
      'local-pref': ?localPref,
      'name': ?name,
      'numbers': ?numbers,
      'pw-control-word': ?pwControlWord,
      'pw-l2mtu': ?pwL2mtu,
      'pw-type': ?pwType,
      'rd': ?rd,
      'site-id': ?siteId,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/bgp/vpls`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/bgp/vpls', itemId);
  }

  /// Calls `POST /routing/bgp/vpls/comment` — comment.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> comment({
    /// Short description of the item (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpls/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/vpls/disable` — disable.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpls/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/vpls/edit` — edit.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bridge', 'bridge-cost', 'bridge-horizon', 'bridge-pvid', 'cisco-id', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpls/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/vpls/enable` — enable.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpls/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/vpls/export` — export.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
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
      '/routing/bgp/vpls/export',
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

  /// Calls `POST /routing/bgp/vpls/find` — find.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpls/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/vpls/print` — print.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? debug,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'bridge', 'bridge-cost', 'bridge-horizon', 'bridge-pvid', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bridge', 'bridge-cost', 'bridge-horizon', 'bridge-pvid', …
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
      '/routing/bgp/vpls/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'brief': ?brief,
        'comments': ?comments,
        'count-only': ?countOnly,
        'debug': ?debug,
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

  /// Calls `POST /routing/bgp/vpls/reset` — reset.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> reset({
    String? bridge,

    /// Cost of the bridge port.
    String? bridgeCost,

    /// If set to none bridge horizon will not be used.
    /// Allowed: 'none'
    String? bridgeHorizon,

    /// Used to assign port VLAN ID (pvid) for dynamically bridged interface. This property only has an effect when bridge vlan-filtering is set to yes.
    String? bridgePvid,
    String? ciscoId,

    /// Short description of the item (string value)
    String? comment,

    /// Defines whether an item is ignored or used. By default VPLS interface is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportRouteTargets,
    String? importRouteTargets,
    String? localPref,

    /// Name of the interface (string value)
    String? name,
    String? numbers,

    /// Enables/disables Control Word usage. Default values for regular and cisco style VPLS tunnels differ. Cisco style by default has control word usage disabled. Read more in the VPLS Control Word article.
    /// Allowed: 'default', 'disabled', 'enabled'
    String? pwControlWord,

    /// L2MTU value advertised to a remote peer.
    String? pwL2mtu,

    /// Pseudowire type.
    /// Allowed: 'raw-ethernet', 'tagged-ethernet', 'vpls'
    String? pwType,
    String? rd,
    String? siteId,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpls/reset',
      params: <String, String>{
        'bridge': ?bridge,
        'bridge-cost': ?bridgeCost,
        'bridge-horizon': ?bridgeHorizon,
        'bridge-pvid': ?bridgePvid,
        'cisco-id': ?ciscoId,
        'comment': ?comment,
        'disabled': ?disabled,
        'export-route-targets': ?exportRouteTargets,
        'import-route-targets': ?importRouteTargets,
        'local-pref': ?localPref,
        'name': ?name,
        'numbers': ?numbers,
        'pw-control-word': ?pwControlWord,
        'pw-l2mtu': ?pwL2mtu,
        'pw-type': ?pwType,
        'rd': ?rd,
        'site-id': ?siteId,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/vpls/unset` — unset.
  ///
  /// See: [RouterOS Manual — VPLS](https://help.mikrotik.com/docs/spaces/ROS/pages/40992798/VPLS)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'bridge', 'bridge-cost', 'bridge-horizon', 'bridge-pvid', 'cisco-id', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpls/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/bgp/vpn`.
class RoutingBgpVpnEndpoint {
  final MikrotikClient _client;
  const RoutingBgpVpnEndpoint(this._client);

  /// Lists all records from `/routing/bgp/vpn`.
  ///
  /// Equivalent to `GET /routing/bgp/vpn`.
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
    return _client.print('/routing/bgp/vpn', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/bgp/vpn/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/bgp/vpn', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/bgp/vpn`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportFilterChain,
    String? exportFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|slaac[,ExportRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? exportRedistribute,
    String? exportRouteTargets,
    String? importFilterChain,
    String? importRouteTargets,
    String? instance,

    /// Allowed: 'per-prefix', 'per-vrf'
    String? labelAllocationPolicy,

    /// string value
    String? name,

    /// string value
    String? routeDistinguisher,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/bgp/vpn', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'export.filter-chain': ?exportFilterChain,
      'export.filter-select': ?exportFilterSelect,
      'export.redistribute': ?exportRedistribute,
      'export.route-targets': ?exportRouteTargets,
      'import.filter-chain': ?importFilterChain,
      'import.route-targets': ?importRouteTargets,
      'instance': ?instance,
      'label-allocation-policy': ?labelAllocationPolicy,
      'name': ?name,
      'route-distinguisher': ?routeDistinguisher,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/bgp/vpn/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportFilterChain,
    String? exportFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|slaac[,ExportRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? exportRedistribute,
    String? exportRouteTargets,
    String? importFilterChain,
    String? importRouteTargets,
    String? instance,

    /// Allowed: 'per-prefix', 'per-vrf'
    String? labelAllocationPolicy,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? routeDistinguisher,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/bgp/vpn', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'export.filter-chain': ?exportFilterChain,
      'export.filter-select': ?exportFilterSelect,
      'export.redistribute': ?exportRedistribute,
      'export.route-targets': ?exportRouteTargets,
      'import.filter-chain': ?importFilterChain,
      'import.route-targets': ?importRouteTargets,
      'instance': ?instance,
      'label-allocation-policy': ?labelAllocationPolicy,
      'name': ?name,
      'numbers': ?numbers,
      'route-distinguisher': ?routeDistinguisher,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/bgp/vpn`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/bgp/vpn', itemId);
  }

  /// Calls `POST /routing/bgp/vpn/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpn/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/vpn/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpn/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/vpn/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'export.filter-chain', 'export.filter-select', 'export.redistribute', 'export.route-targets', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpn/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/vpn/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpn/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/vpn/export` — export.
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
      '/routing/bgp/vpn/export',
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

  /// Calls `POST /routing/bgp/vpn/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpn/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/bgp/vpn/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'export.filter-chain', 'export.filter-select', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'export.filter-chain', 'export.filter-select', …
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
      '/routing/bgp/vpn/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/bgp/vpn/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? exportFilterChain,
    String? exportFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|slaac[,ExportRedistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? exportRedistribute,
    String? exportRouteTargets,
    String? importFilterChain,
    String? importRouteTargets,
    String? instance,

    /// Allowed: 'per-prefix', 'per-vrf'
    String? labelAllocationPolicy,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? routeDistinguisher,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpn/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'export.filter-chain': ?exportFilterChain,
        'export.filter-select': ?exportFilterSelect,
        'export.redistribute': ?exportRedistribute,
        'export.route-targets': ?exportRouteTargets,
        'import.filter-chain': ?importFilterChain,
        'import.route-targets': ?importRouteTargets,
        'instance': ?instance,
        'label-allocation-policy': ?labelAllocationPolicy,
        'name': ?name,
        'numbers': ?numbers,
        'route-distinguisher': ?routeDistinguisher,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/bgp/vpn/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'export.filter-chain', 'export.filter-select', 'export.redistribute', 'export.route-targets', 'import.filter-chain', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/bgp/vpn/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/discourse`.
class RoutingDiscourseEndpoint {
  final MikrotikClient _client;
  const RoutingDiscourseEndpoint(this._client);
}

/// Typed endpoints for `/routing/fantasy`.
///
/// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
class RoutingFantasyEndpoint {
  final MikrotikClient _client;
  const RoutingFantasyEndpoint(this._client);

  /// Lists all records from `/routing/fantasy`.
  ///
  /// Equivalent to `GET /routing/fantasy`.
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
    return _client.print('/routing/fantasy', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/fantasy/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/fantasy', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/fantasy`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// How many routes to generate.
    String? count,
    String? dealerId,

    /// ID reference is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Prefix from which route will be generated.
    /// Allowed: 'ether1', 'lo'
    String? dstAddress,

    /// Allowed: 'ether1', 'lo'
    String? gateway,
    String? instanceId,

    /// Reference name (string value)
    String? name,

    /// Route sequence number offset
    String? offset,

    /// Prefix length for generated route (can be specified as integer range). For example dst-address 192.168.0.0/16 and prefix-length 24 will generate /24 routes from 192.168.0.0/16 subnet.
    String? prefixLength,
    String? privOffs,
    String? privSize,

    /// Scope to be set, can be set as range
    String? scope,

    /// Random generator seed (string value)
    String? seed,

    /// Target scope to be set, can be set as range
    String? targetScope,

    /// Allowed: 'no', 'yes'
    String? useHold,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/fantasy', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'count': ?count,
      'dealer-id': ?dealerId,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'gateway': ?gateway,
      'instance-id': ?instanceId,
      'name': ?name,
      'offset': ?offset,
      'prefix-length': ?prefixLength,
      'priv-offs': ?privOffs,
      'priv-size': ?privSize,
      'scope': ?scope,
      'seed': ?seed,
      'target-scope': ?targetScope,
      'use-hold': ?useHold,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/fantasy/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// How many routes to generate.
    String? count,
    String? dealerId,

    /// ID reference is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Prefix from which route will be generated.
    /// Allowed: 'ether1', 'lo'
    String? dstAddress,

    /// Allowed: 'ether1', 'lo'
    String? gateway,
    String? instanceId,

    /// Reference name (string value)
    String? name,
    String? numbers,

    /// Route sequence number offset
    String? offset,

    /// Prefix length for generated route (can be specified as integer range). For example dst-address 192.168.0.0/16 and prefix-length 24 will generate /24 routes from 192.168.0.0/16 subnet.
    String? prefixLength,
    String? privOffs,
    String? privSize,

    /// Scope to be set, can be set as range
    String? scope,

    /// Random generator seed (string value)
    String? seed,

    /// Target scope to be set, can be set as range
    String? targetScope,

    /// Allowed: 'no', 'yes'
    String? useHold,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/fantasy', itemId, <String, String>{
      'comment': ?comment,
      'count': ?count,
      'dealer-id': ?dealerId,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'gateway': ?gateway,
      'instance-id': ?instanceId,
      'name': ?name,
      'numbers': ?numbers,
      'offset': ?offset,
      'prefix-length': ?prefixLength,
      'priv-offs': ?privOffs,
      'priv-size': ?privSize,
      'scope': ?scope,
      'seed': ?seed,
      'target-scope': ?targetScope,
      'use-hold': ?useHold,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/fantasy`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/fantasy', itemId);
  }

  /// Calls `POST /routing/fantasy/comment` — comment.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/fantasy/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/fantasy/disable` — disable.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/fantasy/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/fantasy/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'count', 'dealer-id', 'dst-address', 'gateway', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/fantasy/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/fantasy/enable` — enable.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/fantasy/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/fantasy/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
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
      '/routing/fantasy/export',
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

  /// Calls `POST /routing/fantasy/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/fantasy/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/fantasy/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'count', 'dealer-id', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'count', 'dealer-id', 'disabled', …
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
      '/routing/fantasy/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/fantasy/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/fantasy](https://help.mikrotik.com/docs/spaces/ROS/pages/74678282/%2Frouting%2Ffantasy)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// How many routes to generate.
    String? count,
    String? dealerId,

    /// ID reference is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Prefix from which route will be generated.
    /// Allowed: 'ether1', 'lo'
    String? dstAddress,

    /// Allowed: 'ether1', 'lo'
    String? gateway,
    String? instanceId,

    /// Reference name (string value)
    String? name,
    String? numbers,

    /// Route sequence number offset
    String? offset,

    /// Prefix length for generated route (can be specified as integer range). For example dst-address 192.168.0.0/16 and prefix-length 24 will generate /24 routes from 192.168.0.0/16 subnet.
    String? prefixLength,
    String? privOffs,
    String? privSize,

    /// Scope to be set, can be set as range
    String? scope,

    /// Random generator seed (string value)
    String? seed,

    /// Target scope to be set, can be set as range
    String? targetScope,

    /// Allowed: 'no', 'yes'
    String? useHold,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/fantasy/reset',
      params: <String, String>{
        'comment': ?comment,
        'count': ?count,
        'dealer-id': ?dealerId,
        'disabled': ?disabled,
        'dst-address': ?dstAddress,
        'gateway': ?gateway,
        'instance-id': ?instanceId,
        'name': ?name,
        'numbers': ?numbers,
        'offset': ?offset,
        'prefix-length': ?prefixLength,
        'priv-offs': ?privOffs,
        'priv-size': ?privSize,
        'scope': ?scope,
        'seed': ?seed,
        'target-scope': ?targetScope,
        'use-hold': ?useHold,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/filter`.
///
/// See: [RouterOS Manual — /routing/filter](https://help.mikrotik.com/docs/spaces/ROS/pages/331612234/%2Frouting%2Ffilter)
class RoutingFilterEndpoint {
  final MikrotikClient _client;
  const RoutingFilterEndpoint(this._client);

  /// Calls `POST /routing/filter/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/filter](https://help.mikrotik.com/docs/spaces/ROS/pages/331612234/%2Frouting%2Ffilter)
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
      '/routing/filter/export',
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

/// Typed endpoints for `/routing/filter/chain`.
class RoutingFilterChainEndpoint {
  final MikrotikClient _client;
  const RoutingFilterChainEndpoint(this._client);

  /// Lists all records from `/routing/filter/chain`.
  ///
  /// Equivalent to `GET /routing/filter/chain`.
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
      '/routing/filter/chain',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/filter/chain/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/filter/chain', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/filter/chain/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/chain/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/filter/chain/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'dynamic', 'inactive', 'name'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'dynamic', 'inactive', 'name'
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
      '/routing/filter/chain/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/filter/community-ext-list`.
///
/// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
class RoutingFilterCommunityExtListEndpoint {
  final MikrotikClient _client;
  const RoutingFilterCommunityExtListEndpoint(this._client);

  /// Lists all records from `/routing/filter/community-ext-list`.
  ///
  /// Equivalent to `GET /routing/filter/community-ext-list`.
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
      '/routing/filter/community-ext-list',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/filter/community-ext-list/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/filter/community-ext-list',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/filter/community-ext-list`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'rt', 'soo'
    String? communities,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? placeBefore,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/filter/community-ext-list', <String, String>{
      'comment': ?comment,
      'communities': ?communities,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'list': ?list,
      'place-before': ?placeBefore,
      'regexp': ?regexp,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/filter/community-ext-list/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'rt', 'soo'
    String? communities,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/filter/community-ext-list', itemId, <String, String>{
          'comment': ?comment,
          'communities': ?communities,
          'disabled': ?disabled,
          'list': ?list,
          'numbers': ?numbers,
          'regexp': ?regexp,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/filter/community-ext-list`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/filter/community-ext-list', itemId);
  }

  /// Calls `POST /routing/filter/community-ext-list/comment` — comment.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-ext-list/disable` — disable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-ext-list/edit` — edit.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'communities', 'list', 'regexp'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-ext-list/enable` — enable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-ext-list/export` — export.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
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
      '/routing/filter/community-ext-list/export',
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

  /// Calls `POST /routing/filter/community-ext-list/find` — find.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-ext-list/move` — move.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-ext-list/print` — print.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'communities', 'disabled', 'list', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'communities', 'disabled', 'list', …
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
      '/routing/filter/community-ext-list/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/filter/community-ext-list/reset` — reset.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'rt', 'soo'
    String? communities,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/reset',
      params: <String, String>{
        'comment': ?comment,
        'communities': ?communities,
        'disabled': ?disabled,
        'list': ?list,
        'numbers': ?numbers,
        'regexp': ?regexp,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-ext-list/unset` — unset.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'communities', 'regexp'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-ext-list/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/filter/community-large-list`.
class RoutingFilterCommunityLargeListEndpoint {
  final MikrotikClient _client;
  const RoutingFilterCommunityLargeListEndpoint(this._client);

  /// Lists all records from `/routing/filter/community-large-list`.
  ///
  /// Equivalent to `GET /routing/filter/community-large-list`.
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
      '/routing/filter/community-large-list',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/filter/community-large-list/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/filter/community-large-list',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/filter/community-large-list`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? communities,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? placeBefore,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/filter/community-large-list', <String, String>{
      'comment': ?comment,
      'communities': ?communities,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'list': ?list,
      'place-before': ?placeBefore,
      'regexp': ?regexp,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/filter/community-large-list/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,
    String? communities,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/filter/community-large-list', itemId, <String, String>{
          'comment': ?comment,
          'communities': ?communities,
          'disabled': ?disabled,
          'list': ?list,
          'numbers': ?numbers,
          'regexp': ?regexp,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/filter/community-large-list`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/filter/community-large-list', itemId);
  }

  /// Calls `POST /routing/filter/community-large-list/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-large-list/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-large-list/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'communities', 'list', 'regexp'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-large-list/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-large-list/export` — export.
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
      '/routing/filter/community-large-list/export',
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

  /// Calls `POST /routing/filter/community-large-list/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-large-list/move` — move.
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-large-list/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'communities', 'disabled', 'list', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'communities', 'disabled', 'list', …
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
      '/routing/filter/community-large-list/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/filter/community-large-list/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? communities,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/reset',
      params: <String, String>{
        'comment': ?comment,
        'communities': ?communities,
        'disabled': ?disabled,
        'list': ?list,
        'numbers': ?numbers,
        'regexp': ?regexp,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-large-list/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'communities', 'regexp'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-large-list/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/filter/community-list`.
///
/// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
class RoutingFilterCommunityListEndpoint {
  final MikrotikClient _client;
  const RoutingFilterCommunityListEndpoint(this._client);

  /// Lists all records from `/routing/filter/community-list`.
  ///
  /// Equivalent to `GET /routing/filter/community-list`.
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
      '/routing/filter/community-list',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/filter/community-list/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/filter/community-list',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/filter/community-list`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'accept-own', 'accept-own-nh', 'blackhole', 'graceful-shutdown', 'internet', …
    String? communities,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? placeBefore,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/filter/community-list', <String, String>{
      'comment': ?comment,
      'communities': ?communities,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'list': ?list,
      'place-before': ?placeBefore,
      'regexp': ?regexp,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/filter/community-list/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'accept-own', 'accept-own-nh', 'blackhole', 'graceful-shutdown', 'internet', …
    String? communities,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/filter/community-list', itemId, <String, String>{
          'comment': ?comment,
          'communities': ?communities,
          'disabled': ?disabled,
          'list': ?list,
          'numbers': ?numbers,
          'regexp': ?regexp,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/filter/community-list`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/filter/community-list', itemId);
  }

  /// Calls `POST /routing/filter/community-list/comment` — comment.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-list/disable` — disable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-list/edit` — edit.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'communities', 'list', 'regexp'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-list/enable` — enable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-list/export` — export.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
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
      '/routing/filter/community-list/export',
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

  /// Calls `POST /routing/filter/community-list/find` — find.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/filter/community-list/move` — move.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-list/print` — print.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'communities', 'disabled', 'list', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'communities', 'disabled', 'list', …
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
      '/routing/filter/community-list/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/filter/community-list/reset` — reset.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'accept-own', 'accept-own-nh', 'blackhole', 'graceful-shutdown', 'internet', …
    String? communities,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,

    /// string value
    String? regexp,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/reset',
      params: <String, String>{
        'comment': ?comment,
        'communities': ?communities,
        'disabled': ?disabled,
        'list': ?list,
        'numbers': ?numbers,
        'regexp': ?regexp,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/community-list/unset` — unset.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'communities', 'regexp'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/community-list/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/filter/filter-wizard`.
///
/// See: [RouterOS Manual — /routing/filter/filter-wizard](https://help.mikrotik.com/docs/spaces/ROS/pages/334168070/%2Frouting%2Ffilter%2Ffilter-wizard)
class RoutingFilterFilterWizardEndpoint {
  final MikrotikClient _client;
  const RoutingFilterFilterWizardEndpoint(this._client);
}

/// Typed endpoints for `/routing/filter/num-list`.
///
/// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
class RoutingFilterNumListEndpoint {
  final MikrotikClient _client;
  const RoutingFilterNumListEndpoint(this._client);

  /// Lists all records from `/routing/filter/num-list`.
  ///
  /// Equivalent to `GET /routing/filter/num-list`.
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
      '/routing/filter/num-list',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/filter/num-list/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/filter/num-list', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/filter/num-list`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? placeBefore,
    String? range,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/filter/num-list', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'list': ?list,
      'place-before': ?placeBefore,
      'range': ?range,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/filter/num-list/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,
    String? range,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/filter/num-list', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'list': ?list,
      'numbers': ?numbers,
      'range': ?range,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/filter/num-list`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/filter/num-list', itemId);
  }

  /// Calls `POST /routing/filter/num-list/comment` — comment.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/num-list/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/num-list/disable` — disable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/num-list/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/num-list/edit` — edit.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'list', 'range'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/num-list/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/num-list/enable` — enable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/num-list/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/num-list/export` — export.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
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
      '/routing/filter/num-list/export',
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

  /// Calls `POST /routing/filter/num-list/find` — find.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/num-list/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/filter/num-list/move` — move.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/num-list/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/num-list/print` — print.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'list', 'range'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'list', 'range'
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
      '/routing/filter/num-list/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/filter/num-list/reset` — reset.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? list,
    String? numbers,
    String? range,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/num-list/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'list': ?list,
        'numbers': ?numbers,
        'range': ?range,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/filter/rule`.
class RoutingFilterRuleEndpoint {
  final MikrotikClient _client;
  const RoutingFilterRuleEndpoint(this._client);

  /// Lists all records from `/routing/filter/rule`.
  ///
  /// Equivalent to `GET /routing/filter/rule`.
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
    return _client.print('/routing/filter/rule', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/filter/rule/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/filter/rule', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/filter/rule`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? chain,
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? placeBefore,

    /// Allowed: 'if', 'accept', 'reject', 'return', 'jump', …
    String? rule,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/filter/rule', <String, String>{
      'chain': ?chain,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'place-before': ?placeBefore,
      'rule': ?rule,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/filter/rule/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? chain,
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'if', 'accept', 'reject', 'return', 'jump', …
    String? rule,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/filter/rule', itemId, <String, String>{
      'chain': ?chain,
      'comment': ?comment,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'rule': ?rule,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/filter/rule`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/filter/rule', itemId);
  }

  /// Calls `POST /routing/filter/rule/comment` — comment.
  Future<RosResponse> comment({
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/rule/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/rule/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/rule/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/rule/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'chain', 'comment', 'rule'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/rule/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/rule/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/rule/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/rule/export` — export.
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
      '/routing/filter/rule/export',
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

  /// Calls `POST /routing/filter/rule/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/rule/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/filter/rule/move` — move.
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/rule/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/rule/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'chain', 'comment', 'disabled', 'inactive', …
    String? groupBy,
    String? interval,
    String? onEvent,

    /// Allowed: 'about', 'chain', 'comment', 'disabled', 'inactive', …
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
      '/routing/filter/rule/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/filter/rule/reset` — reset.
  Future<RosResponse> reset({
    String? chain,
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'if', 'accept', 'reject', 'return', 'jump', …
    String? rule,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/rule/reset',
      params: <String, String>{
        'chain': ?chain,
        'comment': ?comment,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'rule': ?rule,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/filter/select-rule`.
///
/// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
class RoutingFilterSelectRuleEndpoint {
  final MikrotikClient _client;
  const RoutingFilterSelectRuleEndpoint(this._client);

  /// Lists all records from `/routing/filter/select-rule`.
  ///
  /// Equivalent to `GET /routing/filter/select-rule`.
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
      '/routing/filter/select-rule',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/filter/select-rule/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/filter/select-rule',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/filter/select-rule`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? chain,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'bgp-input-local-as', 'bgp-input-remote-as', 'bgp-local-pref', 'bgp-med', 'bgp-out-med', …
    String? doGroupNum,

    /// Allowed: 'bgp-input-local-addr', 'bgp-input-remote-addr', 'bgp-output-local-addr', 'bgp-output-remote-addr', 'dst', …
    String? doGroupPrfx,
    String? doJump,

    /// Allowed: 'bgp-input-local-as', 'bgp-input-remote-as', 'bgp-local-pref', 'bgp-med', 'bgp-out-med', …
    String? doSelectNum,

    /// Allowed: 'bgp-input-local-addr', 'bgp-input-remote-addr', 'bgp-output-local-addr', 'bgp-output-remote-addr', 'dst', …
    String? doSelectPrfx,
    String? doTake,
    String? doWhere,
    String? placeBefore,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/filter/select-rule', <String, String>{
      'chain': ?chain,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'do-group-num': ?doGroupNum,
      'do-group-prfx': ?doGroupPrfx,
      'do-jump': ?doJump,
      'do-select-num': ?doSelectNum,
      'do-select-prfx': ?doSelectPrfx,
      'do-take': ?doTake,
      'do-where': ?doWhere,
      'place-before': ?placeBefore,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/filter/select-rule/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? chain,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'bgp-input-local-as', 'bgp-input-remote-as', 'bgp-local-pref', 'bgp-med', 'bgp-out-med', …
    String? doGroupNum,

    /// Allowed: 'bgp-input-local-addr', 'bgp-input-remote-addr', 'bgp-output-local-addr', 'bgp-output-remote-addr', 'dst', …
    String? doGroupPrfx,
    String? doJump,

    /// Allowed: 'bgp-input-local-as', 'bgp-input-remote-as', 'bgp-local-pref', 'bgp-med', 'bgp-out-med', …
    String? doSelectNum,

    /// Allowed: 'bgp-input-local-addr', 'bgp-input-remote-addr', 'bgp-output-local-addr', 'bgp-output-remote-addr', 'dst', …
    String? doSelectPrfx,
    String? doTake,
    String? doWhere,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/filter/select-rule', itemId, <String, String>{
      'chain': ?chain,
      'comment': ?comment,
      'disabled': ?disabled,
      'do-group-num': ?doGroupNum,
      'do-group-prfx': ?doGroupPrfx,
      'do-jump': ?doJump,
      'do-select-num': ?doSelectNum,
      'do-select-prfx': ?doSelectPrfx,
      'do-take': ?doTake,
      'do-where': ?doWhere,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/filter/select-rule`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/filter/select-rule', itemId);
  }

  /// Calls `POST /routing/filter/select-rule/comment` — comment.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/select-rule/disable` — disable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/select-rule/edit` — edit.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'chain', 'comment', 'do-group-num', 'do-group-prfx', 'do-jump', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/select-rule/enable` — enable.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/filter/select-rule/export` — export.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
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
      '/routing/filter/select-rule/export',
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

  /// Calls `POST /routing/filter/select-rule/find` — find.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/filter/select-rule/move` — move.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/select-rule/print` — print.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'chain', 'comment', 'disabled', 'do-group-num', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'chain', 'comment', 'disabled', 'do-group-num', …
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
      '/routing/filter/select-rule/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/filter/select-rule/reset` — reset.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> reset({
    String? chain,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'bgp-input-local-as', 'bgp-input-remote-as', 'bgp-local-pref', 'bgp-med', 'bgp-out-med', …
    String? doGroupNum,

    /// Allowed: 'bgp-input-local-addr', 'bgp-input-remote-addr', 'bgp-output-local-addr', 'bgp-output-remote-addr', 'dst', …
    String? doGroupPrfx,
    String? doJump,

    /// Allowed: 'bgp-input-local-as', 'bgp-input-remote-as', 'bgp-local-pref', 'bgp-med', 'bgp-out-med', …
    String? doSelectNum,

    /// Allowed: 'bgp-input-local-addr', 'bgp-input-remote-addr', 'bgp-output-local-addr', 'bgp-output-remote-addr', 'dst', …
    String? doSelectPrfx,
    String? doTake,
    String? doWhere,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/reset',
      params: <String, String>{
        'chain': ?chain,
        'comment': ?comment,
        'disabled': ?disabled,
        'do-group-num': ?doGroupNum,
        'do-group-prfx': ?doGroupPrfx,
        'do-jump': ?doJump,
        'do-select-num': ?doSelectNum,
        'do-select-prfx': ?doSelectPrfx,
        'do-take': ?doTake,
        'do-where': ?doWhere,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/filter/select-rule/unset` — unset.
  ///
  /// See: [RouterOS Manual — Route Selection and Filters](https://help.mikrotik.com/docs/spaces/ROS/pages/74678285/Route%2BSelection%2Band%2BFilters)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'chain', 'do-group-num', 'do-group-prfx', 'do-jump', 'do-select-num', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/filter/select-rule/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/filter/sync`.
class RoutingFilterSyncEndpoint {
  final MikrotikClient _client;
  const RoutingFilterSyncEndpoint(this._client);
}

/// Typed endpoints for `/routing/filter/test-as-path-regexp`.
class RoutingFilterTestAsPathRegexpEndpoint {
  final MikrotikClient _client;
  const RoutingFilterTestAsPathRegexpEndpoint(this._client);
}

/// Typed endpoints for `/routing/gmp`.
///
/// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
class RoutingGmpEndpoint {
  final MikrotikClient _client;
  const RoutingGmpEndpoint(this._client);

  /// Lists all records from `/routing/gmp`.
  ///
  /// Equivalent to `GET /routing/gmp`.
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
    return _client.print('/routing/gmp', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/gmp/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/gmp', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/gmp`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// When exclude is set, the interface expects to reject multicast data from the configured sources. When this option is not used, the interfaces will emit source specific join for the configured sources.
    String? exclude,

    /// The multicast group address to be used by the interface, multiple group addresses are supported.
    String? groups,

    /// Name of the interface, multiple interfaces and interface lists are supported.
    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// The source address list used by the interface, multiple source addresses are supported. This setting has an effect when IGMPv3 or MLDv2 protocols are active.
    String? sources,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/gmp', <String, String>{
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'exclude': ?exclude,
      'groups': ?groups,
      'interfaces': ?interfaces,
      'sources': ?sources,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/gmp/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// When exclude is set, the interface expects to reject multicast data from the configured sources. When this option is not used, the interfaces will emit source specific join for the configured sources.
    String? exclude,

    /// The multicast group address to be used by the interface, multiple group addresses are supported.
    String? groups,

    /// Name of the interface, multiple interfaces and interface lists are supported.
    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? numbers,

    /// The source address list used by the interface, multiple source addresses are supported. This setting has an effect when IGMPv3 or MLDv2 protocols are active.
    String? sources,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/gmp', itemId, <String, String>{
      'disabled': ?disabled,
      'exclude': ?exclude,
      'groups': ?groups,
      'interfaces': ?interfaces,
      'numbers': ?numbers,
      'sources': ?sources,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/gmp`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/gmp', itemId);
  }

  /// Calls `POST /routing/gmp/disable` — disable.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/gmp/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/gmp/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'exclude', 'groups', 'interfaces', 'sources'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/gmp/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/gmp/enable` — enable.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/gmp/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/gmp/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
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
      '/routing/gmp/export',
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

  /// Calls `POST /routing/gmp/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/gmp/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/gmp/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'disabled', 'exclude', 'groups', 'interfaces', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'disabled', 'exclude', 'groups', 'interfaces', …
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
      '/routing/gmp/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/gmp/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// When exclude is set, the interface expects to reject multicast data from the configured sources. When this option is not used, the interfaces will emit source specific join for the configured sources.
    String? exclude,

    /// The multicast group address to be used by the interface, multiple group addresses are supported.
    String? groups,

    /// Name of the interface, multiple interfaces and interface lists are supported.
    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? numbers,

    /// The source address list used by the interface, multiple source addresses are supported. This setting has an effect when IGMPv3 or MLDv2 protocols are active.
    String? sources,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/gmp/reset',
      params: <String, String>{
        'disabled': ?disabled,
        'exclude': ?exclude,
        'groups': ?groups,
        'interfaces': ?interfaces,
        'numbers': ?numbers,
        'sources': ?sources,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/gmp/unset` — unset.
  ///
  /// See: [RouterOS Manual — /routing/gmp](https://help.mikrotik.com/docs/spaces/ROS/pages/331612242/%2Frouting%2Fgmp)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'exclude', 'sources'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/gmp/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/id`.
///
/// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
class RoutingIdEndpoint {
  final MikrotikClient _client;
  const RoutingIdEndpoint(this._client);

  /// Lists all records from `/routing/id`.
  ///
  /// Equivalent to `GET /routing/id`.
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
    return _client.print('/routing/id', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/id/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/id', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/id`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'main'
    String? copyFrom,

    /// ID reference is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Parameter to explicitly set the Router ID. If ID is not explicitly specified, then it can be elected from one of the configured IP addresses on the router. See parameters select-dynamic-id and select-from-vrf. (A.B.C.D    (IP address))
    String? id,

    /// Reference name (string value)
    String? name,

    /// States what IP addresses to use for the ID election:any - any address found on the router can be elected as the Router ID.lowest - pick the lowest IP address.only-active - pick an ID only from active IP addresses.only-loopback - pick an ID only from loopback addresses (loopback address is considered any non point to point /32 address).only-vrf - pick an ID only from selected VRF. Works with select-from-vrf property. (any|only-static|only-loopback|only-vrf|only-active|lowest[,SelectDynamicId*])
    /// Allowed: 'any', 'only-static', 'only-loopback', 'only-vrf', 'only-active', …
    String? selectDynamicId,

    /// VRF from which to select IP addresses for the ID election.
    /// Allowed: 'main'
    String? selectFromVrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/id', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'id': ?id,
      'name': ?name,
      'select-dynamic-id': ?selectDynamicId,
      'select-from-vrf': ?selectFromVrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/id/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// ID reference is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Parameter to explicitly set the Router ID. If ID is not explicitly specified, then it can be elected from one of the configured IP addresses on the router. See parameters select-dynamic-id and select-from-vrf. (A.B.C.D    (IP address))
    String? id,

    /// Reference name (string value)
    String? name,

    /// see documentation
    /// Allowed: 'main'
    String? numbers,

    /// States what IP addresses to use for the ID election:any - any address found on the router can be elected as the Router ID.lowest - pick the lowest IP address.only-active - pick an ID only from active IP addresses.only-loopback - pick an ID only from loopback addresses (loopback address is considered any non point to point /32 address).only-vrf - pick an ID only from selected VRF. Works with select-from-vrf property. (any|only-static|only-loopback|only-vrf|only-active|lowest[,SelectDynamicId*])
    /// Allowed: 'any', 'only-static', 'only-loopback', 'only-vrf', 'only-active', …
    String? selectDynamicId,

    /// VRF from which to select IP addresses for the ID election.
    /// Allowed: 'main'
    String? selectFromVrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/id', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'id': ?id,
      'name': ?name,
      'numbers': ?numbers,
      'select-dynamic-id': ?selectDynamicId,
      'select-from-vrf': ?selectFromVrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/id`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/id', itemId);
  }

  /// Calls `POST /routing/id/comment` — comment.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/id/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/id/disable` — disable.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
  Future<RosResponse> disable({
    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/id/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/id/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
  Future<RosResponse> edit({
    /// Allowed: 'main'
    String? number,

    /// Allowed: 'comment', 'id', 'name', 'select-dynamic-id', 'select-from-vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/id/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/id/enable` — enable.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
  Future<RosResponse> enable({
    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/id/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/id/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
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
      '/routing/id/export',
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

  /// Calls `POST /routing/id/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/id/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/id/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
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
    /// Allowed: 'main'
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'dynamic-id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'dynamic-id', …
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
      '/routing/id/print',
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

  /// Calls `POST /routing/id/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// ID reference is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Parameter to explicitly set the Router ID. If ID is not explicitly specified, then it can be elected from one of the configured IP addresses on the router. See parameters select-dynamic-id and select-from-vrf. (A.B.C.D    (IP address))
    String? id,

    /// Reference name (string value)
    String? name,

    /// see documentation
    /// Allowed: 'main'
    String? numbers,

    /// States what IP addresses to use for the ID election:any - any address found on the router can be elected as the Router ID.lowest - pick the lowest IP address.only-active - pick an ID only from active IP addresses.only-loopback - pick an ID only from loopback addresses (loopback address is considered any non point to point /32 address).only-vrf - pick an ID only from selected VRF. Works with select-from-vrf property. (any|only-static|only-loopback|only-vrf|only-active|lowest[,SelectDynamicId*])
    /// Allowed: 'any', 'only-static', 'only-loopback', 'only-vrf', 'only-active', …
    String? selectDynamicId,

    /// VRF from which to select IP addresses for the ID election.
    /// Allowed: 'main'
    String? selectFromVrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/id/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'id': ?id,
        'name': ?name,
        'numbers': ?numbers,
        'select-dynamic-id': ?selectDynamicId,
        'select-from-vrf': ?selectFromVrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/id/unset` — unset.
  ///
  /// See: [RouterOS Manual — /routing/id](https://help.mikrotik.com/docs/spaces/ROS/pages/59965506/%2Frouting%2Fid)
  Future<RosResponse> unset({
    /// see documentation
    /// Allowed: 'main'
    String? numbers,

    /// Allowed: 'id', 'select-dynamic-id', 'select-from-vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/id/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/igmp-proxy`.
///
/// See: [RouterOS Manual — /routing/igmp-proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/331612244/%2Frouting%2Figmp-proxy)
class RoutingIgmpProxyEndpoint {
  final MikrotikClient _client;
  const RoutingIgmpProxyEndpoint(this._client);

  /// Lists all records from `/routing/igmp-proxy`.
  ///
  /// Equivalent to `GET /routing/igmp-proxy`.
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
    return _client.print('/routing/igmp-proxy', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/igmp-proxy/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/igmp-proxy', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/routing/igmp-proxy/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// How often to send out IGMP Query messages over downstream interfaces. (1s..1h    (time interval))
    String? queryInterval,

    /// How long to wait for responses to an IGMP Query message. (1s..1h    (time interval))
    String? queryResponseInterval,

    /// Specifies action on IGMP Leave message. If quick-leave is on, then an IGMP Leave message is sent upstream as soon as a leave message is received from the first client on the downstream interface. Use yes only in case there is only one subscriber behind the proxy.
    /// Allowed: 'no', 'yes'
    String? quickLeave,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/igmp-proxy', itemId, <String, String>{
      'query-interval': ?queryInterval,
      'query-response-interval': ?queryResponseInterval,
      'quick-leave': ?quickLeave,
      ...extra,
    });
  }

  /// Calls `POST /routing/igmp-proxy/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/igmp-proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/331612244/%2Frouting%2Figmp-proxy)
  Future<RosResponse> edit({
    /// Allowed: 'query-interval', 'query-response-interval', 'quick-leave'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /routing/igmp-proxy/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/igmp-proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/331612244/%2Frouting%2Figmp-proxy)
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
      '/routing/igmp-proxy/export',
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

  /// Calls `POST /routing/igmp-proxy/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/igmp-proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/331612244/%2Frouting%2Figmp-proxy)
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
      '/routing/igmp-proxy/print',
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

  /// Calls `POST /routing/igmp-proxy/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/igmp-proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/331612244/%2Frouting%2Figmp-proxy)
  Future<RosResponse> reset({
    /// How often to send out IGMP Query messages over downstream interfaces. (1s..1h    (time interval))
    String? queryInterval,

    /// How long to wait for responses to an IGMP Query message. (1s..1h    (time interval))
    String? queryResponseInterval,

    /// Specifies action on IGMP Leave message. If quick-leave is on, then an IGMP Leave message is sent upstream as soon as a leave message is received from the first client on the downstream interface. Use yes only in case there is only one subscriber behind the proxy.
    /// Allowed: 'no', 'yes'
    String? quickLeave,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/reset',
      params: <String, String>{
        'query-interval': ?queryInterval,
        'query-response-interval': ?queryResponseInterval,
        'quick-leave': ?quickLeave,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/igmp-proxy/interface`.
///
/// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
class RoutingIgmpProxyInterfaceEndpoint {
  final MikrotikClient _client;
  const RoutingIgmpProxyInterfaceEndpoint(this._client);

  /// Lists all records from `/routing/igmp-proxy/interface`.
  ///
  /// Equivalent to `GET /routing/igmp-proxy/interface`.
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
      '/routing/igmp-proxy/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/igmp-proxy/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/igmp-proxy/interface',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/igmp-proxy/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// A.B.C.D    (IP address)
    String? alternativeSubnets,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    String? threshold,

    /// Allowed: 'no', 'yes'
    String? upstream,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/igmp-proxy/interface', <String, String>{
      'alternative-subnets': ?alternativeSubnets,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'threshold': ?threshold,
      'upstream': ?upstream,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/igmp-proxy/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// A.B.C.D    (IP address)
    String? alternativeSubnets,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    String? numbers,
    String? threshold,

    /// Allowed: 'no', 'yes'
    String? upstream,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/igmp-proxy/interface', itemId, <String, String>{
          'alternative-subnets': ?alternativeSubnets,
          'comment': ?comment,
          'disabled': ?disabled,
          'interface': ?interface$,
          'numbers': ?numbers,
          'threshold': ?threshold,
          'upstream': ?upstream,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/igmp-proxy/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/igmp-proxy/interface', itemId);
  }

  /// Calls `POST /routing/igmp-proxy/interface/comment` — comment.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/igmp-proxy/interface/disable` — disable.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/igmp-proxy/interface/edit` — edit.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'alternative-subnets', 'comment', 'interface', 'threshold', 'upstream'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/igmp-proxy/interface/enable` — enable.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/igmp-proxy/interface/export` — export.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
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
      '/routing/igmp-proxy/interface/export',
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

  /// Calls `POST /routing/igmp-proxy/interface/find` — find.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/igmp-proxy/interface/print` — print.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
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

    /// Allowed: 'about', 'alternative-subnets', 'comment', 'disabled', 'dynamic', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'alternative-subnets', 'comment', 'disabled', 'dynamic', …
    String? proplist,
    String? showIds,
    String? status,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/interface/print',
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
        'status': ?status,
        'terse': ?terse,
        'timestamp': ?timestamp,
        'value-list': ?valueList,
        'where': ?where,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/igmp-proxy/interface/reset` — reset.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> reset({
    /// A.B.C.D    (IP address)
    String? alternativeSubnets,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    String? numbers,
    String? threshold,

    /// Allowed: 'no', 'yes'
    String? upstream,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/interface/reset',
      params: <String, String>{
        'alternative-subnets': ?alternativeSubnets,
        'comment': ?comment,
        'disabled': ?disabled,
        'interface': ?interface$,
        'numbers': ?numbers,
        'threshold': ?threshold,
        'upstream': ?upstream,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/igmp-proxy/mfc`.
///
/// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
class RoutingIgmpProxyMfcEndpoint {
  final MikrotikClient _client;
  const RoutingIgmpProxyMfcEndpoint(this._client);

  /// Lists all records from `/routing/igmp-proxy/mfc`.
  ///
  /// Equivalent to `GET /routing/igmp-proxy/mfc`.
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
      '/routing/igmp-proxy/mfc',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/igmp-proxy/mfc/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/igmp-proxy/mfc', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/igmp-proxy/mfc`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? downstreamInterfaces,

    /// A.B.C.D    (IP address)
    String? group,

    /// A.B.C.D    (IP address)
    String? source,

    /// Allowed: 'ether1', 'lo'
    String? upstreamInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/igmp-proxy/mfc', <String, String>{
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'downstream-interfaces': ?downstreamInterfaces,
      'group': ?group,
      'source': ?source,
      'upstream-interface': ?upstreamInterface,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/igmp-proxy/mfc/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? downstreamInterfaces,

    /// A.B.C.D    (IP address)
    String? group,
    String? numbers,

    /// A.B.C.D    (IP address)
    String? source,

    /// Allowed: 'ether1', 'lo'
    String? upstreamInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/igmp-proxy/mfc', itemId, <String, String>{
      'disabled': ?disabled,
      'downstream-interfaces': ?downstreamInterfaces,
      'group': ?group,
      'numbers': ?numbers,
      'source': ?source,
      'upstream-interface': ?upstreamInterface,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/igmp-proxy/mfc`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/igmp-proxy/mfc', itemId);
  }

  /// Calls `POST /routing/igmp-proxy/mfc/disable` — disable.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/mfc/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/igmp-proxy/mfc/edit` — edit.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'downstream-interfaces', 'group', 'source', 'upstream-interface'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/mfc/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/igmp-proxy/mfc/enable` — enable.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/mfc/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/igmp-proxy/mfc/export` — export.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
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
      '/routing/igmp-proxy/mfc/export',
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

  /// Calls `POST /routing/igmp-proxy/mfc/find` — find.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/mfc/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/igmp-proxy/mfc/print` — print.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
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

    /// Allowed: 'about', 'active', 'active-downstream-interfaces', 'bytes', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active', 'active-downstream-interfaces', 'bytes', 'disabled', …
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
      '/routing/igmp-proxy/mfc/print',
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

  /// Calls `POST /routing/igmp-proxy/mfc/reset` — reset.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? downstreamInterfaces,

    /// A.B.C.D    (IP address)
    String? group,
    String? numbers,

    /// A.B.C.D    (IP address)
    String? source,

    /// Allowed: 'ether1', 'lo'
    String? upstreamInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/igmp-proxy/mfc/reset',
      params: <String, String>{
        'disabled': ?disabled,
        'downstream-interfaces': ?downstreamInterfaces,
        'group': ?group,
        'numbers': ?numbers,
        'source': ?source,
        'upstream-interface': ?upstreamInterface,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/isis`.
///
/// See: [RouterOS Manual — /routing/isis](https://help.mikrotik.com/docs/spaces/ROS/pages/331612236/%2Frouting%2Fisis)
class RoutingIsisEndpoint {
  final MikrotikClient _client;
  const RoutingIsisEndpoint(this._client);

  /// Calls `POST /routing/isis/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/isis](https://help.mikrotik.com/docs/spaces/ROS/pages/331612236/%2Frouting%2Fisis)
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
      '/routing/isis/export',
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

/// Typed endpoints for `/routing/isis/instance`.
///
/// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
class RoutingIsisInstanceEndpoint {
  final MikrotikClient _client;
  const RoutingIsisInstanceEndpoint(this._client);

  /// Lists all records from `/routing/isis/instance`.
  ///
  /// Equivalent to `GET /routing/isis/instance`.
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
      '/routing/isis/instance',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/isis/instance/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/isis/instance', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/isis/instance`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? areas,
    String? areasMax,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? inFilterChain,
    String? l1LspMaxAge,
    String? l1LspMaxSize,
    String? l1LspRefreshInterval,
    String? l1LspUpdateInterval,

    /// Allowed: 'always', 'if-installed', 'never'
    String? l1OriginateDefault,
    String? l1OutFilterChain,
    String? l1OutFilterSelect,

    /// connected|static|rip|ospf|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,L1Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'bgp', …
    String? l1Redistribute,
    String? l2LspMaxAge,
    String? l2LspMaxSize,
    String? l2LspUpdateInterval,

    /// Allowed: 'always', 'if-installed', 'never'
    String? l2OriginateDefault,
    String? l2OutFilterChain,
    String? l2OutFilterSelect,

    /// connected|static|rip|ospf|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,L2Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'bgp', …
    String? l2Redistribute,

    /// Allowed: 'both', 'old', 'wide'
    String? metricType,

    /// string value
    String? name,

    /// string value
    String? systemId,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/isis/instance', <String, String>{
      'afi': ?afi,
      'areas': ?areas,
      'areas-max': ?areasMax,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'in-filter-chain': ?inFilterChain,
      'l1.lsp-max-age': ?l1LspMaxAge,
      'l1.lsp-max-size': ?l1LspMaxSize,
      'l1.lsp-refresh-interval': ?l1LspRefreshInterval,
      'l1.lsp-update-interval': ?l1LspUpdateInterval,
      'l1.originate-default': ?l1OriginateDefault,
      'l1.out-filter-chain': ?l1OutFilterChain,
      'l1.out-filter-select': ?l1OutFilterSelect,
      'l1.redistribute': ?l1Redistribute,
      'l2.lsp-max-age': ?l2LspMaxAge,
      'l2.lsp-max-size': ?l2LspMaxSize,
      'l2.lsp-update-interval': ?l2LspUpdateInterval,
      'l2.originate-default': ?l2OriginateDefault,
      'l2.out-filter-chain': ?l2OutFilterChain,
      'l2.out-filter-select': ?l2OutFilterSelect,
      'l2.redistribute': ?l2Redistribute,
      'metric-type': ?metricType,
      'name': ?name,
      'system-id': ?systemId,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/isis/instance/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? areas,
    String? areasMax,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? inFilterChain,
    String? l1LspMaxAge,
    String? l1LspMaxSize,
    String? l1LspRefreshInterval,
    String? l1LspUpdateInterval,

    /// Allowed: 'always', 'if-installed', 'never'
    String? l1OriginateDefault,
    String? l1OutFilterChain,
    String? l1OutFilterSelect,

    /// connected|static|rip|ospf|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,L1Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'bgp', …
    String? l1Redistribute,
    String? l2LspMaxAge,
    String? l2LspMaxSize,
    String? l2LspUpdateInterval,

    /// Allowed: 'always', 'if-installed', 'never'
    String? l2OriginateDefault,
    String? l2OutFilterChain,
    String? l2OutFilterSelect,

    /// connected|static|rip|ospf|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,L2Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'bgp', …
    String? l2Redistribute,

    /// Allowed: 'both', 'old', 'wide'
    String? metricType,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? systemId,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/isis/instance', itemId, <String, String>{
      'afi': ?afi,
      'areas': ?areas,
      'areas-max': ?areasMax,
      'comment': ?comment,
      'disabled': ?disabled,
      'in-filter-chain': ?inFilterChain,
      'l1.lsp-max-age': ?l1LspMaxAge,
      'l1.lsp-max-size': ?l1LspMaxSize,
      'l1.lsp-refresh-interval': ?l1LspRefreshInterval,
      'l1.lsp-update-interval': ?l1LspUpdateInterval,
      'l1.originate-default': ?l1OriginateDefault,
      'l1.out-filter-chain': ?l1OutFilterChain,
      'l1.out-filter-select': ?l1OutFilterSelect,
      'l1.redistribute': ?l1Redistribute,
      'l2.lsp-max-age': ?l2LspMaxAge,
      'l2.lsp-max-size': ?l2LspMaxSize,
      'l2.lsp-update-interval': ?l2LspUpdateInterval,
      'l2.originate-default': ?l2OriginateDefault,
      'l2.out-filter-chain': ?l2OutFilterChain,
      'l2.out-filter-select': ?l2OutFilterSelect,
      'l2.redistribute': ?l2Redistribute,
      'metric-type': ?metricType,
      'name': ?name,
      'numbers': ?numbers,
      'system-id': ?systemId,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/isis/instance`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/isis/instance', itemId);
  }

  /// Calls `POST /routing/isis/instance/comment` — comment.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/instance/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/instance/disable` — disable.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/instance/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/isis/instance/edit` — edit.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'afi', 'areas', 'areas-max', 'comment', 'in-filter-chain', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/instance/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/instance/enable` — enable.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/instance/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/isis/instance/export` — export.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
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
      '/routing/isis/instance/export',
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

  /// Calls `POST /routing/isis/instance/find` — find.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/instance/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/isis/instance/print` — print.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'afi', 'areas', 'areas-max', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'afi', 'areas', 'areas-max', 'comment', …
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
      '/routing/isis/instance/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/isis/instance/reset` — reset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> reset({
    /// ip|ipv6[,Afi*]
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// string value
    String? areas,
    String? areasMax,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? inFilterChain,
    String? l1LspMaxAge,
    String? l1LspMaxSize,
    String? l1LspRefreshInterval,
    String? l1LspUpdateInterval,

    /// Allowed: 'always', 'if-installed', 'never'
    String? l1OriginateDefault,
    String? l1OutFilterChain,
    String? l1OutFilterSelect,

    /// connected|static|rip|ospf|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,L1Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'bgp', …
    String? l1Redistribute,
    String? l2LspMaxAge,
    String? l2LspMaxSize,
    String? l2LspUpdateInterval,

    /// Allowed: 'always', 'if-installed', 'never'
    String? l2OriginateDefault,
    String? l2OutFilterChain,
    String? l2OutFilterSelect,

    /// connected|static|rip|ospf|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,L2Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'bgp', …
    String? l2Redistribute,

    /// Allowed: 'both', 'old', 'wide'
    String? metricType,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? systemId,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/instance/reset',
      params: <String, String>{
        'afi': ?afi,
        'areas': ?areas,
        'areas-max': ?areasMax,
        'comment': ?comment,
        'disabled': ?disabled,
        'in-filter-chain': ?inFilterChain,
        'l1.lsp-max-age': ?l1LspMaxAge,
        'l1.lsp-max-size': ?l1LspMaxSize,
        'l1.lsp-refresh-interval': ?l1LspRefreshInterval,
        'l1.lsp-update-interval': ?l1LspUpdateInterval,
        'l1.originate-default': ?l1OriginateDefault,
        'l1.out-filter-chain': ?l1OutFilterChain,
        'l1.out-filter-select': ?l1OutFilterSelect,
        'l1.redistribute': ?l1Redistribute,
        'l2.lsp-max-age': ?l2LspMaxAge,
        'l2.lsp-max-size': ?l2LspMaxSize,
        'l2.lsp-update-interval': ?l2LspUpdateInterval,
        'l2.originate-default': ?l2OriginateDefault,
        'l2.out-filter-chain': ?l2OutFilterChain,
        'l2.out-filter-select': ?l2OutFilterSelect,
        'l2.redistribute': ?l2Redistribute,
        'metric-type': ?metricType,
        'name': ?name,
        'numbers': ?numbers,
        'system-id': ?systemId,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/instance/unset` — unset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'in-filter-chain', 'l1.lsp-max-age', 'l1.lsp-max-size', 'l1.lsp-refresh-interval', 'l1.lsp-update-interval', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/instance/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/isis/interface`.
///
/// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
class RoutingIsisInterfaceEndpoint {
  final MikrotikClient _client;
  const RoutingIsisInterfaceEndpoint(this._client);

  /// Lists all records from `/routing/isis/interface`.
  ///
  /// Equivalent to `GET /routing/isis/interface`.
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
      '/routing/isis/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/isis/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/isis/interface', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/routing/isis/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? helloInterval,
    String? instance,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? l1CsnpInterval,
    String? l1HelloDrInterval,
    String? l1HelloInterval,
    String? l1HelloMultiplier,
    String? l1Metric,
    String? l1Passive,
    String? l1Priority,
    String? l1PsnpInterval,
    String? l2CsnpInterval,
    String? l2HelloDrInterval,
    String? l2HelloInterval,
    String? l2HelloMultiplier,
    String? l2Metric,
    String? l2Passive,
    String? l2Priority,
    String? l2PsnpInterval,
    String? numbers,
    String? ptp,

    /// Allowed: 'down', 'init', 'up'
    String? ptp3wayState,

    /// l1|l2[,PtpUsage*]
    /// Allowed: 'l1', 'l2'
    String? ptpUsage,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/isis/interface', itemId, <String, String>{
      'hello-interval': ?helloInterval,
      'instance': ?instance,
      'interface': ?interface$,
      'l1.csnp-interval': ?l1CsnpInterval,
      'l1.hello-dr-interval': ?l1HelloDrInterval,
      'l1.hello-interval': ?l1HelloInterval,
      'l1.hello-multiplier': ?l1HelloMultiplier,
      'l1.metric': ?l1Metric,
      'l1.passive': ?l1Passive,
      'l1.priority': ?l1Priority,
      'l1.psnp-interval': ?l1PsnpInterval,
      'l2.csnp-interval': ?l2CsnpInterval,
      'l2.hello-dr-interval': ?l2HelloDrInterval,
      'l2.hello-interval': ?l2HelloInterval,
      'l2.hello-multiplier': ?l2HelloMultiplier,
      'l2.metric': ?l2Metric,
      'l2.passive': ?l2Passive,
      'l2.priority': ?l2Priority,
      'l2.psnp-interval': ?l2PsnpInterval,
      'numbers': ?numbers,
      'ptp': ?ptp,
      'ptp.3way-state': ?ptp3wayState,
      'ptp.usage': ?ptpUsage,
      ...extra,
    });
  }

  /// Calls `POST /routing/isis/interface/edit` — edit.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'hello-interval', 'instance', 'interface', 'l1.csnp-interval', 'l1.hello-dr-interval', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/interface/find` — find.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/isis/interface/print` — print.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'dynamic', 'hello-interval', 'instance', 'interface', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'dynamic', 'hello-interval', 'instance', 'interface', …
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
      '/routing/isis/interface/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/isis/interface/reset` — reset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> reset({
    String? helloInterval,
    String? instance,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? l1CsnpInterval,
    String? l1HelloDrInterval,
    String? l1HelloInterval,
    String? l1HelloMultiplier,
    String? l1Metric,
    String? l1Passive,
    String? l1Priority,
    String? l1PsnpInterval,
    String? l2CsnpInterval,
    String? l2HelloDrInterval,
    String? l2HelloInterval,
    String? l2HelloMultiplier,
    String? l2Metric,
    String? l2Passive,
    String? l2Priority,
    String? l2PsnpInterval,
    String? numbers,
    String? ptp,

    /// Allowed: 'down', 'init', 'up'
    String? ptp3wayState,

    /// l1|l2[,PtpUsage*]
    /// Allowed: 'l1', 'l2'
    String? ptpUsage,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface/reset',
      params: <String, String>{
        'hello-interval': ?helloInterval,
        'instance': ?instance,
        'interface': ?interface$,
        'l1.csnp-interval': ?l1CsnpInterval,
        'l1.hello-dr-interval': ?l1HelloDrInterval,
        'l1.hello-interval': ?l1HelloInterval,
        'l1.hello-multiplier': ?l1HelloMultiplier,
        'l1.metric': ?l1Metric,
        'l1.passive': ?l1Passive,
        'l1.priority': ?l1Priority,
        'l1.psnp-interval': ?l1PsnpInterval,
        'l2.csnp-interval': ?l2CsnpInterval,
        'l2.hello-dr-interval': ?l2HelloDrInterval,
        'l2.hello-interval': ?l2HelloInterval,
        'l2.hello-multiplier': ?l2HelloMultiplier,
        'l2.metric': ?l2Metric,
        'l2.passive': ?l2Passive,
        'l2.priority': ?l2Priority,
        'l2.psnp-interval': ?l2PsnpInterval,
        'numbers': ?numbers,
        'ptp': ?ptp,
        'ptp.3way-state': ?ptp3wayState,
        'ptp.usage': ?ptpUsage,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/interface/unset` — unset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'hello-interval', 'l1.csnp-interval', 'l1.hello-dr-interval', 'l1.hello-interval', 'l1.hello-multiplier', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/isis/interface-template`.
///
/// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
class RoutingIsisInterfaceTemplateEndpoint {
  final MikrotikClient _client;
  const RoutingIsisInterfaceTemplateEndpoint(this._client);

  /// Lists all records from `/routing/isis/interface-template`.
  ///
  /// Equivalent to `GET /routing/isis/interface-template`.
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
      '/routing/isis/interface-template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/isis/interface-template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/isis/interface-template',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/isis/interface-template`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? bcastL1CsnpInterval,
    String? bcastL1HelloInterval,
    String? bcastL1HelloIntervalDr,
    String? bcastL1HelloMultiplier,
    String? bcastL1Metric,
    String? bcastL1Priority,
    String? bcastL1PsnpInterval,
    String? bcastL2CsnpInterval,
    String? bcastL2HelloInterval,
    String? bcastL2HelloIntervalDr,
    String? bcastL2HelloMultiplier,
    String? bcastL2Metric,
    String? bcastL2Priority,
    String? bcastL2PsnpInterval,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// l1|l2[,Levels*]
    /// Allowed: 'l1', 'l2'
    String? levels,
    String? passive,
    String? placeBefore,
    String? ptp,
    String? ptpHello3way,
    String? ptpHelloInterval,
    String? ptpHelloMultiplier,
    String? ptpL1CsnpInterval,
    String? ptpL1Metric,
    String? ptpL1PsnpInterval,
    String? ptpL2CsnpInterval,
    String? ptpL2Metric,
    String? ptpL2PsnpInterval,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/isis/interface-template', <String, String>{
      'bcast.l1.csnp-interval': ?bcastL1CsnpInterval,
      'bcast.l1.hello-interval': ?bcastL1HelloInterval,
      'bcast.l1.hello-interval-dr': ?bcastL1HelloIntervalDr,
      'bcast.l1.hello-multiplier': ?bcastL1HelloMultiplier,
      'bcast.l1.metric': ?bcastL1Metric,
      'bcast.l1.priority': ?bcastL1Priority,
      'bcast.l1.psnp-interval': ?bcastL1PsnpInterval,
      'bcast.l2.csnp-interval': ?bcastL2CsnpInterval,
      'bcast.l2.hello-interval': ?bcastL2HelloInterval,
      'bcast.l2.hello-interval-dr': ?bcastL2HelloIntervalDr,
      'bcast.l2.hello-multiplier': ?bcastL2HelloMultiplier,
      'bcast.l2.metric': ?bcastL2Metric,
      'bcast.l2.priority': ?bcastL2Priority,
      'bcast.l2.psnp-interval': ?bcastL2PsnpInterval,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'instance': ?instance,
      'interfaces': ?interfaces,
      'levels': ?levels,
      'passive': ?passive,
      'place-before': ?placeBefore,
      'ptp': ?ptp,
      'ptp.hello-3way': ?ptpHello3way,
      'ptp.hello-interval': ?ptpHelloInterval,
      'ptp.hello-multiplier': ?ptpHelloMultiplier,
      'ptp.l1.csnp-interval': ?ptpL1CsnpInterval,
      'ptp.l1.metric': ?ptpL1Metric,
      'ptp.l1.psnp-interval': ?ptpL1PsnpInterval,
      'ptp.l2.csnp-interval': ?ptpL2CsnpInterval,
      'ptp.l2.metric': ?ptpL2Metric,
      'ptp.l2.psnp-interval': ?ptpL2PsnpInterval,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/isis/interface-template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? bcastL1CsnpInterval,
    String? bcastL1HelloInterval,
    String? bcastL1HelloIntervalDr,
    String? bcastL1HelloMultiplier,
    String? bcastL1Metric,
    String? bcastL1Priority,
    String? bcastL1PsnpInterval,
    String? bcastL2CsnpInterval,
    String? bcastL2HelloInterval,
    String? bcastL2HelloIntervalDr,
    String? bcastL2HelloMultiplier,
    String? bcastL2Metric,
    String? bcastL2Priority,
    String? bcastL2PsnpInterval,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// l1|l2[,Levels*]
    /// Allowed: 'l1', 'l2'
    String? levels,
    String? numbers,
    String? passive,
    String? ptp,
    String? ptpHello3way,
    String? ptpHelloInterval,
    String? ptpHelloMultiplier,
    String? ptpL1CsnpInterval,
    String? ptpL1Metric,
    String? ptpL1PsnpInterval,
    String? ptpL2CsnpInterval,
    String? ptpL2Metric,
    String? ptpL2PsnpInterval,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/isis/interface-template', itemId, <String, String>{
          'bcast.l1.csnp-interval': ?bcastL1CsnpInterval,
          'bcast.l1.hello-interval': ?bcastL1HelloInterval,
          'bcast.l1.hello-interval-dr': ?bcastL1HelloIntervalDr,
          'bcast.l1.hello-multiplier': ?bcastL1HelloMultiplier,
          'bcast.l1.metric': ?bcastL1Metric,
          'bcast.l1.priority': ?bcastL1Priority,
          'bcast.l1.psnp-interval': ?bcastL1PsnpInterval,
          'bcast.l2.csnp-interval': ?bcastL2CsnpInterval,
          'bcast.l2.hello-interval': ?bcastL2HelloInterval,
          'bcast.l2.hello-interval-dr': ?bcastL2HelloIntervalDr,
          'bcast.l2.hello-multiplier': ?bcastL2HelloMultiplier,
          'bcast.l2.metric': ?bcastL2Metric,
          'bcast.l2.priority': ?bcastL2Priority,
          'bcast.l2.psnp-interval': ?bcastL2PsnpInterval,
          'comment': ?comment,
          'disabled': ?disabled,
          'instance': ?instance,
          'interfaces': ?interfaces,
          'levels': ?levels,
          'numbers': ?numbers,
          'passive': ?passive,
          'ptp': ?ptp,
          'ptp.hello-3way': ?ptpHello3way,
          'ptp.hello-interval': ?ptpHelloInterval,
          'ptp.hello-multiplier': ?ptpHelloMultiplier,
          'ptp.l1.csnp-interval': ?ptpL1CsnpInterval,
          'ptp.l1.metric': ?ptpL1Metric,
          'ptp.l1.psnp-interval': ?ptpL1PsnpInterval,
          'ptp.l2.csnp-interval': ?ptpL2CsnpInterval,
          'ptp.l2.metric': ?ptpL2Metric,
          'ptp.l2.psnp-interval': ?ptpL2PsnpInterval,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/isis/interface-template`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/isis/interface-template', itemId);
  }

  /// Calls `POST /routing/isis/interface-template/comment` — comment.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/interface-template/disable` — disable.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/isis/interface-template/edit` — edit.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bcast.l1.csnp-interval', 'bcast.l1.hello-interval', 'bcast.l1.hello-interval-dr', 'bcast.l1.hello-multiplier', 'bcast.l1.metric', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/interface-template/enable` — enable.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/isis/interface-template/export` — export.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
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
      '/routing/isis/interface-template/export',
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

  /// Calls `POST /routing/isis/interface-template/find` — find.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/isis/interface-template/move` — move.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/interface-template/print` — print.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'bcast.l1.csnp-interval', 'bcast.l1.hello-interval', 'bcast.l1.hello-interval-dr', 'bcast.l1.hello-multiplier', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bcast.l1.csnp-interval', 'bcast.l1.hello-interval', 'bcast.l1.hello-interval-dr', 'bcast.l1.hello-multiplier', …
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
      '/routing/isis/interface-template/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/isis/interface-template/reset` — reset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> reset({
    String? bcastL1CsnpInterval,
    String? bcastL1HelloInterval,
    String? bcastL1HelloIntervalDr,
    String? bcastL1HelloMultiplier,
    String? bcastL1Metric,
    String? bcastL1Priority,
    String? bcastL1PsnpInterval,
    String? bcastL2CsnpInterval,
    String? bcastL2HelloInterval,
    String? bcastL2HelloIntervalDr,
    String? bcastL2HelloMultiplier,
    String? bcastL2Metric,
    String? bcastL2Priority,
    String? bcastL2PsnpInterval,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// l1|l2[,Levels*]
    /// Allowed: 'l1', 'l2'
    String? levels,
    String? numbers,
    String? passive,
    String? ptp,
    String? ptpHello3way,
    String? ptpHelloInterval,
    String? ptpHelloMultiplier,
    String? ptpL1CsnpInterval,
    String? ptpL1Metric,
    String? ptpL1PsnpInterval,
    String? ptpL2CsnpInterval,
    String? ptpL2Metric,
    String? ptpL2PsnpInterval,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/reset',
      params: <String, String>{
        'bcast.l1.csnp-interval': ?bcastL1CsnpInterval,
        'bcast.l1.hello-interval': ?bcastL1HelloInterval,
        'bcast.l1.hello-interval-dr': ?bcastL1HelloIntervalDr,
        'bcast.l1.hello-multiplier': ?bcastL1HelloMultiplier,
        'bcast.l1.metric': ?bcastL1Metric,
        'bcast.l1.priority': ?bcastL1Priority,
        'bcast.l1.psnp-interval': ?bcastL1PsnpInterval,
        'bcast.l2.csnp-interval': ?bcastL2CsnpInterval,
        'bcast.l2.hello-interval': ?bcastL2HelloInterval,
        'bcast.l2.hello-interval-dr': ?bcastL2HelloIntervalDr,
        'bcast.l2.hello-multiplier': ?bcastL2HelloMultiplier,
        'bcast.l2.metric': ?bcastL2Metric,
        'bcast.l2.priority': ?bcastL2Priority,
        'bcast.l2.psnp-interval': ?bcastL2PsnpInterval,
        'comment': ?comment,
        'disabled': ?disabled,
        'instance': ?instance,
        'interfaces': ?interfaces,
        'levels': ?levels,
        'numbers': ?numbers,
        'passive': ?passive,
        'ptp': ?ptp,
        'ptp.hello-3way': ?ptpHello3way,
        'ptp.hello-interval': ?ptpHelloInterval,
        'ptp.hello-multiplier': ?ptpHelloMultiplier,
        'ptp.l1.csnp-interval': ?ptpL1CsnpInterval,
        'ptp.l1.metric': ?ptpL1Metric,
        'ptp.l1.psnp-interval': ?ptpL1PsnpInterval,
        'ptp.l2.csnp-interval': ?ptpL2CsnpInterval,
        'ptp.l2.metric': ?ptpL2Metric,
        'ptp.l2.psnp-interval': ?ptpL2PsnpInterval,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/interface-template/unset` — unset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'bcast.l1.csnp-interval', 'bcast.l1.hello-interval', 'bcast.l1.hello-interval-dr', 'bcast.l1.hello-multiplier', 'bcast.l1.metric', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/interface-template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/isis/lsp`.
///
/// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
class RoutingIsisLspEndpoint {
  final MikrotikClient _client;
  const RoutingIsisLspEndpoint(this._client);

  /// Lists all records from `/routing/isis/lsp`.
  ///
  /// Equivalent to `GET /routing/isis/lsp`.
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
    return _client.print('/routing/isis/lsp', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/isis/lsp/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/isis/lsp', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/routing/isis/lsp/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? age,

    /// string value
    String? body,
    String? checksum,
    String? instance,

    /// Allowed: 'l1', 'l2'
    String? level,

    /// string value
    String? lspId,
    String? numbers,
    String? sequence,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/isis/lsp', itemId, <String, String>{
      'age': ?age,
      'body': ?body,
      'checksum': ?checksum,
      'instance': ?instance,
      'level': ?level,
      'lsp-id': ?lspId,
      'numbers': ?numbers,
      'sequence': ?sequence,
      ...extra,
    });
  }

  /// Calls `POST /routing/isis/lsp/edit` — edit.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'age', 'body', 'checksum', 'instance', 'level', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/lsp/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/lsp/find` — find.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/lsp/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/isis/lsp/print` — print.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'age', 'body', 'checksum', 'dynamic', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'age', 'body', 'checksum', 'dynamic', …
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
      '/routing/isis/lsp/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/isis/lsp/reset` — reset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> reset({
    String? age,

    /// string value
    String? body,
    String? checksum,
    String? instance,

    /// Allowed: 'l1', 'l2'
    String? level,

    /// string value
    String? lspId,
    String? numbers,
    String? sequence,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/lsp/reset',
      params: <String, String>{
        'age': ?age,
        'body': ?body,
        'checksum': ?checksum,
        'instance': ?instance,
        'level': ?level,
        'lsp-id': ?lspId,
        'numbers': ?numbers,
        'sequence': ?sequence,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/lsp/unset` — unset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'body'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/lsp/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/isis/neighbor`.
///
/// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
class RoutingIsisNeighborEndpoint {
  final MikrotikClient _client;
  const RoutingIsisNeighborEndpoint(this._client);

  /// Lists all records from `/routing/isis/neighbor`.
  ///
  /// Equivalent to `GET /routing/isis/neighbor`.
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
      '/routing/isis/neighbor',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/isis/neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/isis/neighbor', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/routing/isis/neighbor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? instance,

    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Allowed: 'l1', 'l2'
    String? levelType,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? snpa,

    /// string value
    String? srcid,

    /// Allowed: 'init', 'up'
    String? state,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/isis/neighbor', itemId, <String, String>{
      'instance': ?instance,
      'interface': ?interface$,
      'level-type': ?levelType,
      'numbers': ?numbers,
      'snpa': ?snpa,
      'srcid': ?srcid,
      'state': ?state,
      ...extra,
    });
  }

  /// Calls `POST /routing/isis/neighbor/edit` — edit.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'instance', 'interface', 'level-type', 'snpa', 'srcid', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/neighbor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/isis/neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'dynamic', 'instance', 'interface', 'level-type', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'dynamic', 'instance', 'interface', 'level-type', …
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
      '/routing/isis/neighbor/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/isis/neighbor/reset` — reset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> reset({
    String? instance,

    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Allowed: 'l1', 'l2'
    String? levelType,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? snpa,

    /// string value
    String? srcid,

    /// Allowed: 'init', 'up'
    String? state,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/neighbor/reset',
      params: <String, String>{
        'instance': ?instance,
        'interface': ?interface$,
        'level-type': ?levelType,
        'numbers': ?numbers,
        'snpa': ?snpa,
        'srcid': ?srcid,
        'state': ?state,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/isis/neighbor/unset` — unset.
  ///
  /// See: [RouterOS Manual — IS-IS](https://help.mikrotik.com/docs/spaces/ROS/pages/201523543/IS-IS)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'state'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/isis/neighbor/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/nexthop`.
///
/// See: [RouterOS Manual — /routing/nexthop](https://help.mikrotik.com/docs/spaces/ROS/pages/331612238/%2Frouting%2Fnexthop)
class RoutingNexthopEndpoint {
  final MikrotikClient _client;
  const RoutingNexthopEndpoint(this._client);

  /// Lists all records from `/routing/nexthop`.
  ///
  /// Equivalent to `GET /routing/nexthop`.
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
    return _client.print('/routing/nexthop', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/nexthop/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/nexthop', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/nexthop/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/nexthop](https://help.mikrotik.com/docs/spaces/ROS/pages/331612238/%2Frouting%2Fnexthop)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/nexthop/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/nexthop/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/nexthop](https://help.mikrotik.com/docs/spaces/ROS/pages/331612238/%2Frouting%2Fnexthop)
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

    /// Allowed: 'about', 'address', 'afi', 'bgp-vpn', 'check-gateway', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'afi', 'bgp-vpn', 'check-gateway', …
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
      '/routing/nexthop/print',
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

  /// Calls `POST /routing/nexthop/unset` — unset.
  ///
  /// See: [RouterOS Manual — /routing/nexthop](https://help.mikrotik.com/docs/spaces/ROS/pages/331612238/%2Frouting%2Fnexthop)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'afi'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/nexthop/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/nexthop/dump-dot`.
class RoutingNexthopDumpDotEndpoint {
  final MikrotikClient _client;
  const RoutingNexthopDumpDotEndpoint(this._client);
}

/// Typed endpoints for `/routing/ospf`.
///
/// See: [RouterOS Manual — /routing/ospf](https://help.mikrotik.com/docs/spaces/ROS/pages/331612216/%2Frouting%2Fospf)
class RoutingOspfEndpoint {
  final MikrotikClient _client;
  const RoutingOspfEndpoint(this._client);

  /// Calls `POST /routing/ospf/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/ospf](https://help.mikrotik.com/docs/spaces/ROS/pages/331612216/%2Frouting%2Fospf)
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
      '/routing/ospf/export',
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

/// Typed endpoints for `/routing/ospf/area`.
class RoutingOspfAreaEndpoint {
  final MikrotikClient _client;
  const RoutingOspfAreaEndpoint(this._client);

  /// Lists all records from `/routing/ospf/area`.
  ///
  /// Equivalent to `GET /routing/ospf/area`.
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
    return _client.print('/routing/ospf/area', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/ospf/area/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/ospf/area', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/ospf/area`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// A.B.C.D    (IP address)
    String? areaId,

    /// string value
    String? comment,
    String? copyFrom,
    String? defaultCost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// string value
    String? name,
    String? noSummaries,

    /// Allowed: 'candidate', 'no', 'yes'
    String? nssaTranslator,

    /// Allowed: 'default', 'nssa', 'stub'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/ospf/area', <String, String>{
      'area-id': ?areaId,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'default-cost': ?defaultCost,
      'disabled': ?disabled,
      'instance': ?instance,
      'name': ?name,
      'no-summaries': ?noSummaries,
      'nssa-translator': ?nssaTranslator,
      'type': ?type,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/ospf/area/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// A.B.C.D    (IP address)
    String? areaId,

    /// string value
    String? comment,
    String? defaultCost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// string value
    String? name,
    String? noSummaries,

    /// Allowed: 'candidate', 'no', 'yes'
    String? nssaTranslator,
    String? numbers,

    /// Allowed: 'default', 'nssa', 'stub'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/ospf/area', itemId, <String, String>{
      'area-id': ?areaId,
      'comment': ?comment,
      'default-cost': ?defaultCost,
      'disabled': ?disabled,
      'instance': ?instance,
      'name': ?name,
      'no-summaries': ?noSummaries,
      'nssa-translator': ?nssaTranslator,
      'numbers': ?numbers,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/ospf/area`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/ospf/area', itemId);
  }

  /// Calls `POST /routing/ospf/area/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/area/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/area/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'area-id', 'comment', 'default-cost', 'instance', 'name', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/area/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/area/export` — export.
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
      '/routing/ospf/area/export',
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

  /// Calls `POST /routing/ospf/area/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/area/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'area-id', 'comment', 'default-cost', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'area-id', 'comment', 'default-cost', 'disabled', …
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
      '/routing/ospf/area/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/ospf/area/reset` — reset.
  Future<RosResponse> reset({
    /// A.B.C.D    (IP address)
    String? areaId,

    /// string value
    String? comment,
    String? defaultCost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// string value
    String? name,
    String? noSummaries,

    /// Allowed: 'candidate', 'no', 'yes'
    String? nssaTranslator,
    String? numbers,

    /// Allowed: 'default', 'nssa', 'stub'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/reset',
      params: <String, String>{
        'area-id': ?areaId,
        'comment': ?comment,
        'default-cost': ?defaultCost,
        'disabled': ?disabled,
        'instance': ?instance,
        'name': ?name,
        'no-summaries': ?noSummaries,
        'nssa-translator': ?nssaTranslator,
        'numbers': ?numbers,
        'type': ?type,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/area/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'default-cost', 'no-summaries', 'nssa-translator'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/ospf/area/range`.
///
/// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
class RoutingOspfAreaRangeEndpoint {
  final MikrotikClient _client;
  const RoutingOspfAreaRangeEndpoint(this._client);

  /// Lists all records from `/routing/ospf/area/range`.
  ///
  /// Equivalent to `GET /routing/ospf/area/range`.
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
      '/routing/ospf/area/range',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/ospf/area/range/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/ospf/area/range', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/ospf/area/range`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'yes'
    String? advertise,
    String? area,

    /// string value
    String? comment,
    String? copyFrom,
    String? cost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? prefix,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/ospf/area/range', <String, String>{
      'advertise': ?advertise,
      'area': ?area,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'cost': ?cost,
      'disabled': ?disabled,
      'prefix': ?prefix,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/ospf/area/range/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? advertise,
    String? area,

    /// string value
    String? comment,
    String? cost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    String? prefix,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/ospf/area/range', itemId, <String, String>{
      'advertise': ?advertise,
      'area': ?area,
      'comment': ?comment,
      'cost': ?cost,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'prefix': ?prefix,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/ospf/area/range`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/ospf/area/range', itemId);
  }

  /// Calls `POST /routing/ospf/area/range/comment` — comment.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/range/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/area/range/disable` — disable.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/range/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/area/range/edit` — edit.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'advertise', 'area', 'comment', 'cost', 'prefix'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/range/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/area/range/enable` — enable.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/range/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/area/range/export` — export.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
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
      '/routing/ospf/area/range/export',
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

  /// Calls `POST /routing/ospf/area/range/find` — find.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/range/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/area/range/print` — print.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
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

    /// Allowed: 'about', 'advertise', 'area', 'comment', 'cost', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'advertise', 'area', 'comment', 'cost', …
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
      '/routing/ospf/area/range/print',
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

  /// Calls `POST /routing/ospf/area/range/reset` — reset.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? advertise,
    String? area,

    /// string value
    String? comment,
    String? cost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    String? prefix,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/range/reset',
      params: <String, String>{
        'advertise': ?advertise,
        'area': ?area,
        'comment': ?comment,
        'cost': ?cost,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'prefix': ?prefix,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/area/range/unset` — unset.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'cost'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/area/range/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/ospf/instance`.
class RoutingOspfInstanceEndpoint {
  final MikrotikClient _client;
  const RoutingOspfInstanceEndpoint(this._client);

  /// Lists all records from `/routing/ospf/instance`.
  ///
  /// Equivalent to `GET /routing/ospf/instance`.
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
      '/routing/ospf/instance',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/ospf/instance/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/ospf/instance', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/ospf/instance`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? domainId,
    String? domainTag,
    String? inFilterChain,
    String? mplsTeAddress,

    /// A.B.C.D    (IP address)
    String? mplsTeArea,

    /// string value
    String? name,

    /// Allowed: 'always', 'if-installed', 'never'
    String? originateDefault,
    String? outFilterChain,
    String? outFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? redistribute,

    /// A.B.C.D    (IP address)
    /// Allowed: 'main'
    String? routerId,

    /// Allowed: 'main'
    String? routingTable,

    /// Allowed: 'no', 'yes'
    String? useDn,

    /// Allowed: '2', '3'
    String? version,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/ospf/instance', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'domain-id': ?domainId,
      'domain-tag': ?domainTag,
      'in-filter-chain': ?inFilterChain,
      'mpls-te-address': ?mplsTeAddress,
      'mpls-te-area': ?mplsTeArea,
      'name': ?name,
      'originate-default': ?originateDefault,
      'out-filter-chain': ?outFilterChain,
      'out-filter-select': ?outFilterSelect,
      'redistribute': ?redistribute,
      'router-id': ?routerId,
      'routing-table': ?routingTable,
      'use-dn': ?useDn,
      'version': ?version,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/ospf/instance/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? domainId,
    String? domainTag,
    String? inFilterChain,
    String? mplsTeAddress,

    /// A.B.C.D    (IP address)
    String? mplsTeArea,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'always', 'if-installed', 'never'
    String? originateDefault,
    String? outFilterChain,
    String? outFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? redistribute,

    /// A.B.C.D    (IP address)
    /// Allowed: 'main'
    String? routerId,

    /// Allowed: 'main'
    String? routingTable,

    /// Allowed: 'no', 'yes'
    String? useDn,

    /// Allowed: '2', '3'
    String? version,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/ospf/instance', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'domain-id': ?domainId,
      'domain-tag': ?domainTag,
      'in-filter-chain': ?inFilterChain,
      'mpls-te-address': ?mplsTeAddress,
      'mpls-te-area': ?mplsTeArea,
      'name': ?name,
      'numbers': ?numbers,
      'originate-default': ?originateDefault,
      'out-filter-chain': ?outFilterChain,
      'out-filter-select': ?outFilterSelect,
      'redistribute': ?redistribute,
      'router-id': ?routerId,
      'routing-table': ?routingTable,
      'use-dn': ?useDn,
      'version': ?version,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/ospf/instance`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/ospf/instance', itemId);
  }

  /// Calls `POST /routing/ospf/instance/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/instance/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/instance/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/instance/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/instance/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'domain-id', 'domain-tag', 'in-filter-chain', 'mpls-te-address', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/instance/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/instance/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/instance/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/instance/export` — export.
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
      '/routing/ospf/instance/export',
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

  /// Calls `POST /routing/ospf/instance/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/instance/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/instance/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'domain-id', 'domain-tag', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'domain-id', 'domain-tag', …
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
      '/routing/ospf/instance/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/ospf/instance/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? domainId,
    String? domainTag,
    String? inFilterChain,
    String? mplsTeAddress,

    /// A.B.C.D    (IP address)
    String? mplsTeArea,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'always', 'if-installed', 'never'
    String? originateDefault,
    String? outFilterChain,
    String? outFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? redistribute,

    /// A.B.C.D    (IP address)
    /// Allowed: 'main'
    String? routerId,

    /// Allowed: 'main'
    String? routingTable,

    /// Allowed: 'no', 'yes'
    String? useDn,

    /// Allowed: '2', '3'
    String? version,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/instance/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'domain-id': ?domainId,
        'domain-tag': ?domainTag,
        'in-filter-chain': ?inFilterChain,
        'mpls-te-address': ?mplsTeAddress,
        'mpls-te-area': ?mplsTeArea,
        'name': ?name,
        'numbers': ?numbers,
        'originate-default': ?originateDefault,
        'out-filter-chain': ?outFilterChain,
        'out-filter-select': ?outFilterSelect,
        'redistribute': ?redistribute,
        'router-id': ?routerId,
        'routing-table': ?routingTable,
        'use-dn': ?useDn,
        'version': ?version,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/instance/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'domain-id', 'domain-tag', 'in-filter-chain', 'mpls-te-address', 'mpls-te-area', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/instance/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/ospf/interface`.
class RoutingOspfInterfaceEndpoint {
  final MikrotikClient _client;
  const RoutingOspfInterfaceEndpoint(this._client);

  /// Lists all records from `/routing/ospf/interface`.
  ///
  /// Equivalent to `GET /routing/ospf/interface`.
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
      '/routing/ospf/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/ospf/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/ospf/interface', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/ospf/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? area,

    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512', …
    String? auth,
    String? authId,

    /// string value
    String? authKey,
    String? copyFrom,
    String? cost,

    /// 1s..18h12m15s    (time interval)
    String? deadInterval,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 1s..18h12m15s    (time interval)
    String? helloInterval,
    String? instanceId,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? passive,
    String? priority,

    /// 1s..18h12m15s    (time interval)
    String? retransmitInterval,

    /// 1s..18h12m15s    (time interval)
    String? transmitDelay,

    /// Allowed: 'broadcast', 'nbma', 'ptmp', 'ptp', 'ptp-unnumbered', …
    String? type,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// A.B.C.D    (IP address)
    String? vlinkNeighborId,
    String? vlinkTransitArea,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/ospf/interface', <String, String>{
      'address': ?address,
      'area': ?area,
      'auth': ?auth,
      'auth-id': ?authId,
      'auth-key': ?authKey,
      'copy-from': ?copyFrom,
      'cost': ?cost,
      'dead-interval': ?deadInterval,
      'disabled': ?disabled,
      'hello-interval': ?helloInterval,
      'instance-id': ?instanceId,
      'interface': ?interface$,
      'passive': ?passive,
      'priority': ?priority,
      'retransmit-interval': ?retransmitInterval,
      'transmit-delay': ?transmitDelay,
      'type': ?type,
      'use-bfd': ?useBfd,
      'vlink-neighbor-id': ?vlinkNeighborId,
      'vlink-transit-area': ?vlinkTransitArea,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/ospf/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ether1', 'lo'
    String? address,
    String? area,

    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512', …
    String? auth,
    String? authId,

    /// string value
    String? authKey,
    String? cost,

    /// 1s..18h12m15s    (time interval)
    String? deadInterval,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 1s..18h12m15s    (time interval)
    String? helloInterval,
    String? instanceId,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,
    String? passive,
    String? priority,

    /// 1s..18h12m15s    (time interval)
    String? retransmitInterval,

    /// 1s..18h12m15s    (time interval)
    String? transmitDelay,

    /// Allowed: 'broadcast', 'nbma', 'ptmp', 'ptp', 'ptp-unnumbered', …
    String? type,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// A.B.C.D    (IP address)
    String? vlinkNeighborId,
    String? vlinkTransitArea,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/ospf/interface', itemId, <String, String>{
      'address': ?address,
      'area': ?area,
      'auth': ?auth,
      'auth-id': ?authId,
      'auth-key': ?authKey,
      'cost': ?cost,
      'dead-interval': ?deadInterval,
      'disabled': ?disabled,
      'hello-interval': ?helloInterval,
      'instance-id': ?instanceId,
      'interface': ?interface$,
      'numbers': ?numbers,
      'passive': ?passive,
      'priority': ?priority,
      'retransmit-interval': ?retransmitInterval,
      'transmit-delay': ?transmitDelay,
      'type': ?type,
      'use-bfd': ?useBfd,
      'vlink-neighbor-id': ?vlinkNeighborId,
      'vlink-transit-area': ?vlinkTransitArea,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/ospf/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/ospf/interface', itemId);
  }

  /// Calls `POST /routing/ospf/interface/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/interface/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'area', 'auth', 'auth-id', 'auth-key', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/interface/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/interface/export` — export.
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
      '/routing/ospf/interface/export',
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

  /// Calls `POST /routing/ospf/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/interface/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'area', 'auth', 'auth-id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'area', 'auth', 'auth-id', …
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
      '/routing/ospf/interface/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/ospf/interface/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? area,

    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512', …
    String? auth,
    String? authId,

    /// string value
    String? authKey,
    String? cost,

    /// 1s..18h12m15s    (time interval)
    String? deadInterval,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 1s..18h12m15s    (time interval)
    String? helloInterval,
    String? instanceId,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,
    String? passive,
    String? priority,

    /// 1s..18h12m15s    (time interval)
    String? retransmitInterval,

    /// 1s..18h12m15s    (time interval)
    String? transmitDelay,

    /// Allowed: 'broadcast', 'nbma', 'ptmp', 'ptp', 'ptp-unnumbered', …
    String? type,

    /// Allowed: 'no', 'yes'
    String? useBfd,

    /// A.B.C.D    (IP address)
    String? vlinkNeighborId,
    String? vlinkTransitArea,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface/reset',
      params: <String, String>{
        'address': ?address,
        'area': ?area,
        'auth': ?auth,
        'auth-id': ?authId,
        'auth-key': ?authKey,
        'cost': ?cost,
        'dead-interval': ?deadInterval,
        'disabled': ?disabled,
        'hello-interval': ?helloInterval,
        'instance-id': ?instanceId,
        'interface': ?interface$,
        'numbers': ?numbers,
        'passive': ?passive,
        'priority': ?priority,
        'retransmit-interval': ?retransmitInterval,
        'transmit-delay': ?transmitDelay,
        'type': ?type,
        'use-bfd': ?useBfd,
        'vlink-neighbor-id': ?vlinkNeighborId,
        'vlink-transit-area': ?vlinkTransitArea,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/interface/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'address', 'auth', 'auth-id', 'auth-key', 'instance-id', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/ospf/interface-template`.
class RoutingOspfInterfaceTemplateEndpoint {
  final MikrotikClient _client;
  const RoutingOspfInterfaceTemplateEndpoint(this._client);

  /// Lists all records from `/routing/ospf/interface-template`.
  ///
  /// Equivalent to `GET /routing/ospf/interface-template`.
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
      '/routing/ospf/interface-template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/ospf/interface-template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/ospf/interface-template',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/ospf/interface-template`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? area,

    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512', …
    String? auth,
    String? authId,

    /// string value
    String? authKey,

    /// string value
    String? comment,
    String? copyFrom,
    String? cost,

    /// 1s..18h12m15s    (time interval)
    String? deadInterval,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 1s..18h12m15s    (time interval)
    String? helloInterval,
    String? instanceId,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? networks,
    String? passive,
    String? placeBefore,
    String? prefixList,
    String? priority,

    /// 1s..18h12m15s    (time interval)
    String? retransmitInterval,

    /// 1s..18h12m15s    (time interval)
    String? transmitDelay,

    /// Allowed: 'broadcast', 'nbma', 'ptmp', 'ptmp-broadcast', 'ptp', …
    String? type,

    /// Allowed: 'no', 'yes'
    String? useBfd,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/ospf/interface-template', <String, String>{
      'area': ?area,
      'auth': ?auth,
      'auth-id': ?authId,
      'auth-key': ?authKey,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'cost': ?cost,
      'dead-interval': ?deadInterval,
      'disabled': ?disabled,
      'hello-interval': ?helloInterval,
      'instance-id': ?instanceId,
      'interfaces': ?interfaces,
      'networks': ?networks,
      'passive': ?passive,
      'place-before': ?placeBefore,
      'prefix-list': ?prefixList,
      'priority': ?priority,
      'retransmit-interval': ?retransmitInterval,
      'transmit-delay': ?transmitDelay,
      'type': ?type,
      'use-bfd': ?useBfd,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/ospf/interface-template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? area,

    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512', …
    String? auth,
    String? authId,

    /// string value
    String? authKey,

    /// string value
    String? comment,
    String? cost,

    /// 1s..18h12m15s    (time interval)
    String? deadInterval,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 1s..18h12m15s    (time interval)
    String? helloInterval,
    String? instanceId,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? networks,
    String? numbers,
    String? passive,
    String? prefixList,
    String? priority,

    /// 1s..18h12m15s    (time interval)
    String? retransmitInterval,

    /// 1s..18h12m15s    (time interval)
    String? transmitDelay,

    /// Allowed: 'broadcast', 'nbma', 'ptmp', 'ptmp-broadcast', 'ptp', …
    String? type,

    /// Allowed: 'no', 'yes'
    String? useBfd,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/ospf/interface-template', itemId, <String, String>{
          'area': ?area,
          'auth': ?auth,
          'auth-id': ?authId,
          'auth-key': ?authKey,
          'comment': ?comment,
          'cost': ?cost,
          'dead-interval': ?deadInterval,
          'disabled': ?disabled,
          'hello-interval': ?helloInterval,
          'instance-id': ?instanceId,
          'interfaces': ?interfaces,
          'networks': ?networks,
          'numbers': ?numbers,
          'passive': ?passive,
          'prefix-list': ?prefixList,
          'priority': ?priority,
          'retransmit-interval': ?retransmitInterval,
          'transmit-delay': ?transmitDelay,
          'type': ?type,
          'use-bfd': ?useBfd,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/ospf/interface-template`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/ospf/interface-template', itemId);
  }

  /// Calls `POST /routing/ospf/interface-template/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/interface-template/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/interface-template/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'area', 'auth', 'auth-id', 'auth-key', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/interface-template/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/interface-template/export` — export.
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
      '/routing/ospf/interface-template/export',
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

  /// Calls `POST /routing/ospf/interface-template/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/interface-template/move` — move.
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/interface-template/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'area', 'auth', 'auth-id', 'auth-key', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'area', 'auth', 'auth-id', 'auth-key', …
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
      '/routing/ospf/interface-template/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/ospf/interface-template/reset` — reset.
  Future<RosResponse> reset({
    String? area,

    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512', …
    String? auth,
    String? authId,

    /// string value
    String? authKey,

    /// string value
    String? comment,
    String? cost,

    /// 1s..18h12m15s    (time interval)
    String? deadInterval,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// 1s..18h12m15s    (time interval)
    String? helloInterval,
    String? instanceId,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? networks,
    String? numbers,
    String? passive,
    String? prefixList,
    String? priority,

    /// 1s..18h12m15s    (time interval)
    String? retransmitInterval,

    /// 1s..18h12m15s    (time interval)
    String? transmitDelay,

    /// Allowed: 'broadcast', 'nbma', 'ptmp', 'ptmp-broadcast', 'ptp', …
    String? type,

    /// Allowed: 'no', 'yes'
    String? useBfd,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/reset',
      params: <String, String>{
        'area': ?area,
        'auth': ?auth,
        'auth-id': ?authId,
        'auth-key': ?authKey,
        'comment': ?comment,
        'cost': ?cost,
        'dead-interval': ?deadInterval,
        'disabled': ?disabled,
        'hello-interval': ?helloInterval,
        'instance-id': ?instanceId,
        'interfaces': ?interfaces,
        'networks': ?networks,
        'numbers': ?numbers,
        'passive': ?passive,
        'prefix-list': ?prefixList,
        'priority': ?priority,
        'retransmit-interval': ?retransmitInterval,
        'transmit-delay': ?transmitDelay,
        'type': ?type,
        'use-bfd': ?useBfd,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/interface-template/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'auth', 'auth-id', 'auth-key', 'interfaces', 'networks', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/interface-template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/ospf/lsa`.
///
/// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
class RoutingOspfLsaEndpoint {
  final MikrotikClient _client;
  const RoutingOspfLsaEndpoint(this._client);

  /// Lists all records from `/routing/ospf/lsa`.
  ///
  /// Equivalent to `GET /routing/ospf/lsa`.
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
    return _client.print('/routing/ospf/lsa', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/ospf/lsa/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/ospf/lsa', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/ospf/lsa/find` — find.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/lsa/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/lsa/print` — print.
  ///
  /// See: [RouterOS Manual — OSPF](https://help.mikrotik.com/docs/spaces/ROS/pages/9863229/OSPF)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'age', 'area', 'body', 'checksum', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'age', 'area', 'body', 'checksum', …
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
      '/routing/ospf/lsa/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/ospf/neighbor`.
///
/// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
class RoutingOspfNeighborEndpoint {
  final MikrotikClient _client;
  const RoutingOspfNeighborEndpoint(this._client);

  /// Lists all records from `/routing/ospf/neighbor`.
  ///
  /// Equivalent to `GET /routing/ospf/neighbor`.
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
      '/routing/ospf/neighbor',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/ospf/neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/ospf/neighbor', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/routing/ospf/neighbor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/ospf/neighbor', itemId, <String, String>{
      'comment': ?comment,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /routing/ospf/neighbor/comment` — comment.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/neighbor/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/neighbor/edit` — edit.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/neighbor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'adjacency', 'area', 'bdr', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'adjacency', 'area', 'bdr', …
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
      '/routing/ospf/neighbor/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/ospf/neighbor/reset` — reset.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/neighbor/reset',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/ospf/static-neighbor`.
///
/// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
class RoutingOspfStaticNeighborEndpoint {
  final MikrotikClient _client;
  const RoutingOspfStaticNeighborEndpoint(this._client);

  /// Lists all records from `/routing/ospf/static-neighbor`.
  ///
  /// Equivalent to `GET /routing/ospf/static-neighbor`.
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
      '/routing/ospf/static-neighbor',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/ospf/static-neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/ospf/static-neighbor',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/ospf/static-neighbor`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// The highest IP address configured on a discovered device
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? area,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instanceId,

    /// time interval
    String? pollInterval,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/ospf/static-neighbor', <String, String>{
      'address': ?address,
      'area': ?area,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'instance-id': ?instanceId,
      'poll-interval': ?pollInterval,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/ospf/static-neighbor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// The highest IP address configured on a discovered device
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? area,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instanceId,
    String? numbers,

    /// time interval
    String? pollInterval,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/ospf/static-neighbor', itemId, <String, String>{
          'address': ?address,
          'area': ?area,
          'comment': ?comment,
          'disabled': ?disabled,
          'instance-id': ?instanceId,
          'numbers': ?numbers,
          'poll-interval': ?pollInterval,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/ospf/static-neighbor`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/ospf/static-neighbor', itemId);
  }

  /// Calls `POST /routing/ospf/static-neighbor/comment` — comment.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/static-neighbor/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/static-neighbor/disable` — disable.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/static-neighbor/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/static-neighbor/edit` — edit.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'area', 'comment', 'instance-id', 'poll-interval'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/static-neighbor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/ospf/static-neighbor/enable` — enable.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/static-neighbor/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/static-neighbor/export` — export.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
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
      '/routing/ospf/static-neighbor/export',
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

  /// Calls `POST /routing/ospf/static-neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/static-neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/ospf/static-neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'area', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'area', 'comment', 'disabled', …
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
      '/routing/ospf/static-neighbor/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/ospf/static-neighbor/reset` — reset.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> reset({
    /// The highest IP address configured on a discovered device
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? area,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instanceId,
    String? numbers,

    /// time interval
    String? pollInterval,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/ospf/static-neighbor/reset',
      params: <String, String>{
        'address': ?address,
        'area': ?area,
        'comment': ?comment,
        'disabled': ?disabled,
        'instance-id': ?instanceId,
        'numbers': ?numbers,
        'poll-interval': ?pollInterval,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm`.
class RoutingPimsmEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmEndpoint(this._client);

  /// Calls `POST /routing/pimsm/export` — export.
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
      '/routing/pimsm/export',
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

/// Typed endpoints for `/routing/pimsm/bsr`.
class RoutingPimsmBsrEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmBsrEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/bsr`.
  ///
  /// Equivalent to `GET /routing/pimsm/bsr`.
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
    return _client.print('/routing/pimsm/bsr', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/bsr/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/bsr', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/pimsm/bsr/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'dynamic', 'hash-mask-length', 'instance', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'dynamic', 'hash-mask-length', 'instance', …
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
      '/routing/pimsm/bsr/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/pimsm/bsr/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'scope4', 'scope6'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/bsr/candidate`.
class RoutingPimsmBsrCandidateEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmBsrCandidateEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/bsr/candidate`.
  ///
  /// Equivalent to `GET /routing/pimsm/bsr/candidate`.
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
      '/routing/pimsm/bsr/candidate',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/bsr/candidate/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/pimsm/bsr/candidate',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/pimsm/bsr/candidate`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? hashmaskLength,
    String? instance,
    String? priority,
    String? scope4,
    String? scope6,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/pimsm/bsr/candidate', <String, String>{
      'address': ?address,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'hashmask-length': ?hashmaskLength,
      'instance': ?instance,
      'priority': ?priority,
      'scope4': ?scope4,
      'scope6': ?scope6,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/pimsm/bsr/candidate/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ether1', 'lo'
    String? address,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? hashmaskLength,
    String? instance,
    String? numbers,
    String? priority,
    String? scope4,
    String? scope6,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/pimsm/bsr/candidate', itemId, <String, String>{
      'address': ?address,
      'disabled': ?disabled,
      'hashmask-length': ?hashmaskLength,
      'instance': ?instance,
      'numbers': ?numbers,
      'priority': ?priority,
      'scope4': ?scope4,
      'scope6': ?scope6,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/pimsm/bsr/candidate`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/pimsm/bsr/candidate', itemId);
  }

  /// Calls `POST /routing/pimsm/bsr/candidate/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/candidate/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/candidate/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'hashmask-length', 'instance', 'priority', 'scope4', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/candidate/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/bsr/candidate/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/candidate/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/candidate/export` — export.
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
      '/routing/pimsm/bsr/candidate/export',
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

  /// Calls `POST /routing/pimsm/bsr/candidate/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/candidate/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/candidate/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'disabled', 'hashmask-length', 'inactive', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'disabled', 'hashmask-length', 'inactive', …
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
      '/routing/pimsm/bsr/candidate/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/pimsm/bsr/candidate/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'ether1', 'lo'
    String? address,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? hashmaskLength,
    String? instance,
    String? numbers,
    String? priority,
    String? scope4,
    String? scope6,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/candidate/reset',
      params: <String, String>{
        'address': ?address,
        'disabled': ?disabled,
        'hashmask-length': ?hashmaskLength,
        'instance': ?instance,
        'numbers': ?numbers,
        'priority': ?priority,
        'scope4': ?scope4,
        'scope6': ?scope6,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/bsr/candidate/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'scope4', 'scope6'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/candidate/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/bsr/rp-candidate`.
class RoutingPimsmBsrRpCandidateEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmBsrRpCandidateEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/bsr/rp-candidate`.
  ///
  /// Equivalent to `GET /routing/pimsm/bsr/rp-candidate`.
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
      '/routing/pimsm/bsr/rp-candidate',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/bsr/rp-candidate/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/pimsm/bsr/rp-candidate',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/pimsm/bsr/rp-candidate`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? group,
    String? holdtime,
    String? instance,
    String? priority,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/pimsm/bsr/rp-candidate', <String, String>{
      'address': ?address,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'group': ?group,
      'holdtime': ?holdtime,
      'instance': ?instance,
      'priority': ?priority,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/pimsm/bsr/rp-candidate/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ether1', 'lo'
    String? address,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? group,
    String? holdtime,
    String? instance,
    String? numbers,
    String? priority,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/pimsm/bsr/rp-candidate', itemId, <String, String>{
          'address': ?address,
          'disabled': ?disabled,
          'group': ?group,
          'holdtime': ?holdtime,
          'instance': ?instance,
          'numbers': ?numbers,
          'priority': ?priority,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/pimsm/bsr/rp-candidate`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/pimsm/bsr/rp-candidate', itemId);
  }

  /// Calls `POST /routing/pimsm/bsr/rp-candidate/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/rp-candidate/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/rp-candidate/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'group', 'holdtime', 'instance', 'priority'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/rp-candidate/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/bsr/rp-candidate/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/rp-candidate/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/rp-candidate/export` — export.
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
      '/routing/pimsm/bsr/rp-candidate/export',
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

  /// Calls `POST /routing/pimsm/bsr/rp-candidate/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/rp-candidate/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/rp-candidate/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'disabled', 'group', 'holdtime', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'disabled', 'group', 'holdtime', …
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
      '/routing/pimsm/bsr/rp-candidate/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/pimsm/bsr/rp-candidate/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'ether1', 'lo'
    String? address,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? group,
    String? holdtime,
    String? instance,
    String? numbers,
    String? priority,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/rp-candidate/reset',
      params: <String, String>{
        'address': ?address,
        'disabled': ?disabled,
        'group': ?group,
        'holdtime': ?holdtime,
        'instance': ?instance,
        'numbers': ?numbers,
        'priority': ?priority,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/bsr/rp-set`.
class RoutingPimsmBsrRpSetEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmBsrRpSetEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/bsr/rp-set`.
  ///
  /// Equivalent to `GET /routing/pimsm/bsr/rp-set`.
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
      '/routing/pimsm/bsr/rp-set',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/bsr/rp-set/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/bsr/rp-set', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/pimsm/bsr/rp-set/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/bsr/rp-set/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/bsr/rp-set/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'group', 'instance', 'rp.address', 'rp.priority', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'group', 'instance', 'rp.address', 'rp.priority', …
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
      '/routing/pimsm/bsr/rp-set/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/pimsm/igmp-interface-template`.
///
/// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
class RoutingPimsmIgmpInterfaceTemplateEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmIgmpInterfaceTemplateEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/igmp-interface-template`.
  ///
  /// Equivalent to `GET /routing/pimsm/igmp-interface-template`.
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
      '/routing/pimsm/igmp-interface-template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/igmp-interface-template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/pimsm/igmp-interface-template',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/routing/pimsm/igmp-interface-template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set(
      '/routing/pimsm/igmp-interface-template',
      itemId,
      <String, String>{
        'instance': ?instance,
        'interfaces': ?interfaces,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/igmp-interface-template/edit` — edit.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'instance', 'interfaces'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/igmp-interface-template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/igmp-interface-template/find` — find.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/igmp-interface-template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/igmp-interface-template/print` — print.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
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

    /// Allowed: 'about', 'instance', 'interfaces'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'instance', 'interfaces'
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
      '/routing/pimsm/igmp-interface-template/print',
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

  /// Calls `POST /routing/pimsm/igmp-interface-template/reset` — reset.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> reset({
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/igmp-interface-template/reset',
      params: <String, String>{
        'instance': ?instance,
        'interfaces': ?interfaces,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/igmp-interface-template/unset` — unset.
  ///
  /// See: [RouterOS Manual — IGMP Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/128221386/IGMP%2BProxy)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'interfaces'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/igmp-interface-template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/instance`.
class RoutingPimsmInstanceEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmInstanceEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/instance`.
  ///
  /// Equivalent to `GET /routing/pimsm/instance`.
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
      '/routing/pimsm/instance',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/instance/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/instance', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/pimsm/instance`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// Allowed: 'no', 'yes'
    String? bsmForwardBack,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? crpAdvertiseContained,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? name,
    String? rpHashMaskLength,

    /// Allowed: 'no', 'yes'
    String? rpStaticOverride,
    String? ssmRange,

    /// Allowed: 'no', 'yes'
    String? switchToSpt,
    String? switchToSptBytes,

    /// time interval
    String? switchToSptInterval,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/pimsm/instance', <String, String>{
      'afi': ?afi,
      'bsm-forward-back': ?bsmForwardBack,
      'copy-from': ?copyFrom,
      'crp-advertise-contained': ?crpAdvertiseContained,
      'disabled': ?disabled,
      'name': ?name,
      'rp-hash-mask-length': ?rpHashMaskLength,
      'rp-static-override': ?rpStaticOverride,
      'ssm-range': ?ssmRange,
      'switch-to-spt': ?switchToSpt,
      'switch-to-spt-bytes': ?switchToSptBytes,
      'switch-to-spt-interval': ?switchToSptInterval,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/pimsm/instance/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// Allowed: 'no', 'yes'
    String? bsmForwardBack,

    /// Allowed: 'no', 'yes'
    String? crpAdvertiseContained,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? name,
    String? numbers,
    String? rpHashMaskLength,

    /// Allowed: 'no', 'yes'
    String? rpStaticOverride,
    String? ssmRange,

    /// Allowed: 'no', 'yes'
    String? switchToSpt,
    String? switchToSptBytes,

    /// time interval
    String? switchToSptInterval,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/pimsm/instance', itemId, <String, String>{
      'afi': ?afi,
      'bsm-forward-back': ?bsmForwardBack,
      'crp-advertise-contained': ?crpAdvertiseContained,
      'disabled': ?disabled,
      'name': ?name,
      'numbers': ?numbers,
      'rp-hash-mask-length': ?rpHashMaskLength,
      'rp-static-override': ?rpStaticOverride,
      'ssm-range': ?ssmRange,
      'switch-to-spt': ?switchToSpt,
      'switch-to-spt-bytes': ?switchToSptBytes,
      'switch-to-spt-interval': ?switchToSptInterval,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/pimsm/instance`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/pimsm/instance', itemId);
  }

  /// Calls `POST /routing/pimsm/instance/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/instance/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/instance/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'afi', 'bsm-forward-back', 'crp-advertise-contained', 'name', 'rp-hash-mask-length', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/instance/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/instance/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/instance/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/instance/export` — export.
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
      '/routing/pimsm/instance/export',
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

  /// Calls `POST /routing/pimsm/instance/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/instance/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/instance/print` — print.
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

    /// Allowed: 'about', 'afi', 'bsm-forward-back', 'crp-advertise-contained', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'afi', 'bsm-forward-back', 'crp-advertise-contained', 'disabled', …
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
      '/routing/pimsm/instance/print',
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

  /// Calls `POST /routing/pimsm/instance/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// Allowed: 'no', 'yes'
    String? bsmForwardBack,

    /// Allowed: 'no', 'yes'
    String? crpAdvertiseContained,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? name,
    String? numbers,
    String? rpHashMaskLength,

    /// Allowed: 'no', 'yes'
    String? rpStaticOverride,
    String? ssmRange,

    /// Allowed: 'no', 'yes'
    String? switchToSpt,
    String? switchToSptBytes,

    /// time interval
    String? switchToSptInterval,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/instance/reset',
      params: <String, String>{
        'afi': ?afi,
        'bsm-forward-back': ?bsmForwardBack,
        'crp-advertise-contained': ?crpAdvertiseContained,
        'disabled': ?disabled,
        'name': ?name,
        'numbers': ?numbers,
        'rp-hash-mask-length': ?rpHashMaskLength,
        'rp-static-override': ?rpStaticOverride,
        'ssm-range': ?ssmRange,
        'switch-to-spt': ?switchToSpt,
        'switch-to-spt-bytes': ?switchToSptBytes,
        'switch-to-spt-interval': ?switchToSptInterval,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/interface`.
class RoutingPimsmInterfaceEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmInterfaceEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/interface`.
  ///
  /// Equivalent to `GET /routing/pimsm/interface`.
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
      '/routing/pimsm/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/interface', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/pimsm/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/interface/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'designated-router', 'dr', 'dynamic', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'designated-router', 'dr', 'dynamic', …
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
      '/routing/pimsm/interface/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/pimsm/interface/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'dr', 'join-tracking'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/interface-template`.
class RoutingPimsmInterfaceTemplateEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmInterfaceTemplateEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/interface-template`.
  ///
  /// Equivalent to `GET /routing/pimsm/interface-template`.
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
      '/routing/pimsm/interface-template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/interface-template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/pimsm/interface-template',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/pimsm/interface-template`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? helloDelay,

    /// time interval
    String? helloPeriod,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// time interval
    String? joinPrunePeriod,

    /// Allowed: 'no', 'yes'
    String? joinTrackingSupport,

    /// time interval
    String? overrideInterval,
    String? placeBefore,
    String? priority,

    /// time interval
    String? propagationDelay,
    String? sourceAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/pimsm/interface-template', <String, String>{
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'hello-delay': ?helloDelay,
      'hello-period': ?helloPeriod,
      'instance': ?instance,
      'interfaces': ?interfaces,
      'join-prune-period': ?joinPrunePeriod,
      'join-tracking-support': ?joinTrackingSupport,
      'override-interval': ?overrideInterval,
      'place-before': ?placeBefore,
      'priority': ?priority,
      'propagation-delay': ?propagationDelay,
      'source-addresses': ?sourceAddresses,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/pimsm/interface-template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? helloDelay,

    /// time interval
    String? helloPeriod,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// time interval
    String? joinPrunePeriod,

    /// Allowed: 'no', 'yes'
    String? joinTrackingSupport,
    String? numbers,

    /// time interval
    String? overrideInterval,
    String? priority,

    /// time interval
    String? propagationDelay,
    String? sourceAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/pimsm/interface-template', itemId, <String, String>{
          'disabled': ?disabled,
          'hello-delay': ?helloDelay,
          'hello-period': ?helloPeriod,
          'instance': ?instance,
          'interfaces': ?interfaces,
          'join-prune-period': ?joinPrunePeriod,
          'join-tracking-support': ?joinTrackingSupport,
          'numbers': ?numbers,
          'override-interval': ?overrideInterval,
          'priority': ?priority,
          'propagation-delay': ?propagationDelay,
          'source-addresses': ?sourceAddresses,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/pimsm/interface-template`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/pimsm/interface-template', itemId);
  }

  /// Calls `POST /routing/pimsm/interface-template/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface-template/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/interface-template/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'hello-delay', 'hello-period', 'instance', 'interfaces', 'join-prune-period', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface-template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/interface-template/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface-template/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/interface-template/export` — export.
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
      '/routing/pimsm/interface-template/export',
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

  /// Calls `POST /routing/pimsm/interface-template/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface-template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/interface-template/move` — move.
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface-template/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/interface-template/print` — print.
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

    /// Allowed: 'about', 'disabled', 'hello-delay', 'hello-period', 'inactive', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'disabled', 'hello-delay', 'hello-period', 'inactive', …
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
      '/routing/pimsm/interface-template/print',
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

  /// Calls `POST /routing/pimsm/interface-template/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? helloDelay,

    /// time interval
    String? helloPeriod,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,

    /// time interval
    String? joinPrunePeriod,

    /// Allowed: 'no', 'yes'
    String? joinTrackingSupport,
    String? numbers,

    /// time interval
    String? overrideInterval,
    String? priority,

    /// time interval
    String? propagationDelay,
    String? sourceAddresses,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface-template/reset',
      params: <String, String>{
        'disabled': ?disabled,
        'hello-delay': ?helloDelay,
        'hello-period': ?helloPeriod,
        'instance': ?instance,
        'interfaces': ?interfaces,
        'join-prune-period': ?joinPrunePeriod,
        'join-tracking-support': ?joinTrackingSupport,
        'numbers': ?numbers,
        'override-interval': ?overrideInterval,
        'priority': ?priority,
        'propagation-delay': ?propagationDelay,
        'source-addresses': ?sourceAddresses,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/interface-template/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'interfaces', 'source-addresses'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/interface-template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/neighbor`.
///
/// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
class RoutingPimsmNeighborEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmNeighborEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/neighbor`.
  ///
  /// Equivalent to `GET /routing/pimsm/neighbor`.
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
      '/routing/pimsm/neighbor',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/neighbor', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/pimsm/neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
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

    /// Allowed: 'about', 'address', 'designated-router', 'instance', 'join-tracking', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'designated-router', 'instance', 'join-tracking', …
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
      '/routing/pimsm/neighbor/print',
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

/// Typed endpoints for `/routing/pimsm/static-rp`.
class RoutingPimsmStaticRpEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmStaticRpEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/static-rp`.
  ///
  /// Equivalent to `GET /routing/pimsm/static-rp`.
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
      '/routing/pimsm/static-rp',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/static-rp/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/static-rp', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/pimsm/static-rp`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? address,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? group,
    String? instance,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/pimsm/static-rp', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'group': ?group,
      'instance': ?instance,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/pimsm/static-rp/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? group,
    String? instance,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/pimsm/static-rp', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'disabled': ?disabled,
      'group': ?group,
      'instance': ?instance,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/pimsm/static-rp`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/pimsm/static-rp', itemId);
  }

  /// Calls `POST /routing/pimsm/static-rp/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/static-rp/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/static-rp/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/static-rp/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/static-rp/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'comment', 'group', 'instance'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/static-rp/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/pimsm/static-rp/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/static-rp/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/static-rp/export` — export.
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
      '/routing/pimsm/static-rp/export',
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

  /// Calls `POST /routing/pimsm/static-rp/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/static-rp/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/static-rp/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'group', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'group', …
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
      '/routing/pimsm/static-rp/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/pimsm/static-rp/reset` — reset.
  Future<RosResponse> reset({
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? group,
    String? instance,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/static-rp/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'disabled': ?disabled,
        'group': ?group,
        'instance': ?instance,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/pimsm/uib-g`.
class RoutingPimsmUibGEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmUibGEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/uib-g`.
  ///
  /// Equivalent to `GET /routing/pimsm/uib-g`.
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
    return _client.print('/routing/pimsm/uib-g', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/uib-g/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/uib-g', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/pimsm/uib-g/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/uib-g/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/uib-g/print` — print.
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

    /// Allowed: 'about', 'group', 'instance', 'rp', 'rp-local', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'group', 'instance', 'rp', 'rp-local', …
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
      '/routing/pimsm/uib-g/print',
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

/// Typed endpoints for `/routing/pimsm/uib-sg`.
class RoutingPimsmUibSgEndpoint {
  final MikrotikClient _client;
  const RoutingPimsmUibSgEndpoint(this._client);

  /// Lists all records from `/routing/pimsm/uib-sg`.
  ///
  /// Equivalent to `GET /routing/pimsm/uib-sg`.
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
      '/routing/pimsm/uib-sg',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/pimsm/uib-sg/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/pimsm/uib-sg', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/pimsm/uib-sg/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/pimsm/uib-sg/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/pimsm/uib-sg/print` — print.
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

    /// Allowed: 'about', 'group', 'instance', 'keepalive', 'register', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'group', 'instance', 'keepalive', 'register', …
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
      '/routing/pimsm/uib-sg/print',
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

/// Typed endpoints for `/routing/rip`.
///
/// See: [RouterOS Manual — /routing/rip](https://help.mikrotik.com/docs/spaces/ROS/pages/331612240/%2Frouting%2Frip)
class RoutingRipEndpoint {
  final MikrotikClient _client;
  const RoutingRipEndpoint(this._client);

  /// Calls `POST /routing/rip/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/rip](https://help.mikrotik.com/docs/spaces/ROS/pages/331612240/%2Frouting%2Frip)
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
      '/routing/rip/export',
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

/// Typed endpoints for `/routing/rip/instance`.
class RoutingRipInstanceEndpoint {
  final MikrotikClient _client;
  const RoutingRipInstanceEndpoint(this._client);

  /// Lists all records from `/routing/rip/instance`.
  ///
  /// Equivalent to `GET /routing/rip/instance`.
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
      '/routing/rip/instance',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/rip/instance/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/rip/instance', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/rip/instance`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'ip', 'ipv6'
    String? afi,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? inFilterChain,

    /// string value
    String? name,

    /// Allowed: 'always', 'if-installed', 'never'
    String? originateDefault,
    String? outFilterChain,
    String? outFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? redistribute,
    String? routeGcTimeout,
    String? routeTimeout,

    /// Allowed: 'main'
    String? routingTable,
    String? updateInterval,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/rip/instance', <String, String>{
      'afi': ?afi,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'in-filter-chain': ?inFilterChain,
      'name': ?name,
      'originate-default': ?originateDefault,
      'out-filter-chain': ?outFilterChain,
      'out-filter-select': ?outFilterSelect,
      'redistribute': ?redistribute,
      'route-gc-timeout': ?routeGcTimeout,
      'route-timeout': ?routeTimeout,
      'routing-table': ?routingTable,
      'update-interval': ?updateInterval,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/rip/instance/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? inFilterChain,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'always', 'if-installed', 'never'
    String? originateDefault,
    String? outFilterChain,
    String? outFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? redistribute,
    String? routeGcTimeout,
    String? routeTimeout,

    /// Allowed: 'main'
    String? routingTable,
    String? updateInterval,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/rip/instance', itemId, <String, String>{
      'afi': ?afi,
      'disabled': ?disabled,
      'in-filter-chain': ?inFilterChain,
      'name': ?name,
      'numbers': ?numbers,
      'originate-default': ?originateDefault,
      'out-filter-chain': ?outFilterChain,
      'out-filter-select': ?outFilterSelect,
      'redistribute': ?redistribute,
      'route-gc-timeout': ?routeGcTimeout,
      'route-timeout': ?routeTimeout,
      'routing-table': ?routingTable,
      'update-interval': ?updateInterval,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/rip/instance`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/rip/instance', itemId);
  }

  /// Calls `POST /routing/rip/instance/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/instance/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/instance/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'afi', 'in-filter-chain', 'name', 'originate-default', 'out-filter-chain', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/instance/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rip/instance/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/instance/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/instance/export` — export.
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
      '/routing/rip/instance/export',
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

  /// Calls `POST /routing/rip/instance/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/instance/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rip/instance/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'afi', 'disabled', 'in-filter-chain', 'name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'afi', 'disabled', 'in-filter-chain', 'name', …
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
      '/routing/rip/instance/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/rip/instance/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'ip', 'ipv6'
    String? afi,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? inFilterChain,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'always', 'if-installed', 'never'
    String? originateDefault,
    String? outFilterChain,
    String? outFilterSelect,

    /// connected|static|rip|ospf|isis|bgp|vpn|dhcp|fantasy|modem|bgp-mpls-vpn|slaac[,Redistribute*]
    /// Allowed: 'connected', 'static', 'rip', 'ospf', 'isis', …
    String? redistribute,
    String? routeGcTimeout,
    String? routeTimeout,

    /// Allowed: 'main'
    String? routingTable,
    String? updateInterval,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/instance/reset',
      params: <String, String>{
        'afi': ?afi,
        'disabled': ?disabled,
        'in-filter-chain': ?inFilterChain,
        'name': ?name,
        'numbers': ?numbers,
        'originate-default': ?originateDefault,
        'out-filter-chain': ?outFilterChain,
        'out-filter-select': ?outFilterSelect,
        'redistribute': ?redistribute,
        'route-gc-timeout': ?routeGcTimeout,
        'route-timeout': ?routeTimeout,
        'routing-table': ?routingTable,
        'update-interval': ?updateInterval,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rip/instance/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'in-filter-chain', 'originate-default', 'out-filter-chain', 'out-filter-select', 'redistribute', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/instance/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/rip/interface`.
class RoutingRipInterfaceEndpoint {
  final MikrotikClient _client;
  const RoutingRipInterfaceEndpoint(this._client);

  /// Lists all records from `/routing/rip/interface`.
  ///
  /// Equivalent to `GET /routing/rip/interface`.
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
      '/routing/rip/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/rip/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/rip/interface', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/rip/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rip/interface/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'bfd', 'instance', 'interface'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'bfd', 'instance', 'interface'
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
      '/routing/rip/interface/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/rip/interface-template`.
class RoutingRipInterfaceTemplateEndpoint {
  final MikrotikClient _client;
  const RoutingRipInterfaceTemplateEndpoint(this._client);

  /// Lists all records from `/routing/rip/interface-template`.
  ///
  /// Equivalent to `GET /routing/rip/interface-template`.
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
      '/routing/rip/interface-template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/rip/interface-template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/rip/interface-template',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/rip/interface-template`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,
    String? cost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? keyChain,

    /// Allowed: 'passive', 'strict'
    String? mode,

    /// string value, max length 16
    String? password,

    /// Allowed: 'no', 'yes'
    String? poisonReverse,
    String? sourceAddresses,

    /// Allowed: 'no', 'yes'
    String? splitHorizon,

    /// Allowed: 'no', 'yes'
    String? useBfd,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/rip/interface-template', <String, String>{
      'copy-from': ?copyFrom,
      'cost': ?cost,
      'disabled': ?disabled,
      'instance': ?instance,
      'interfaces': ?interfaces,
      'key-chain': ?keyChain,
      'mode': ?mode,
      'password': ?password,
      'poison-reverse': ?poisonReverse,
      'source-addresses': ?sourceAddresses,
      'split-horizon': ?splitHorizon,
      'use-bfd': ?useBfd,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/rip/interface-template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? cost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? keyChain,

    /// Allowed: 'passive', 'strict'
    String? mode,
    String? numbers,

    /// string value, max length 16
    String? password,

    /// Allowed: 'no', 'yes'
    String? poisonReverse,
    String? sourceAddresses,

    /// Allowed: 'no', 'yes'
    String? splitHorizon,

    /// Allowed: 'no', 'yes'
    String? useBfd,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/routing/rip/interface-template', itemId, <String, String>{
          'cost': ?cost,
          'disabled': ?disabled,
          'instance': ?instance,
          'interfaces': ?interfaces,
          'key-chain': ?keyChain,
          'mode': ?mode,
          'numbers': ?numbers,
          'password': ?password,
          'poison-reverse': ?poisonReverse,
          'source-addresses': ?sourceAddresses,
          'split-horizon': ?splitHorizon,
          'use-bfd': ?useBfd,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/routing/rip/interface-template`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/rip/interface-template', itemId);
  }

  /// Calls `POST /routing/rip/interface-template/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/interface-template/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/interface-template/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'cost', 'instance', 'interfaces', 'key-chain', 'mode', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/interface-template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rip/interface-template/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/interface-template/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/interface-template/export` — export.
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
      '/routing/rip/interface-template/export',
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

  /// Calls `POST /routing/rip/interface-template/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/interface-template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rip/interface-template/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'cost', 'disabled', 'instance', 'interfaces', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'cost', 'disabled', 'instance', 'interfaces', …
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
      '/routing/rip/interface-template/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/rip/interface-template/reset` — reset.
  Future<RosResponse> reset({
    String? cost,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,

    /// Allowed: 'ether1', 'lo', 'all', 'dynamic', 'none', …
    String? interfaces,
    String? keyChain,

    /// Allowed: 'passive', 'strict'
    String? mode,
    String? numbers,

    /// string value, max length 16
    String? password,

    /// Allowed: 'no', 'yes'
    String? poisonReverse,
    String? sourceAddresses,

    /// Allowed: 'no', 'yes'
    String? splitHorizon,

    /// Allowed: 'no', 'yes'
    String? useBfd,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/interface-template/reset',
      params: <String, String>{
        'cost': ?cost,
        'disabled': ?disabled,
        'instance': ?instance,
        'interfaces': ?interfaces,
        'key-chain': ?keyChain,
        'mode': ?mode,
        'numbers': ?numbers,
        'password': ?password,
        'poison-reverse': ?poisonReverse,
        'source-addresses': ?sourceAddresses,
        'split-horizon': ?splitHorizon,
        'use-bfd': ?useBfd,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rip/interface-template/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'interfaces', 'key-chain', 'mode', 'password', 'source-addresses', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/interface-template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/rip/keys`.
class RoutingRipKeysEndpoint {
  final MikrotikClient _client;
  const RoutingRipKeysEndpoint(this._client);

  /// Lists all records from `/routing/rip/keys`.
  ///
  /// Equivalent to `GET /routing/rip/keys`.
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
    return _client.print('/routing/rip/keys', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/rip/keys/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/rip/keys', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/rip/keys`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? chain,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value, max length 16
    String? key,
    String? keyId,
    String? validFrom,
    String? validTill,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/rip/keys', <String, String>{
      'chain': ?chain,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'key': ?key,
      'key-id': ?keyId,
      'valid-from': ?validFrom,
      'valid-till': ?validTill,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/rip/keys/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? chain,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value, max length 16
    String? key,
    String? keyId,
    String? numbers,
    String? validFrom,
    String? validTill,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/rip/keys', itemId, <String, String>{
      'chain': ?chain,
      'disabled': ?disabled,
      'key': ?key,
      'key-id': ?keyId,
      'numbers': ?numbers,
      'valid-from': ?validFrom,
      'valid-till': ?validTill,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/rip/keys`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/rip/keys', itemId);
  }

  /// Calls `POST /routing/rip/keys/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/keys/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/keys/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'chain', 'key', 'key-id', 'valid-from', 'valid-till'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/keys/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rip/keys/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/keys/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/keys/export` — export.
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
      '/routing/rip/keys/export',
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

  /// Calls `POST /routing/rip/keys/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/keys/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rip/keys/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'chain', 'disabled', 'key', 'key-id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'chain', 'disabled', 'key', 'key-id', …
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
      '/routing/rip/keys/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/rip/keys/reset` — reset.
  Future<RosResponse> reset({
    String? chain,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value, max length 16
    String? key,
    String? keyId,
    String? numbers,
    String? validFrom,
    String? validTill,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/keys/reset',
      params: <String, String>{
        'chain': ?chain,
        'disabled': ?disabled,
        'key': ?key,
        'key-id': ?keyId,
        'numbers': ?numbers,
        'valid-from': ?validFrom,
        'valid-till': ?validTill,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/rip/neighbor`.
///
/// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
class RoutingRipNeighborEndpoint {
  final MikrotikClient _client;
  const RoutingRipNeighborEndpoint(this._client);

  /// Lists all records from `/routing/rip/neighbor`.
  ///
  /// Equivalent to `GET /routing/rip/neighbor`.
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
      '/routing/rip/neighbor',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/rip/neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/rip/neighbor', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/rip/neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rip/neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'dynamic', 'entries-bad', 'instance', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'dynamic', 'entries-bad', 'instance', …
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
      '/routing/rip/neighbor/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/rip/static-neighbor`.
///
/// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
class RoutingRipStaticNeighborEndpoint {
  final MikrotikClient _client;
  const RoutingRipStaticNeighborEndpoint(this._client);

  /// Lists all records from `/routing/rip/static-neighbor`.
  ///
  /// Equivalent to `GET /routing/rip/static-neighbor`.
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
      '/routing/rip/static-neighbor',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/rip/static-neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/routing/rip/static-neighbor',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/routing/rip/static-neighbor`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// The highest IP address configured on a discovered device
    /// Allowed: 'ether1', 'lo'
    String? address,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/rip/static-neighbor', <String, String>{
      'address': ?address,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'instance': ?instance,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/rip/static-neighbor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// The highest IP address configured on a discovered device
    /// Allowed: 'ether1', 'lo'
    String? address,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/rip/static-neighbor', itemId, <String, String>{
      'address': ?address,
      'disabled': ?disabled,
      'instance': ?instance,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/rip/static-neighbor`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/rip/static-neighbor', itemId);
  }

  /// Calls `POST /routing/rip/static-neighbor/disable` — disable.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/static-neighbor/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/static-neighbor/edit` — edit.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'instance'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/static-neighbor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rip/static-neighbor/enable` — enable.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/static-neighbor/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rip/static-neighbor/export` — export.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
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
      '/routing/rip/static-neighbor/export',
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

  /// Calls `POST /routing/rip/static-neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/static-neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rip/static-neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'disabled', 'instance'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'disabled', 'instance'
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
      '/routing/rip/static-neighbor/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/rip/static-neighbor/reset` — reset.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> reset({
    /// The highest IP address configured on a discovered device
    /// Allowed: 'ether1', 'lo'
    String? address,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? instance,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rip/static-neighbor/reset',
      params: <String, String>{
        'address': ?address,
        'disabled': ?disabled,
        'instance': ?instance,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/route`.
///
/// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
class RoutingRouteEndpoint {
  final MikrotikClient _client;
  const RoutingRouteEndpoint(this._client);

  /// Lists all records from `/routing/route`.
  ///
  /// Equivalent to `GET /routing/route`.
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
    return _client.print('/routing/route', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/route/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/route', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/routing/route/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// A flag indicates whether the route is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/route', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /routing/route/comment` — comment.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/route/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/route/disable` — disable.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/route/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/route/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/route/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/route/enable` — enable.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/route/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/route/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/route/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/route/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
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

    /// Allowed: 'about', 'active', 'afi', 'belongs-to', 'bgp', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active', 'afi', 'belongs-to', 'bgp', …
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
      '/routing/route/print',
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

  /// Calls `POST /routing/route/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// A flag indicates whether the route is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/route/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/route/unset` — unset.
  ///
  /// See: [RouterOS Manual — /routing/route](https://help.mikrotik.com/docs/spaces/ROS/pages/59965493/%2Frouting%2Froute)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'afi', 'check-gateway', 'distance', 'nexthop-id', 'pref-src', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/route/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/rpki`.
///
/// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
class RoutingRpkiEndpoint {
  final MikrotikClient _client;
  const RoutingRpkiEndpoint(this._client);

  /// Lists all records from `/routing/rpki`.
  ///
  /// Equivalent to `GET /routing/rpki`.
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
    return _client.print('/routing/rpki', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/rpki/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/rpki', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/rpki`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Address of the RTR server
    String? address,

    /// string value
    String? comment,
    String? copyFrom,

    /// Whether the item is ignored.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Time interval [s] polled data is considered valid in the absence of a valid subsequent update from the validator.
    String? expireInterval,

    /// Name of the group a database is assigned to.
    String? group,

    /// Connection port number
    String? port,

    /// If there are multiple RTR sources, the preference number indicates a more preferred one. A higher number is preferred.If preference is not configured then lowest remote IP within a group is preferred, if IPs are equal then lowest remote port is preferred.
    String? preference,

    /// Time interval [s] to poll the newest data from the validator.
    String? refreshInterval,

    /// Time Interval [s] to retry after the failed data poll from the validator.
    String? retryInterval,

    /// Name of the VRF table used to bind the connection to.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/rpki', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'expire-interval': ?expireInterval,
      'group': ?group,
      'port': ?port,
      'preference': ?preference,
      'refresh-interval': ?refreshInterval,
      'retry-interval': ?retryInterval,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/rpki/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Address of the RTR server
    String? address,

    /// string value
    String? comment,

    /// Whether the item is ignored.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Time interval [s] polled data is considered valid in the absence of a valid subsequent update from the validator.
    String? expireInterval,

    /// Name of the group a database is assigned to.
    String? group,
    String? numbers,

    /// Connection port number
    String? port,

    /// If there are multiple RTR sources, the preference number indicates a more preferred one. A higher number is preferred.If preference is not configured then lowest remote IP within a group is preferred, if IPs are equal then lowest remote port is preferred.
    String? preference,

    /// Time interval [s] to poll the newest data from the validator.
    String? refreshInterval,

    /// Time Interval [s] to retry after the failed data poll from the validator.
    String? retryInterval,

    /// Name of the VRF table used to bind the connection to.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/rpki', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'disabled': ?disabled,
      'expire-interval': ?expireInterval,
      'group': ?group,
      'numbers': ?numbers,
      'port': ?port,
      'preference': ?preference,
      'refresh-interval': ?refreshInterval,
      'retry-interval': ?retryInterval,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/rpki`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/rpki', itemId);
  }

  /// Calls `POST /routing/rpki/comment` — comment.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rpki/disable` — disable.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rpki/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'comment', 'expire-interval', 'group', 'port', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rpki/enable` — enable.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rpki/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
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
      '/routing/rpki/export',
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

  /// Calls `POST /routing/rpki/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rpki/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'expire-interval', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'expire-interval', …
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
      '/routing/rpki/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/rpki/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> reset({
    /// Address of the RTR server
    String? address,

    /// string value
    String? comment,

    /// Whether the item is ignored.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Time interval [s] polled data is considered valid in the absence of a valid subsequent update from the validator.
    String? expireInterval,

    /// Name of the group a database is assigned to.
    String? group,
    String? numbers,

    /// Connection port number
    String? port,

    /// If there are multiple RTR sources, the preference number indicates a more preferred one. A higher number is preferred.If preference is not configured then lowest remote IP within a group is preferred, if IPs are equal then lowest remote port is preferred.
    String? preference,

    /// Time interval [s] to poll the newest data from the validator.
    String? refreshInterval,

    /// Time Interval [s] to retry after the failed data poll from the validator.
    String? retryInterval,

    /// Name of the VRF table used to bind the connection to.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'disabled': ?disabled,
        'expire-interval': ?expireInterval,
        'group': ?group,
        'numbers': ?numbers,
        'port': ?port,
        'preference': ?preference,
        'refresh-interval': ?refreshInterval,
        'retry-interval': ?retryInterval,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rpki/unset` — unset.
  ///
  /// See: [RouterOS Manual — /routing/rpki](https://help.mikrotik.com/docs/spaces/ROS/pages/331612201/%2Frouting%2Frpki)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'expire-interval', 'preference', 'refresh-interval', 'retry-interval', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/rpki/rpki-check`.
class RoutingRpkiRpkiCheckEndpoint {
  final MikrotikClient _client;
  const RoutingRpkiRpkiCheckEndpoint(this._client);
}

/// Typed endpoints for `/routing/rpki/rpki-query`.
class RoutingRpkiRpkiQueryEndpoint {
  final MikrotikClient _client;
  const RoutingRpkiRpkiQueryEndpoint(this._client);
}

/// Typed endpoints for `/routing/rpki/session`.
class RoutingRpkiSessionEndpoint {
  final MikrotikClient _client;
  const RoutingRpkiSessionEndpoint(this._client);

  /// Lists all records from `/routing/rpki/session`.
  ///
  /// Equivalent to `GET /routing/rpki/session`.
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
      '/routing/rpki/session',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/rpki/session/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/rpki/session', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/rpki/session/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rpki/session/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rpki/session/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'address', 'expires', 'group', 'port', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'expires', 'group', 'port', …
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
      '/routing/rpki/session/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/rule`.
///
/// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
class RoutingRuleEndpoint {
  final MikrotikClient _client;
  const RoutingRuleEndpoint(this._client);

  /// Lists all records from `/routing/rule`.
  ///
  /// Equivalent to `GET /routing/rule`.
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
    return _client.print('/routing/rule', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/rule/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/rule', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/rule`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// An action to take on the matching packet:drop - silently drop the packet.lookup - perform a lookup in routing tables.lookup-only-in-table - perform lookup only in the specified routing table (see table parameter).unreachable - generate ICMP unreachable message and send it back to the source.
    /// Allowed: 'drop', 'lookup', 'lookup-only-in-table', 'mangle', 'unreachable'
    String? action,

    /// Allowed: 'local', 'main', 'mangle', 'user', 'vrf-lookup', …
    String? chain,
    String? comment,
    String? copyFrom,

    /// The disabled rule is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The destination address of the packet to match.
    /// Allowed: 'ether1', 'lo'
    String? dstAddress,

    /// Incoming interface to match.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Routes from the routing table with specified prefix length is hidden to packets processed by routing rule.Equivalent to Linux IP rule suppress_prefixlength . For example to suppress the default route in the routing decision set the value to 0.
    String? minPrefix,
    String? placeBefore,
    String? realm,

    /// Match specific routing mark.
    /// Allowed: 'main'
    String? routingMark,

    /// The source address of the packet to match.
    /// Allowed: 'ether1', 'lo'
    String? srcAddress,

    /// Name of the routing table to use for lookup.
    /// Allowed: 'main', 'local'
    String? table,
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/rule', <String, String>{
      'action': ?action,
      'chain': ?chain,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'interface': ?interface$,
      'min-prefix': ?minPrefix,
      'place-before': ?placeBefore,
      'realm': ?realm,
      'routing-mark': ?routingMark,
      'src-address': ?srcAddress,
      'table': ?table,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/rule/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// An action to take on the matching packet:drop - silently drop the packet.lookup - perform a lookup in routing tables.lookup-only-in-table - perform lookup only in the specified routing table (see table parameter).unreachable - generate ICMP unreachable message and send it back to the source.
    /// Allowed: 'drop', 'lookup', 'lookup-only-in-table', 'mangle', 'unreachable'
    String? action,

    /// Allowed: 'local', 'main', 'mangle', 'user', 'vrf-lookup', …
    String? chain,
    String? comment,

    /// The disabled rule is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The destination address of the packet to match.
    /// Allowed: 'ether1', 'lo'
    String? dstAddress,

    /// Incoming interface to match.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Routes from the routing table with specified prefix length is hidden to packets processed by routing rule.Equivalent to Linux IP rule suppress_prefixlength . For example to suppress the default route in the routing decision set the value to 0.
    String? minPrefix,
    String? numbers,
    String? realm,

    /// Match specific routing mark.
    /// Allowed: 'main'
    String? routingMark,

    /// The source address of the packet to match.
    /// Allowed: 'ether1', 'lo'
    String? srcAddress,

    /// Name of the routing table to use for lookup.
    /// Allowed: 'main', 'local'
    String? table,
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/rule', itemId, <String, String>{
      'action': ?action,
      'chain': ?chain,
      'comment': ?comment,
      'disabled': ?disabled,
      'dst-address': ?dstAddress,
      'interface': ?interface$,
      'min-prefix': ?minPrefix,
      'numbers': ?numbers,
      'realm': ?realm,
      'routing-mark': ?routingMark,
      'src-address': ?srcAddress,
      'table': ?table,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/rule`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/rule', itemId);
  }

  /// Calls `POST /routing/rule/comment` — comment.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> comment({
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rule/disable` — disable.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rule/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'chain', 'comment', 'dst-address', 'interface', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rule/enable` — enable.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/rule/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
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
      '/routing/rule/export',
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

  /// Calls `POST /routing/rule/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/rule/move` — move.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rule/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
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

    /// Allowed: 'about', 'action', 'chain', 'comment', 'default', …
    String? groupBy,
    String? interval,
    String? onEvent,

    /// Allowed: 'about', 'action', 'chain', 'comment', 'default', …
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
      '/routing/rule/print',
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

  /// Calls `POST /routing/rule/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> reset({
    /// An action to take on the matching packet:drop - silently drop the packet.lookup - perform a lookup in routing tables.lookup-only-in-table - perform lookup only in the specified routing table (see table parameter).unreachable - generate ICMP unreachable message and send it back to the source.
    /// Allowed: 'drop', 'lookup', 'lookup-only-in-table', 'mangle', 'unreachable'
    String? action,

    /// Allowed: 'local', 'main', 'mangle', 'user', 'vrf-lookup', …
    String? chain,
    String? comment,

    /// The disabled rule is not used.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The destination address of the packet to match.
    /// Allowed: 'ether1', 'lo'
    String? dstAddress,

    /// Incoming interface to match.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Routes from the routing table with specified prefix length is hidden to packets processed by routing rule.Equivalent to Linux IP rule suppress_prefixlength . For example to suppress the default route in the routing decision set the value to 0.
    String? minPrefix,
    String? numbers,
    String? realm,

    /// Match specific routing mark.
    /// Allowed: 'main'
    String? routingMark,

    /// The source address of the packet to match.
    /// Allowed: 'ether1', 'lo'
    String? srcAddress,

    /// Name of the routing table to use for lookup.
    /// Allowed: 'main', 'local'
    String? table,
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/reset',
      params: <String, String>{
        'action': ?action,
        'chain': ?chain,
        'comment': ?comment,
        'disabled': ?disabled,
        'dst-address': ?dstAddress,
        'interface': ?interface$,
        'min-prefix': ?minPrefix,
        'numbers': ?numbers,
        'realm': ?realm,
        'routing-mark': ?routingMark,
        'src-address': ?srcAddress,
        'table': ?table,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/rule/unset` — unset.
  ///
  /// See: [RouterOS Manual — /routing/rule](https://help.mikrotik.com/docs/spaces/ROS/pages/331612232/%2Frouting%2Frule)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'chain', 'dst-address', 'interface', 'min-prefix', 'realm', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/rule/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/settings`.
///
/// See: [RouterOS Manual — /routing/settings](https://help.mikrotik.com/docs/spaces/ROS/pages/331612248/%2Frouting%2Fsettings)
class RoutingSettingsEndpoint {
  final MikrotikClient _client;
  const RoutingSettingsEndpoint(this._client);

  /// Lists all records from `/routing/settings`.
  ///
  /// Equivalent to `GET /routing/settings`.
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
    return _client.print('/routing/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/routing/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? checkGatewayPingCount,

    /// 100ms..10m    (time interval)
    String? checkGatewayPingInterval,

    /// 1ms..1s    (time interval)
    String? checkGatewayPingTimeout,
    String? connectedInChain,
    String? dynamicInChain,

    /// Allowed: 'local', 'main', 'mangle', 'user', 'vrf-lookup', …
    String? policyRules,

    /// When enabled all routing related processes are combined into single routing process to decrease RAM usage. When disabled all routing related processes are processed separately, which can improve performance and stability in certain setups.By default, single-process is enabled only for devices with 64 MB of RAM.A reboot is required for this change to take effect.
    /// Allowed: 'no', 'yes'
    String? singleProcess,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/settings', itemId, <String, String>{
      'check-gateway-ping-count': ?checkGatewayPingCount,
      'check-gateway-ping-interval': ?checkGatewayPingInterval,
      'check-gateway-ping-timeout': ?checkGatewayPingTimeout,
      'connected-in-chain': ?connectedInChain,
      'dynamic-in-chain': ?dynamicInChain,
      'policy-rules': ?policyRules,
      'single-process': ?singleProcess,
      ...extra,
    });
  }

  /// Calls `POST /routing/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/settings](https://help.mikrotik.com/docs/spaces/ROS/pages/331612248/%2Frouting%2Fsettings)
  Future<RosResponse> edit({
    /// Allowed: 'check-gateway-ping-count', 'check-gateway-ping-interval', 'check-gateway-ping-timeout', 'connected-in-chain', 'dynamic-in-chain', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /routing/settings/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/settings](https://help.mikrotik.com/docs/spaces/ROS/pages/331612248/%2Frouting%2Fsettings)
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
      '/routing/settings/export',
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

  /// Calls `POST /routing/settings/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/settings](https://help.mikrotik.com/docs/spaces/ROS/pages/331612248/%2Frouting%2Fsettings)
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
      '/routing/settings/print',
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

  /// Calls `POST /routing/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/settings](https://help.mikrotik.com/docs/spaces/ROS/pages/331612248/%2Frouting%2Fsettings)
  Future<RosResponse> reset({
    String? checkGatewayPingCount,

    /// 100ms..10m    (time interval)
    String? checkGatewayPingInterval,

    /// 1ms..1s    (time interval)
    String? checkGatewayPingTimeout,
    String? connectedInChain,
    String? dynamicInChain,

    /// Allowed: 'local', 'main', 'mangle', 'user', 'vrf-lookup', …
    String? policyRules,

    /// When enabled all routing related processes are combined into single routing process to decrease RAM usage. When disabled all routing related processes are processed separately, which can improve performance and stability in certain setups.By default, single-process is enabled only for devices with 64 MB of RAM.A reboot is required for this change to take effect.
    /// Allowed: 'no', 'yes'
    String? singleProcess,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/settings/reset',
      params: <String, String>{
        'check-gateway-ping-count': ?checkGatewayPingCount,
        'check-gateway-ping-interval': ?checkGatewayPingInterval,
        'check-gateway-ping-timeout': ?checkGatewayPingTimeout,
        'connected-in-chain': ?connectedInChain,
        'dynamic-in-chain': ?dynamicInChain,
        'policy-rules': ?policyRules,
        'single-process': ?singleProcess,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/routing/stats/memory`.
class RoutingStatsMemoryEndpoint {
  final MikrotikClient _client;
  const RoutingStatsMemoryEndpoint(this._client);

  /// Lists all records from `/routing/stats/memory`.
  ///
  /// Equivalent to `GET /routing/stats/memory`.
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
      '/routing/stats/memory',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/stats/memory/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/stats/memory', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/stats/memory/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/stats/memory/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/stats/memory/print` — print.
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

    /// Allowed: 'about', 'name', 'object-size', 'objects', 'page-cell-count', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'name', 'object-size', 'objects', 'page-cell-count', …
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
      '/routing/stats/memory/print',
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

/// Typed endpoints for `/routing/stats/origin`.
class RoutingStatsOriginEndpoint {
  final MikrotikClient _client;
  const RoutingStatsOriginEndpoint(this._client);

  /// Lists all records from `/routing/stats/origin`.
  ///
  /// Equivalent to `GET /routing/stats/origin`.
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
      '/routing/stats/origin',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/stats/origin/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/stats/origin', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/stats/origin/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/stats/origin/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/stats/origin/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,

    /// Allowed: 'bgp-vpls', 'cisco-bgp-vpls', 'connected', 'dhcp', 'interface', …
    String? from,

    /// Allowed: 'abandoned', 'about', 'attrs-merge', 'attrs-updated', 'dealer-id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'abandoned', 'about', 'attrs-merge', 'attrs-updated', 'dealer-id', …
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
      '/routing/stats/origin/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

/// Typed endpoints for `/routing/stats/pcap`.
class RoutingStatsPcapEndpoint {
  final MikrotikClient _client;
  const RoutingStatsPcapEndpoint(this._client);

  /// Lists all records from `/routing/stats/pcap`.
  ///
  /// Equivalent to `GET /routing/stats/pcap`.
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
    return _client.print('/routing/stats/pcap', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/stats/pcap/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/stats/pcap', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/stats/pcap/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/stats/pcap/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/stats/pcap/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,

    /// Allowed: 'about', 'bgp.notification.code', 'bgp.notification.subcode', 'bgp.route-refresh.afi', 'bgp.route-refresh.safi', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bgp.notification.code', 'bgp.notification.subcode', 'bgp.route-refresh.afi', 'bgp.route-refresh.safi', …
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
      '/routing/stats/pcap/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'comments': ?comments,
        'count-only': ?countOnly,
        'detail': ?detail,
        'file': ?file,
        'follow': ?follow,
        'follow-only': ?followOnly,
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

/// Typed endpoints for `/routing/stats/process`.
class RoutingStatsProcessEndpoint {
  final MikrotikClient _client;
  const RoutingStatsProcessEndpoint(this._client);

  /// Lists all records from `/routing/stats/process`.
  ///
  /// Equivalent to `GET /routing/stats/process`.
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
      '/routing/stats/process',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/routing/stats/process/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/stats/process', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/stats/process/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/stats/process/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/stats/process/print` — print.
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

    /// Allowed: 'abandoned', 'about', 'cur-busy', 'cur-calc', 'id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'abandoned', 'about', 'cur-busy', 'cur-calc', 'id', …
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
      '/routing/stats/process/print',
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

/// Typed endpoints for `/routing/stats/process/kill`.
class RoutingStatsProcessKillEndpoint {
  final MikrotikClient _client;
  const RoutingStatsProcessKillEndpoint(this._client);
}

/// Typed endpoints for `/routing/stats/step`.
class RoutingStatsStepEndpoint {
  final MikrotikClient _client;
  const RoutingStatsStepEndpoint(this._client);

  /// Lists all records from `/routing/stats/step`.
  ///
  /// Equivalent to `GET /routing/stats/step`.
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
    return _client.print('/routing/stats/step', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/stats/step/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/stats/step', itemId, proplist: proplist);
  }

  /// Calls `POST /routing/stats/step/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/stats/step/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/stats/step/print` — print.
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

    /// Allowed: 'about', 'context', 'cur-time', 'max-time', 'name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'context', 'cur-time', 'max-time', 'name', …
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
      '/routing/stats/step/print',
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

/// Typed endpoints for `/routing/table`.
///
/// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
class RoutingTableEndpoint {
  final MikrotikClient _client;
  const RoutingTableEndpoint(this._client);

  /// Lists all records from `/routing/table`.
  ///
  /// Equivalent to `GET /routing/table`.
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
    return _client.print('/routing/table', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/routing/table/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/routing/table', itemId, proplist: proplist);
  }

  /// Creates a new record at `/routing/table`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'main'
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Flag indicating whether routes in this table will be installed in the FIB.
    String? fib,

    /// Name of the routing table (string value)
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/routing/table', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'fib': ?fib,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/routing/table/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Flag indicating whether routes in this table will be installed in the FIB.
    String? fib,

    /// Name of the routing table (string value)
    String? name,

    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/routing/table', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'fib': ?fib,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/routing/table`.
  Future<void> remove(String itemId) {
    return _client.remove('/routing/table', itemId);
  }

  /// Calls `POST /routing/table/comment` — comment.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/table/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/table/disable` — disable.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> disable({
    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/table/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/table/edit` — edit.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> edit({
    /// Allowed: 'main'
    String? number,

    /// Allowed: 'comment', 'fib', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/table/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/table/enable` — enable.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> enable({
    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/table/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /routing/table/export` — export.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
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
      '/routing/table/export',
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

  /// Calls `POST /routing/table/find` — find.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/table/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /routing/table/print` — print.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,

    /// see documentation
    /// Allowed: 'main'
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'fib', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'fib', …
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
      '/routing/table/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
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

  /// Calls `POST /routing/table/reset` — reset.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Flag indicating whether routes in this table will be installed in the FIB.
    String? fib,

    /// Name of the routing table (string value)
    String? name,

    /// see documentation
    /// Allowed: 'main'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/table/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'fib': ?fib,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /routing/table/unset` — unset.
  ///
  /// See: [RouterOS Manual — /routing/table](https://help.mikrotik.com/docs/spaces/ROS/pages/331612230/%2Frouting%2Ftable)
  Future<RosResponse> unset({
    /// see documentation
    /// Allowed: 'main'
    String? numbers,

    /// Allowed: 'fib'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/routing/table/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/routing/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Routing(client);
/// ros.routing.list();
/// ros.routingBfd.list();
/// ```
class Routing {
  final MikrotikClient _client;
  Routing(this._client);

  /// `/routing` menu endpoints.
  late final RoutingEndpoint routing = RoutingEndpoint(_client);

  /// `/routing/bfd` menu endpoints.
  late final RoutingBfdEndpoint routingBfd = RoutingBfdEndpoint(_client);

  /// `/routing/bfd/configuration` menu endpoints.
  late final RoutingBfdConfigurationEndpoint routingBfdConfiguration =
      RoutingBfdConfigurationEndpoint(_client);

  /// `/routing/bfd/session` menu endpoints.
  late final RoutingBfdSessionEndpoint routingBfdSession =
      RoutingBfdSessionEndpoint(_client);

  /// `/routing/bgp` menu endpoints.
  late final RoutingBgpEndpoint routingBgp = RoutingBgpEndpoint(_client);

  /// `/routing/bgp/advertisements` menu endpoints.
  late final RoutingBgpAdvertisementsEndpoint routingBgpAdvertisements =
      RoutingBgpAdvertisementsEndpoint(_client);

  /// `/routing/bgp/connection` menu endpoints.
  late final RoutingBgpConnectionEndpoint routingBgpConnection =
      RoutingBgpConnectionEndpoint(_client);

  /// `/routing/bgp/evpn` menu endpoints.
  late final RoutingBgpEvpnEndpoint routingBgpEvpn = RoutingBgpEvpnEndpoint(
    _client,
  );

  /// `/routing/bgp/instance` menu endpoints.
  late final RoutingBgpInstanceEndpoint routingBgpInstance =
      RoutingBgpInstanceEndpoint(_client);

  /// `/routing/bgp/session` menu endpoints.
  late final RoutingBgpSessionEndpoint routingBgpSession =
      RoutingBgpSessionEndpoint(_client);

  /// `/routing/bgp/session/clear` menu endpoints.
  late final RoutingBgpSessionClearEndpoint routingBgpSessionClear =
      RoutingBgpSessionClearEndpoint(_client);

  /// `/routing/bgp/session/dump-saved-advertisements` menu endpoints.
  late final RoutingBgpSessionDumpSavedAdvertisementsEndpoint
  routingBgpSessionDumpSavedAdvertisements =
      RoutingBgpSessionDumpSavedAdvertisementsEndpoint(_client);

  /// `/routing/bgp/session/resend` menu endpoints.
  late final RoutingBgpSessionResendEndpoint routingBgpSessionResend =
      RoutingBgpSessionResendEndpoint(_client);

  /// `/routing/bgp/template` menu endpoints.
  late final RoutingBgpTemplateEndpoint routingBgpTemplate =
      RoutingBgpTemplateEndpoint(_client);

  /// `/routing/bgp/vpls` menu endpoints.
  late final RoutingBgpVplsEndpoint routingBgpVpls = RoutingBgpVplsEndpoint(
    _client,
  );

  /// `/routing/bgp/vpn` menu endpoints.
  late final RoutingBgpVpnEndpoint routingBgpVpn = RoutingBgpVpnEndpoint(
    _client,
  );

  /// `/routing/discourse` menu endpoints.
  late final RoutingDiscourseEndpoint routingDiscourse =
      RoutingDiscourseEndpoint(_client);

  /// `/routing/fantasy` menu endpoints.
  late final RoutingFantasyEndpoint routingFantasy = RoutingFantasyEndpoint(
    _client,
  );

  /// `/routing/filter` menu endpoints.
  late final RoutingFilterEndpoint routingFilter = RoutingFilterEndpoint(
    _client,
  );

  /// `/routing/filter/chain` menu endpoints.
  late final RoutingFilterChainEndpoint routingFilterChain =
      RoutingFilterChainEndpoint(_client);

  /// `/routing/filter/community-ext-list` menu endpoints.
  late final RoutingFilterCommunityExtListEndpoint
  routingFilterCommunityExtList = RoutingFilterCommunityExtListEndpoint(
    _client,
  );

  /// `/routing/filter/community-large-list` menu endpoints.
  late final RoutingFilterCommunityLargeListEndpoint
  routingFilterCommunityLargeList = RoutingFilterCommunityLargeListEndpoint(
    _client,
  );

  /// `/routing/filter/community-list` menu endpoints.
  late final RoutingFilterCommunityListEndpoint routingFilterCommunityList =
      RoutingFilterCommunityListEndpoint(_client);

  /// `/routing/filter/filter-wizard` menu endpoints.
  late final RoutingFilterFilterWizardEndpoint routingFilterFilterWizard =
      RoutingFilterFilterWizardEndpoint(_client);

  /// `/routing/filter/num-list` menu endpoints.
  late final RoutingFilterNumListEndpoint routingFilterNumList =
      RoutingFilterNumListEndpoint(_client);

  /// `/routing/filter/rule` menu endpoints.
  late final RoutingFilterRuleEndpoint routingFilterRule =
      RoutingFilterRuleEndpoint(_client);

  /// `/routing/filter/select-rule` menu endpoints.
  late final RoutingFilterSelectRuleEndpoint routingFilterSelectRule =
      RoutingFilterSelectRuleEndpoint(_client);

  /// `/routing/filter/sync` menu endpoints.
  late final RoutingFilterSyncEndpoint routingFilterSync =
      RoutingFilterSyncEndpoint(_client);

  /// `/routing/filter/test-as-path-regexp` menu endpoints.
  late final RoutingFilterTestAsPathRegexpEndpoint
  routingFilterTestAsPathRegexp = RoutingFilterTestAsPathRegexpEndpoint(
    _client,
  );

  /// `/routing/gmp` menu endpoints.
  late final RoutingGmpEndpoint routingGmp = RoutingGmpEndpoint(_client);

  /// `/routing/id` menu endpoints.
  late final RoutingIdEndpoint routingId = RoutingIdEndpoint(_client);

  /// `/routing/igmp-proxy` menu endpoints.
  late final RoutingIgmpProxyEndpoint routingIgmpProxy =
      RoutingIgmpProxyEndpoint(_client);

  /// `/routing/igmp-proxy/interface` menu endpoints.
  late final RoutingIgmpProxyInterfaceEndpoint routingIgmpProxyInterface =
      RoutingIgmpProxyInterfaceEndpoint(_client);

  /// `/routing/igmp-proxy/mfc` menu endpoints.
  late final RoutingIgmpProxyMfcEndpoint routingIgmpProxyMfc =
      RoutingIgmpProxyMfcEndpoint(_client);

  /// `/routing/isis` menu endpoints.
  late final RoutingIsisEndpoint routingIsis = RoutingIsisEndpoint(_client);

  /// `/routing/isis/instance` menu endpoints.
  late final RoutingIsisInstanceEndpoint routingIsisInstance =
      RoutingIsisInstanceEndpoint(_client);

  /// `/routing/isis/interface` menu endpoints.
  late final RoutingIsisInterfaceEndpoint routingIsisInterface =
      RoutingIsisInterfaceEndpoint(_client);

  /// `/routing/isis/interface-template` menu endpoints.
  late final RoutingIsisInterfaceTemplateEndpoint routingIsisInterfaceTemplate =
      RoutingIsisInterfaceTemplateEndpoint(_client);

  /// `/routing/isis/lsp` menu endpoints.
  late final RoutingIsisLspEndpoint routingIsisLsp = RoutingIsisLspEndpoint(
    _client,
  );

  /// `/routing/isis/neighbor` menu endpoints.
  late final RoutingIsisNeighborEndpoint routingIsisNeighbor =
      RoutingIsisNeighborEndpoint(_client);

  /// `/routing/nexthop` menu endpoints.
  late final RoutingNexthopEndpoint routingNexthop = RoutingNexthopEndpoint(
    _client,
  );

  /// `/routing/nexthop/dump-dot` menu endpoints.
  late final RoutingNexthopDumpDotEndpoint routingNexthopDumpDot =
      RoutingNexthopDumpDotEndpoint(_client);

  /// `/routing/ospf` menu endpoints.
  late final RoutingOspfEndpoint routingOspf = RoutingOspfEndpoint(_client);

  /// `/routing/ospf/area` menu endpoints.
  late final RoutingOspfAreaEndpoint routingOspfArea = RoutingOspfAreaEndpoint(
    _client,
  );

  /// `/routing/ospf/area/range` menu endpoints.
  late final RoutingOspfAreaRangeEndpoint routingOspfAreaRange =
      RoutingOspfAreaRangeEndpoint(_client);

  /// `/routing/ospf/instance` menu endpoints.
  late final RoutingOspfInstanceEndpoint routingOspfInstance =
      RoutingOspfInstanceEndpoint(_client);

  /// `/routing/ospf/interface` menu endpoints.
  late final RoutingOspfInterfaceEndpoint routingOspfInterface =
      RoutingOspfInterfaceEndpoint(_client);

  /// `/routing/ospf/interface-template` menu endpoints.
  late final RoutingOspfInterfaceTemplateEndpoint routingOspfInterfaceTemplate =
      RoutingOspfInterfaceTemplateEndpoint(_client);

  /// `/routing/ospf/lsa` menu endpoints.
  late final RoutingOspfLsaEndpoint routingOspfLsa = RoutingOspfLsaEndpoint(
    _client,
  );

  /// `/routing/ospf/neighbor` menu endpoints.
  late final RoutingOspfNeighborEndpoint routingOspfNeighbor =
      RoutingOspfNeighborEndpoint(_client);

  /// `/routing/ospf/static-neighbor` menu endpoints.
  late final RoutingOspfStaticNeighborEndpoint routingOspfStaticNeighbor =
      RoutingOspfStaticNeighborEndpoint(_client);

  /// `/routing/pimsm` menu endpoints.
  late final RoutingPimsmEndpoint routingPimsm = RoutingPimsmEndpoint(_client);

  /// `/routing/pimsm/bsr` menu endpoints.
  late final RoutingPimsmBsrEndpoint routingPimsmBsr = RoutingPimsmBsrEndpoint(
    _client,
  );

  /// `/routing/pimsm/bsr/candidate` menu endpoints.
  late final RoutingPimsmBsrCandidateEndpoint routingPimsmBsrCandidate =
      RoutingPimsmBsrCandidateEndpoint(_client);

  /// `/routing/pimsm/bsr/rp-candidate` menu endpoints.
  late final RoutingPimsmBsrRpCandidateEndpoint routingPimsmBsrRpCandidate =
      RoutingPimsmBsrRpCandidateEndpoint(_client);

  /// `/routing/pimsm/bsr/rp-set` menu endpoints.
  late final RoutingPimsmBsrRpSetEndpoint routingPimsmBsrRpSet =
      RoutingPimsmBsrRpSetEndpoint(_client);

  /// `/routing/pimsm/igmp-interface-template` menu endpoints.
  late final RoutingPimsmIgmpInterfaceTemplateEndpoint
  routingPimsmIgmpInterfaceTemplate = RoutingPimsmIgmpInterfaceTemplateEndpoint(
    _client,
  );

  /// `/routing/pimsm/instance` menu endpoints.
  late final RoutingPimsmInstanceEndpoint routingPimsmInstance =
      RoutingPimsmInstanceEndpoint(_client);

  /// `/routing/pimsm/interface` menu endpoints.
  late final RoutingPimsmInterfaceEndpoint routingPimsmInterface =
      RoutingPimsmInterfaceEndpoint(_client);

  /// `/routing/pimsm/interface-template` menu endpoints.
  late final RoutingPimsmInterfaceTemplateEndpoint
  routingPimsmInterfaceTemplate = RoutingPimsmInterfaceTemplateEndpoint(
    _client,
  );

  /// `/routing/pimsm/neighbor` menu endpoints.
  late final RoutingPimsmNeighborEndpoint routingPimsmNeighbor =
      RoutingPimsmNeighborEndpoint(_client);

  /// `/routing/pimsm/static-rp` menu endpoints.
  late final RoutingPimsmStaticRpEndpoint routingPimsmStaticRp =
      RoutingPimsmStaticRpEndpoint(_client);

  /// `/routing/pimsm/uib-g` menu endpoints.
  late final RoutingPimsmUibGEndpoint routingPimsmUibG =
      RoutingPimsmUibGEndpoint(_client);

  /// `/routing/pimsm/uib-sg` menu endpoints.
  late final RoutingPimsmUibSgEndpoint routingPimsmUibSg =
      RoutingPimsmUibSgEndpoint(_client);

  /// `/routing/rip` menu endpoints.
  late final RoutingRipEndpoint routingRip = RoutingRipEndpoint(_client);

  /// `/routing/rip/instance` menu endpoints.
  late final RoutingRipInstanceEndpoint routingRipInstance =
      RoutingRipInstanceEndpoint(_client);

  /// `/routing/rip/interface` menu endpoints.
  late final RoutingRipInterfaceEndpoint routingRipInterface =
      RoutingRipInterfaceEndpoint(_client);

  /// `/routing/rip/interface-template` menu endpoints.
  late final RoutingRipInterfaceTemplateEndpoint routingRipInterfaceTemplate =
      RoutingRipInterfaceTemplateEndpoint(_client);

  /// `/routing/rip/keys` menu endpoints.
  late final RoutingRipKeysEndpoint routingRipKeys = RoutingRipKeysEndpoint(
    _client,
  );

  /// `/routing/rip/neighbor` menu endpoints.
  late final RoutingRipNeighborEndpoint routingRipNeighbor =
      RoutingRipNeighborEndpoint(_client);

  /// `/routing/rip/static-neighbor` menu endpoints.
  late final RoutingRipStaticNeighborEndpoint routingRipStaticNeighbor =
      RoutingRipStaticNeighborEndpoint(_client);

  /// `/routing/route` menu endpoints.
  late final RoutingRouteEndpoint routingRoute = RoutingRouteEndpoint(_client);

  /// `/routing/rpki` menu endpoints.
  late final RoutingRpkiEndpoint routingRpki = RoutingRpkiEndpoint(_client);

  /// `/routing/rpki/rpki-check` menu endpoints.
  late final RoutingRpkiRpkiCheckEndpoint routingRpkiRpkiCheck =
      RoutingRpkiRpkiCheckEndpoint(_client);

  /// `/routing/rpki/rpki-query` menu endpoints.
  late final RoutingRpkiRpkiQueryEndpoint routingRpkiRpkiQuery =
      RoutingRpkiRpkiQueryEndpoint(_client);

  /// `/routing/rpki/session` menu endpoints.
  late final RoutingRpkiSessionEndpoint routingRpkiSession =
      RoutingRpkiSessionEndpoint(_client);

  /// `/routing/rule` menu endpoints.
  late final RoutingRuleEndpoint routingRule = RoutingRuleEndpoint(_client);

  /// `/routing/settings` menu endpoints.
  late final RoutingSettingsEndpoint routingSettings = RoutingSettingsEndpoint(
    _client,
  );

  /// `/routing/stats/memory` menu endpoints.
  late final RoutingStatsMemoryEndpoint routingStatsMemory =
      RoutingStatsMemoryEndpoint(_client);

  /// `/routing/stats/origin` menu endpoints.
  late final RoutingStatsOriginEndpoint routingStatsOrigin =
      RoutingStatsOriginEndpoint(_client);

  /// `/routing/stats/pcap` menu endpoints.
  late final RoutingStatsPcapEndpoint routingStatsPcap =
      RoutingStatsPcapEndpoint(_client);

  /// `/routing/stats/process` menu endpoints.
  late final RoutingStatsProcessEndpoint routingStatsProcess =
      RoutingStatsProcessEndpoint(_client);

  /// `/routing/stats/process/kill` menu endpoints.
  late final RoutingStatsProcessKillEndpoint routingStatsProcessKill =
      RoutingStatsProcessKillEndpoint(_client);

  /// `/routing/stats/step` menu endpoints.
  late final RoutingStatsStepEndpoint routingStatsStep =
      RoutingStatsStepEndpoint(_client);

  /// `/routing/table` menu endpoints.
  late final RoutingTableEndpoint routingTable = RoutingTableEndpoint(_client);
}
