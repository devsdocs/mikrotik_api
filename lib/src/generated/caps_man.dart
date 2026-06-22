/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : caps-man
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/caps-man`.
///
/// See: [RouterOS Manual — CAPsMAN](https://help.mikrotik.com/docs/spaces/ROS/pages/7962638/CAPsMAN)
class CapsManEndpoint {
  final MikrotikClient _client;
  const CapsManEndpoint(this._client);

  /// Calls `POST /caps-man/export` — export.
  ///
  /// See: [RouterOS Manual — CAPsMAN](https://help.mikrotik.com/docs/spaces/ROS/pages/7962638/CAPsMAN)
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
      '/caps-man/export',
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

/// Typed endpoints for `/caps-man/aaa`.
class CapsManAaaEndpoint {
  final MikrotikClient _client;
  const CapsManAaaEndpoint(this._client);

  /// Lists all records from `/caps-man/aaa`.
  ///
  /// Equivalent to `GET /caps-man/aaa`.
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
    return _client.print('/caps-man/aaa', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/aaa/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/aaa', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/caps-man/aaa/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'mac', 'mac:ssid', 'ssid'
    String? calledFormat,

    /// time interval
    /// Allowed: 'disabled'
    String? interimUpdate,

    /// time interval
    /// Allowed: 'disabled'
    String? macCaching,

    /// string value
    String? macFormat,

    /// Allowed: 'as-username', 'as-username-and-password'
    String? macMode,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/aaa', itemId, <String, String>{
      'called-format': ?calledFormat,
      'interim-update': ?interimUpdate,
      'mac-caching': ?macCaching,
      'mac-format': ?macFormat,
      'mac-mode': ?macMode,
      ...extra,
    });
  }

  /// Calls `POST /caps-man/aaa/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'called-format', 'interim-update', 'mac-caching', 'mac-format', 'mac-mode'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/aaa/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /caps-man/aaa/export` — export.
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
      '/caps-man/aaa/export',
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

  /// Calls `POST /caps-man/aaa/print` — print.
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
      '/caps-man/aaa/print',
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

  /// Calls `POST /caps-man/aaa/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'mac', 'mac:ssid', 'ssid'
    String? calledFormat,

    /// time interval
    /// Allowed: 'disabled'
    String? interimUpdate,

    /// time interval
    /// Allowed: 'disabled'
    String? macCaching,

    /// string value
    String? macFormat,

    /// Allowed: 'as-username', 'as-username-and-password'
    String? macMode,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/aaa/reset',
      params: <String, String>{
        'called-format': ?calledFormat,
        'interim-update': ?interimUpdate,
        'mac-caching': ?macCaching,
        'mac-format': ?macFormat,
        'mac-mode': ?macMode,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/access-list`.
class CapsManAccessListEndpoint {
  final MikrotikClient _client;
  const CapsManAccessListEndpoint(this._client);

  /// Lists all records from `/caps-man/access-list`.
  ///
  /// Equivalent to `GET /caps-man/access-list`.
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
      '/caps-man/access-list',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/caps-man/access-list/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/access-list', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/access-list`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'accept', 'query-radius', 'reject'
    String? action,

    /// time interval
    /// Allowed: 'always'
    String? allowSignalOutOfRange,
    String? apTxLimit,

    /// Allowed: 'no', 'yes'
    String? clientToClientForwarding,
    String? clientTxLimit,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'any', 'all', 'dynamic', 'none', 'static'
    String? interface$,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddressMask,
    String? placeBefore,

    /// string value
    String? privatePassphrase,

    /// Allowed: 'no', 'yes'
    String? radiusAccounting,
    String? signalRange,

    /// string value
    String? ssidRegexp,

    /// 0s..1d    (time interval)
    String? time,
    String? vlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? vlanMode,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/access-list', <String, String>{
      'action': ?action,
      'allow-signal-out-of-range': ?allowSignalOutOfRange,
      'ap-tx-limit': ?apTxLimit,
      'client-to-client-forwarding': ?clientToClientForwarding,
      'client-tx-limit': ?clientTxLimit,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'mac-address': ?macAddress,
      'mac-address-mask': ?macAddressMask,
      'place-before': ?placeBefore,
      'private-passphrase': ?privatePassphrase,
      'radius-accounting': ?radiusAccounting,
      'signal-range': ?signalRange,
      'ssid-regexp': ?ssidRegexp,
      'time': ?time,
      'vlan-id': ?vlanId,
      'vlan-mode': ?vlanMode,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/access-list/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'accept', 'query-radius', 'reject'
    String? action,

    /// time interval
    /// Allowed: 'always'
    String? allowSignalOutOfRange,
    String? apTxLimit,

    /// Allowed: 'no', 'yes'
    String? clientToClientForwarding,
    String? clientTxLimit,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'any', 'all', 'dynamic', 'none', 'static'
    String? interface$,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddressMask,
    String? numbers,

    /// string value
    String? privatePassphrase,

    /// Allowed: 'no', 'yes'
    String? radiusAccounting,
    String? signalRange,

    /// string value
    String? ssidRegexp,

    /// 0s..1d    (time interval)
    String? time,
    String? vlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? vlanMode,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/access-list', itemId, <String, String>{
      'action': ?action,
      'allow-signal-out-of-range': ?allowSignalOutOfRange,
      'ap-tx-limit': ?apTxLimit,
      'client-to-client-forwarding': ?clientToClientForwarding,
      'client-tx-limit': ?clientTxLimit,
      'comment': ?comment,
      'disabled': ?disabled,
      'interface': ?interface$,
      'mac-address': ?macAddress,
      'mac-address-mask': ?macAddressMask,
      'numbers': ?numbers,
      'private-passphrase': ?privatePassphrase,
      'radius-accounting': ?radiusAccounting,
      'signal-range': ?signalRange,
      'ssid-regexp': ?ssidRegexp,
      'time': ?time,
      'vlan-id': ?vlanId,
      'vlan-mode': ?vlanMode,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/access-list`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/access-list', itemId);
  }

  /// Calls `POST /caps-man/access-list/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/access-list/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/access-list/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'allow-signal-out-of-range', 'ap-tx-limit', 'client-to-client-forwarding', 'client-tx-limit', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/access-list/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/access-list/export` — export.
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
      '/caps-man/access-list/export',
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

  /// Calls `POST /caps-man/access-list/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/access-list/move` — move.
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/access-list/print` — print.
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

    /// Allowed: 'about', 'action', 'allow-signal-out-of-range', 'ap-tx-limit', 'client-to-client-forwarding', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'allow-signal-out-of-range', 'ap-tx-limit', 'client-to-client-forwarding', …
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
      '/caps-man/access-list/print',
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

  /// Calls `POST /caps-man/access-list/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'accept', 'query-radius', 'reject'
    String? action,

    /// time interval
    /// Allowed: 'always'
    String? allowSignalOutOfRange,
    String? apTxLimit,

    /// Allowed: 'no', 'yes'
    String? clientToClientForwarding,
    String? clientTxLimit,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'any', 'all', 'dynamic', 'none', 'static'
    String? interface$,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddressMask,
    String? numbers,

    /// string value
    String? privatePassphrase,

    /// Allowed: 'no', 'yes'
    String? radiusAccounting,
    String? signalRange,

    /// string value
    String? ssidRegexp,

    /// 0s..1d    (time interval)
    String? time,
    String? vlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? vlanMode,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/reset',
      params: <String, String>{
        'action': ?action,
        'allow-signal-out-of-range': ?allowSignalOutOfRange,
        'ap-tx-limit': ?apTxLimit,
        'client-to-client-forwarding': ?clientToClientForwarding,
        'client-tx-limit': ?clientTxLimit,
        'comment': ?comment,
        'disabled': ?disabled,
        'interface': ?interface$,
        'mac-address': ?macAddress,
        'mac-address-mask': ?macAddressMask,
        'numbers': ?numbers,
        'private-passphrase': ?privatePassphrase,
        'radius-accounting': ?radiusAccounting,
        'signal-range': ?signalRange,
        'ssid-regexp': ?ssidRegexp,
        'time': ?time,
        'vlan-id': ?vlanId,
        'vlan-mode': ?vlanMode,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/access-list/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'action', 'allow-signal-out-of-range', 'ap-tx-limit', 'client-to-client-forwarding', 'client-tx-limit', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/access-list/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/actual-interface-configuration`.
class CapsManActualInterfaceConfigurationEndpoint {
  final MikrotikClient _client;
  const CapsManActualInterfaceConfigurationEndpoint(this._client);

  /// Lists all records from `/caps-man/actual-interface-configuration`.
  ///
  /// Equivalent to `GET /caps-man/actual-interface-configuration`.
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
      '/caps-man/actual-interface-configuration',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/caps-man/actual-interface-configuration/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/caps-man/actual-interface-configuration',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/caps-man/actual-interface-configuration/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,

    /// time interval
    /// Allowed: 'auto'
    String? arpTimeout,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? configurationCountry,

    /// 0s..15s    (time interval)
    String? configurationDisconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? configurationDistance,

    /// 0s..15s    (time interval)
    String? configurationFrameLifetime,

    /// Allowed: 'any', 'long'
    String? configurationGuardInterval,

    /// Allowed: 'no', 'yes'
    String? configurationHideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? configurationHwProtectionMode,
    String? configurationHwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? configurationInstallation,

    /// Allowed: 'enabled', 'disabled'
    String? configurationKeepaliveFrames,
    String? configurationLoadBalancingGroup,
    String? configurationMaxStaCount,

    /// Allowed: 'ap'
    String? configurationMode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? configurationMulticastHelper,

    /// 0|1|2|3[,ConfigurationRxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationRxChains,

    /// string value, max length 32
    String? configurationSsid,

    /// 0|1|2|3[,ConfigurationTxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationTxChains,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// Allowed: 'no', 'yes'
    String? disableRunningCheck,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? l2mtu,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// Allowed: 'none'
    String? masterInterface,
    String? mtu,

    /// string value
    String? name,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/actual-interface-configuration', itemId, <
      String,
      String
    >{
      'arp': ?arp,
      'arp-timeout': ?arpTimeout,
      'channel.band': ?channelBand,
      'channel.control-channel-width': ?channelControlChannelWidth,
      'channel.extension-channel': ?channelExtensionChannel,
      'channel.frequency': ?channelFrequency,
      'channel.reselect-interval': ?channelReselectInterval,
      'channel.save-selected': ?channelSaveSelected,
      'channel.secondary-frequency': ?channelSecondaryFrequency,
      'channel.skip-dfs-channels': ?channelSkipDfsChannels,
      'channel.tx-power': ?channelTxPower,
      'comment': ?comment,
      'configuration.country': ?configurationCountry,
      'configuration.disconnect-timeout': ?configurationDisconnectTimeout,
      'configuration.distance': ?configurationDistance,
      'configuration.frame-lifetime': ?configurationFrameLifetime,
      'configuration.guard-interval': ?configurationGuardInterval,
      'configuration.hide-ssid': ?configurationHideSsid,
      'configuration.hw-protection-mode': ?configurationHwProtectionMode,
      'configuration.hw-retries': ?configurationHwRetries,
      'configuration.installation': ?configurationInstallation,
      'configuration.keepalive-frames': ?configurationKeepaliveFrames,
      'configuration.load-balancing-group': ?configurationLoadBalancingGroup,
      'configuration.max-sta-count': ?configurationMaxStaCount,
      'configuration.mode': ?configurationMode,
      'configuration.multicast-helper': ?configurationMulticastHelper,
      'configuration.rx-chains': ?configurationRxChains,
      'configuration.ssid': ?configurationSsid,
      'configuration.tx-chains': ?configurationTxChains,
      'datapath.bridge': ?datapathBridge,
      'datapath.bridge-cost': ?datapathBridgeCost,
      'datapath.bridge-horizon': ?datapathBridgeHorizon,
      'datapath.client-to-client-forwarding': ?datapathClientToClientForwarding,
      'datapath.interface-list': ?datapathInterfaceList,
      'datapath.local-forwarding': ?datapathLocalForwarding,
      'datapath.openflow-switch': ?datapathOpenflowSwitch,
      'datapath.vlan-id': ?datapathVlanId,
      'datapath.vlan-mode': ?datapathVlanMode,
      'disable-running-check': ?disableRunningCheck,
      'disabled': ?disabled,
      'l2mtu': ?l2mtu,
      'mac-address': ?macAddress,
      'master-interface': ?masterInterface,
      'mtu': ?mtu,
      'name': ?name,
      'numbers': ?numbers,
      'radio-mac': ?radioMac,
      'security.authentication-types': ?securityAuthenticationTypes,
      'security.disable-pmkid': ?securityDisablePmkid,
      'security.eap-methods': ?securityEapMethods,
      'security.eap-radius-accounting': ?securityEapRadiusAccounting,
      'security.encryption': ?securityEncryption,
      'security.group-encryption': ?securityGroupEncryption,
      'security.group-key-update': ?securityGroupKeyUpdate,
      'security.passphrase': ?securityPassphrase,
      'security.tls-certificate': ?securityTlsCertificate,
      'security.tls-mode': ?securityTlsMode,
      ...extra,
    });
  }

  /// Calls `POST /caps-man/actual-interface-configuration/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/actual-interface-configuration/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/actual-interface-configuration/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/actual-interface-configuration/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/actual-interface-configuration/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'arp', 'arp-timeout', 'channel.band', 'channel.control-channel-width', 'channel.extension-channel', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/actual-interface-configuration/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/actual-interface-configuration/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/actual-interface-configuration/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/actual-interface-configuration/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/actual-interface-configuration/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/actual-interface-configuration/print` — print.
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

    /// Allowed: 'about', 'arp', 'arp-timeout', 'bound', 'channel.band', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'arp', 'arp-timeout', 'bound', 'channel.band', …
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
      '/caps-man/actual-interface-configuration/print',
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

  /// Calls `POST /caps-man/actual-interface-configuration/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,

    /// time interval
    /// Allowed: 'auto'
    String? arpTimeout,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? configurationCountry,

    /// 0s..15s    (time interval)
    String? configurationDisconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? configurationDistance,

    /// 0s..15s    (time interval)
    String? configurationFrameLifetime,

    /// Allowed: 'any', 'long'
    String? configurationGuardInterval,

    /// Allowed: 'no', 'yes'
    String? configurationHideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? configurationHwProtectionMode,
    String? configurationHwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? configurationInstallation,

    /// Allowed: 'enabled', 'disabled'
    String? configurationKeepaliveFrames,
    String? configurationLoadBalancingGroup,
    String? configurationMaxStaCount,

    /// Allowed: 'ap'
    String? configurationMode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? configurationMulticastHelper,

    /// 0|1|2|3[,ConfigurationRxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationRxChains,

    /// string value, max length 32
    String? configurationSsid,

    /// 0|1|2|3[,ConfigurationTxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationTxChains,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// Allowed: 'no', 'yes'
    String? disableRunningCheck,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? l2mtu,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// Allowed: 'none'
    String? masterInterface,
    String? mtu,

    /// string value
    String? name,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/actual-interface-configuration/reset',
      params: <String, String>{
        'arp': ?arp,
        'arp-timeout': ?arpTimeout,
        'channel.band': ?channelBand,
        'channel.control-channel-width': ?channelControlChannelWidth,
        'channel.extension-channel': ?channelExtensionChannel,
        'channel.frequency': ?channelFrequency,
        'channel.reselect-interval': ?channelReselectInterval,
        'channel.save-selected': ?channelSaveSelected,
        'channel.secondary-frequency': ?channelSecondaryFrequency,
        'channel.skip-dfs-channels': ?channelSkipDfsChannels,
        'channel.tx-power': ?channelTxPower,
        'comment': ?comment,
        'configuration.country': ?configurationCountry,
        'configuration.disconnect-timeout': ?configurationDisconnectTimeout,
        'configuration.distance': ?configurationDistance,
        'configuration.frame-lifetime': ?configurationFrameLifetime,
        'configuration.guard-interval': ?configurationGuardInterval,
        'configuration.hide-ssid': ?configurationHideSsid,
        'configuration.hw-protection-mode': ?configurationHwProtectionMode,
        'configuration.hw-retries': ?configurationHwRetries,
        'configuration.installation': ?configurationInstallation,
        'configuration.keepalive-frames': ?configurationKeepaliveFrames,
        'configuration.load-balancing-group': ?configurationLoadBalancingGroup,
        'configuration.max-sta-count': ?configurationMaxStaCount,
        'configuration.mode': ?configurationMode,
        'configuration.multicast-helper': ?configurationMulticastHelper,
        'configuration.rx-chains': ?configurationRxChains,
        'configuration.ssid': ?configurationSsid,
        'configuration.tx-chains': ?configurationTxChains,
        'datapath.bridge': ?datapathBridge,
        'datapath.bridge-cost': ?datapathBridgeCost,
        'datapath.bridge-horizon': ?datapathBridgeHorizon,
        'datapath.client-to-client-forwarding':
            ?datapathClientToClientForwarding,
        'datapath.interface-list': ?datapathInterfaceList,
        'datapath.local-forwarding': ?datapathLocalForwarding,
        'datapath.openflow-switch': ?datapathOpenflowSwitch,
        'datapath.vlan-id': ?datapathVlanId,
        'datapath.vlan-mode': ?datapathVlanMode,
        'disable-running-check': ?disableRunningCheck,
        'disabled': ?disabled,
        'l2mtu': ?l2mtu,
        'mac-address': ?macAddress,
        'master-interface': ?masterInterface,
        'mtu': ?mtu,
        'name': ?name,
        'numbers': ?numbers,
        'radio-mac': ?radioMac,
        'security.authentication-types': ?securityAuthenticationTypes,
        'security.disable-pmkid': ?securityDisablePmkid,
        'security.eap-methods': ?securityEapMethods,
        'security.eap-radius-accounting': ?securityEapRadiusAccounting,
        'security.encryption': ?securityEncryption,
        'security.group-encryption': ?securityGroupEncryption,
        'security.group-key-update': ?securityGroupKeyUpdate,
        'security.passphrase': ?securityPassphrase,
        'security.tls-certificate': ?securityTlsCertificate,
        'security.tls-mode': ?securityTlsMode,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/actual-interface-configuration/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'channel.band', 'channel.control-channel-width', 'channel.extension-channel', 'channel.frequency', 'channel.reselect-interval', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/actual-interface-configuration/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/channel`.
class CapsManChannelEndpoint {
  final MikrotikClient _client;
  const CapsManChannelEndpoint(this._client);

  /// Lists all records from `/caps-man/channel`.
  ///
  /// Equivalent to `GET /caps-man/channel`.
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
    return _client.print('/caps-man/channel', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/channel/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/channel', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/channel`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? band,

    /// string value
    String? comment,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? controlChannelWidth,
    String? copyFrom,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? extensionChannel,
    String? frequency,

    /// string value
    String? name,

    /// 1s..42w6d    (time interval)
    String? reselectInterval,

    /// Allowed: 'no', 'yes'
    String? saveSelected,

    /// Allowed: 'disabled', ','
    String? secondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? skipDfsChannels,
    String? txPower,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/channel', <String, String>{
      'band': ?band,
      'comment': ?comment,
      'control-channel-width': ?controlChannelWidth,
      'copy-from': ?copyFrom,
      'extension-channel': ?extensionChannel,
      'frequency': ?frequency,
      'name': ?name,
      'reselect-interval': ?reselectInterval,
      'save-selected': ?saveSelected,
      'secondary-frequency': ?secondaryFrequency,
      'skip-dfs-channels': ?skipDfsChannels,
      'tx-power': ?txPower,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/channel/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? band,

    /// string value
    String? comment,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? controlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? extensionChannel,
    String? frequency,

    /// string value
    String? name,
    String? numbers,

    /// 1s..42w6d    (time interval)
    String? reselectInterval,

    /// Allowed: 'no', 'yes'
    String? saveSelected,

    /// Allowed: 'disabled', ','
    String? secondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? skipDfsChannels,
    String? txPower,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/channel', itemId, <String, String>{
      'band': ?band,
      'comment': ?comment,
      'control-channel-width': ?controlChannelWidth,
      'extension-channel': ?extensionChannel,
      'frequency': ?frequency,
      'name': ?name,
      'numbers': ?numbers,
      'reselect-interval': ?reselectInterval,
      'save-selected': ?saveSelected,
      'secondary-frequency': ?secondaryFrequency,
      'skip-dfs-channels': ?skipDfsChannels,
      'tx-power': ?txPower,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/channel`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/channel', itemId);
  }

  /// Calls `POST /caps-man/channel/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/channel/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/channel/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'band', 'comment', 'control-channel-width', 'extension-channel', 'frequency', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/channel/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/channel/export` — export.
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
      '/caps-man/channel/export',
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

  /// Calls `POST /caps-man/channel/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/channel/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/channel/print` — print.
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

    /// Allowed: 'about', 'band', 'comment', 'control-channel-width', 'extension-channel', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'band', 'comment', 'control-channel-width', 'extension-channel', …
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
      '/caps-man/channel/print',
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

  /// Calls `POST /caps-man/channel/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? band,

    /// string value
    String? comment,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? controlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? extensionChannel,
    String? frequency,

    /// string value
    String? name,
    String? numbers,

    /// 1s..42w6d    (time interval)
    String? reselectInterval,

    /// Allowed: 'no', 'yes'
    String? saveSelected,

    /// Allowed: 'disabled', ','
    String? secondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? skipDfsChannels,
    String? txPower,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/channel/reset',
      params: <String, String>{
        'band': ?band,
        'comment': ?comment,
        'control-channel-width': ?controlChannelWidth,
        'extension-channel': ?extensionChannel,
        'frequency': ?frequency,
        'name': ?name,
        'numbers': ?numbers,
        'reselect-interval': ?reselectInterval,
        'save-selected': ?saveSelected,
        'secondary-frequency': ?secondaryFrequency,
        'skip-dfs-channels': ?skipDfsChannels,
        'tx-power': ?txPower,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/channel/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'band', 'control-channel-width', 'extension-channel', 'frequency', 'reselect-interval', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/channel/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/configuration`.
class CapsManConfigurationEndpoint {
  final MikrotikClient _client;
  const CapsManConfigurationEndpoint(this._client);

  /// Lists all records from `/caps-man/configuration`.
  ///
  /// Equivalent to `GET /caps-man/configuration`.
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
      '/caps-man/configuration',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/caps-man/configuration/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/configuration', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/configuration`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? channel,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? country,
    String? datapath,

    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? datapathArp,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,
    String? datapathL2mtu,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathMtu,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// 0s..15s    (time interval)
    String? disconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? distance,

    /// 0s..15s    (time interval)
    String? frameLifetime,

    /// Allowed: 'any', 'long'
    String? guardInterval,

    /// Allowed: 'no', 'yes'
    String? hideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? hwProtectionMode,
    String? hwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? installation,

    /// Allowed: 'enabled', 'disabled'
    String? keepaliveFrames,
    String? loadBalancingGroup,
    String? maxStaCount,

    /// Allowed: 'ap'
    String? mode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? multicastHelper,

    /// string value
    String? name,
    String? rates,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesBasic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesBasic,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtSupportedMcs,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesSupported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesSupported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtSupportedMcs,

    /// 0|1|2|3[,RxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? rxChains,
    String? security,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,

    /// string value, max length 32
    String? ssid,

    /// 0|1|2|3[,TxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? txChains,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/configuration', <String, String>{
      'channel': ?channel,
      'channel.band': ?channelBand,
      'channel.control-channel-width': ?channelControlChannelWidth,
      'channel.extension-channel': ?channelExtensionChannel,
      'channel.frequency': ?channelFrequency,
      'channel.reselect-interval': ?channelReselectInterval,
      'channel.save-selected': ?channelSaveSelected,
      'channel.secondary-frequency': ?channelSecondaryFrequency,
      'channel.skip-dfs-channels': ?channelSkipDfsChannels,
      'channel.tx-power': ?channelTxPower,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'country': ?country,
      'datapath': ?datapath,
      'datapath.arp': ?datapathArp,
      'datapath.bridge': ?datapathBridge,
      'datapath.bridge-cost': ?datapathBridgeCost,
      'datapath.bridge-horizon': ?datapathBridgeHorizon,
      'datapath.client-to-client-forwarding': ?datapathClientToClientForwarding,
      'datapath.interface-list': ?datapathInterfaceList,
      'datapath.l2mtu': ?datapathL2mtu,
      'datapath.local-forwarding': ?datapathLocalForwarding,
      'datapath.mtu': ?datapathMtu,
      'datapath.openflow-switch': ?datapathOpenflowSwitch,
      'datapath.vlan-id': ?datapathVlanId,
      'datapath.vlan-mode': ?datapathVlanMode,
      'disconnect-timeout': ?disconnectTimeout,
      'distance': ?distance,
      'frame-lifetime': ?frameLifetime,
      'guard-interval': ?guardInterval,
      'hide-ssid': ?hideSsid,
      'hw-protection-mode': ?hwProtectionMode,
      'hw-retries': ?hwRetries,
      'installation': ?installation,
      'keepalive-frames': ?keepaliveFrames,
      'load-balancing-group': ?loadBalancingGroup,
      'max-sta-count': ?maxStaCount,
      'mode': ?mode,
      'multicast-helper': ?multicastHelper,
      'name': ?name,
      'rates': ?rates,
      'rates.basic': ?ratesBasic,
      'rates.ht-basic-mcs': ?ratesHtBasicMcs,
      'rates.ht-supported-mcs': ?ratesHtSupportedMcs,
      'rates.supported': ?ratesSupported,
      'rates.vht-basic-mcs': ?ratesVhtBasicMcs,
      'rates.vht-supported-mcs': ?ratesVhtSupportedMcs,
      'rx-chains': ?rxChains,
      'security': ?security,
      'security.authentication-types': ?securityAuthenticationTypes,
      'security.disable-pmkid': ?securityDisablePmkid,
      'security.eap-methods': ?securityEapMethods,
      'security.eap-radius-accounting': ?securityEapRadiusAccounting,
      'security.encryption': ?securityEncryption,
      'security.group-encryption': ?securityGroupEncryption,
      'security.group-key-update': ?securityGroupKeyUpdate,
      'security.passphrase': ?securityPassphrase,
      'security.tls-certificate': ?securityTlsCertificate,
      'security.tls-mode': ?securityTlsMode,
      'ssid': ?ssid,
      'tx-chains': ?txChains,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/configuration/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? channel,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? country,
    String? datapath,

    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? datapathArp,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,
    String? datapathL2mtu,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathMtu,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// 0s..15s    (time interval)
    String? disconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? distance,

    /// 0s..15s    (time interval)
    String? frameLifetime,

    /// Allowed: 'any', 'long'
    String? guardInterval,

    /// Allowed: 'no', 'yes'
    String? hideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? hwProtectionMode,
    String? hwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? installation,

    /// Allowed: 'enabled', 'disabled'
    String? keepaliveFrames,
    String? loadBalancingGroup,
    String? maxStaCount,

    /// Allowed: 'ap'
    String? mode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? multicastHelper,

    /// string value
    String? name,
    String? numbers,
    String? rates,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesBasic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesBasic,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtSupportedMcs,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesSupported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesSupported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtSupportedMcs,

    /// 0|1|2|3[,RxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? rxChains,
    String? security,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,

    /// string value, max length 32
    String? ssid,

    /// 0|1|2|3[,TxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? txChains,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/configuration', itemId, <String, String>{
      'channel': ?channel,
      'channel.band': ?channelBand,
      'channel.control-channel-width': ?channelControlChannelWidth,
      'channel.extension-channel': ?channelExtensionChannel,
      'channel.frequency': ?channelFrequency,
      'channel.reselect-interval': ?channelReselectInterval,
      'channel.save-selected': ?channelSaveSelected,
      'channel.secondary-frequency': ?channelSecondaryFrequency,
      'channel.skip-dfs-channels': ?channelSkipDfsChannels,
      'channel.tx-power': ?channelTxPower,
      'comment': ?comment,
      'country': ?country,
      'datapath': ?datapath,
      'datapath.arp': ?datapathArp,
      'datapath.bridge': ?datapathBridge,
      'datapath.bridge-cost': ?datapathBridgeCost,
      'datapath.bridge-horizon': ?datapathBridgeHorizon,
      'datapath.client-to-client-forwarding': ?datapathClientToClientForwarding,
      'datapath.interface-list': ?datapathInterfaceList,
      'datapath.l2mtu': ?datapathL2mtu,
      'datapath.local-forwarding': ?datapathLocalForwarding,
      'datapath.mtu': ?datapathMtu,
      'datapath.openflow-switch': ?datapathOpenflowSwitch,
      'datapath.vlan-id': ?datapathVlanId,
      'datapath.vlan-mode': ?datapathVlanMode,
      'disconnect-timeout': ?disconnectTimeout,
      'distance': ?distance,
      'frame-lifetime': ?frameLifetime,
      'guard-interval': ?guardInterval,
      'hide-ssid': ?hideSsid,
      'hw-protection-mode': ?hwProtectionMode,
      'hw-retries': ?hwRetries,
      'installation': ?installation,
      'keepalive-frames': ?keepaliveFrames,
      'load-balancing-group': ?loadBalancingGroup,
      'max-sta-count': ?maxStaCount,
      'mode': ?mode,
      'multicast-helper': ?multicastHelper,
      'name': ?name,
      'numbers': ?numbers,
      'rates': ?rates,
      'rates.basic': ?ratesBasic,
      'rates.ht-basic-mcs': ?ratesHtBasicMcs,
      'rates.ht-supported-mcs': ?ratesHtSupportedMcs,
      'rates.supported': ?ratesSupported,
      'rates.vht-basic-mcs': ?ratesVhtBasicMcs,
      'rates.vht-supported-mcs': ?ratesVhtSupportedMcs,
      'rx-chains': ?rxChains,
      'security': ?security,
      'security.authentication-types': ?securityAuthenticationTypes,
      'security.disable-pmkid': ?securityDisablePmkid,
      'security.eap-methods': ?securityEapMethods,
      'security.eap-radius-accounting': ?securityEapRadiusAccounting,
      'security.encryption': ?securityEncryption,
      'security.group-encryption': ?securityGroupEncryption,
      'security.group-key-update': ?securityGroupKeyUpdate,
      'security.passphrase': ?securityPassphrase,
      'security.tls-certificate': ?securityTlsCertificate,
      'security.tls-mode': ?securityTlsMode,
      'ssid': ?ssid,
      'tx-chains': ?txChains,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/configuration`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/configuration', itemId);
  }

  /// Calls `POST /caps-man/configuration/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/configuration/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/configuration/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'channel', 'channel.band', 'channel.control-channel-width', 'channel.extension-channel', 'channel.frequency', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/configuration/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/configuration/export` — export.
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
      '/caps-man/configuration/export',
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

  /// Calls `POST /caps-man/configuration/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/configuration/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/configuration/print` — print.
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

    /// Allowed: 'about', 'channel', 'channel.band', 'channel.control-channel-width', 'channel.extension-channel', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'channel', 'channel.band', 'channel.control-channel-width', 'channel.extension-channel', …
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
      '/caps-man/configuration/print',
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

  /// Calls `POST /caps-man/configuration/reset` — reset.
  Future<RosResponse> reset({
    String? channel,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? country,
    String? datapath,

    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? datapathArp,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,
    String? datapathL2mtu,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathMtu,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// 0s..15s    (time interval)
    String? disconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? distance,

    /// 0s..15s    (time interval)
    String? frameLifetime,

    /// Allowed: 'any', 'long'
    String? guardInterval,

    /// Allowed: 'no', 'yes'
    String? hideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? hwProtectionMode,
    String? hwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? installation,

    /// Allowed: 'enabled', 'disabled'
    String? keepaliveFrames,
    String? loadBalancingGroup,
    String? maxStaCount,

    /// Allowed: 'ap'
    String? mode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? multicastHelper,

    /// string value
    String? name,
    String? numbers,
    String? rates,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesBasic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesBasic,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtSupportedMcs,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesSupported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesSupported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtSupportedMcs,

    /// 0|1|2|3[,RxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? rxChains,
    String? security,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,

    /// string value, max length 32
    String? ssid,

    /// 0|1|2|3[,TxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? txChains,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/configuration/reset',
      params: <String, String>{
        'channel': ?channel,
        'channel.band': ?channelBand,
        'channel.control-channel-width': ?channelControlChannelWidth,
        'channel.extension-channel': ?channelExtensionChannel,
        'channel.frequency': ?channelFrequency,
        'channel.reselect-interval': ?channelReselectInterval,
        'channel.save-selected': ?channelSaveSelected,
        'channel.secondary-frequency': ?channelSecondaryFrequency,
        'channel.skip-dfs-channels': ?channelSkipDfsChannels,
        'channel.tx-power': ?channelTxPower,
        'comment': ?comment,
        'country': ?country,
        'datapath': ?datapath,
        'datapath.arp': ?datapathArp,
        'datapath.bridge': ?datapathBridge,
        'datapath.bridge-cost': ?datapathBridgeCost,
        'datapath.bridge-horizon': ?datapathBridgeHorizon,
        'datapath.client-to-client-forwarding':
            ?datapathClientToClientForwarding,
        'datapath.interface-list': ?datapathInterfaceList,
        'datapath.l2mtu': ?datapathL2mtu,
        'datapath.local-forwarding': ?datapathLocalForwarding,
        'datapath.mtu': ?datapathMtu,
        'datapath.openflow-switch': ?datapathOpenflowSwitch,
        'datapath.vlan-id': ?datapathVlanId,
        'datapath.vlan-mode': ?datapathVlanMode,
        'disconnect-timeout': ?disconnectTimeout,
        'distance': ?distance,
        'frame-lifetime': ?frameLifetime,
        'guard-interval': ?guardInterval,
        'hide-ssid': ?hideSsid,
        'hw-protection-mode': ?hwProtectionMode,
        'hw-retries': ?hwRetries,
        'installation': ?installation,
        'keepalive-frames': ?keepaliveFrames,
        'load-balancing-group': ?loadBalancingGroup,
        'max-sta-count': ?maxStaCount,
        'mode': ?mode,
        'multicast-helper': ?multicastHelper,
        'name': ?name,
        'numbers': ?numbers,
        'rates': ?rates,
        'rates.basic': ?ratesBasic,
        'rates.ht-basic-mcs': ?ratesHtBasicMcs,
        'rates.ht-supported-mcs': ?ratesHtSupportedMcs,
        'rates.supported': ?ratesSupported,
        'rates.vht-basic-mcs': ?ratesVhtBasicMcs,
        'rates.vht-supported-mcs': ?ratesVhtSupportedMcs,
        'rx-chains': ?rxChains,
        'security': ?security,
        'security.authentication-types': ?securityAuthenticationTypes,
        'security.disable-pmkid': ?securityDisablePmkid,
        'security.eap-methods': ?securityEapMethods,
        'security.eap-radius-accounting': ?securityEapRadiusAccounting,
        'security.encryption': ?securityEncryption,
        'security.group-encryption': ?securityGroupEncryption,
        'security.group-key-update': ?securityGroupKeyUpdate,
        'security.passphrase': ?securityPassphrase,
        'security.tls-certificate': ?securityTlsCertificate,
        'security.tls-mode': ?securityTlsMode,
        'ssid': ?ssid,
        'tx-chains': ?txChains,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/configuration/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'channel', 'channel.band', 'channel.control-channel-width', 'channel.extension-channel', 'channel.frequency', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/configuration/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/datapath`.
class CapsManDatapathEndpoint {
  final MikrotikClient _client;
  const CapsManDatapathEndpoint(this._client);

  /// Lists all records from `/caps-man/datapath`.
  ///
  /// Equivalent to `GET /caps-man/datapath`.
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
    return _client.print('/caps-man/datapath', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/datapath/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/datapath', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/datapath`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,
    String? bridge,
    String? bridgeCost,

    /// Allowed: 'none'
    String? bridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? clientToClientForwarding,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? interfaceList,
    String? l2mtu,

    /// Allowed: 'no', 'yes'
    String? localForwarding,
    String? mtu,

    /// string value
    String? name,
    String? openflowSwitch,
    String? vlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? vlanMode,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/datapath', <String, String>{
      'arp': ?arp,
      'bridge': ?bridge,
      'bridge-cost': ?bridgeCost,
      'bridge-horizon': ?bridgeHorizon,
      'client-to-client-forwarding': ?clientToClientForwarding,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'interface-list': ?interfaceList,
      'l2mtu': ?l2mtu,
      'local-forwarding': ?localForwarding,
      'mtu': ?mtu,
      'name': ?name,
      'openflow-switch': ?openflowSwitch,
      'vlan-id': ?vlanId,
      'vlan-mode': ?vlanMode,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/datapath/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,
    String? bridge,
    String? bridgeCost,

    /// Allowed: 'none'
    String? bridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? clientToClientForwarding,

    /// string value
    String? comment,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? interfaceList,
    String? l2mtu,

    /// Allowed: 'no', 'yes'
    String? localForwarding,
    String? mtu,

    /// string value
    String? name,
    String? numbers,
    String? openflowSwitch,
    String? vlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? vlanMode,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/datapath', itemId, <String, String>{
      'arp': ?arp,
      'bridge': ?bridge,
      'bridge-cost': ?bridgeCost,
      'bridge-horizon': ?bridgeHorizon,
      'client-to-client-forwarding': ?clientToClientForwarding,
      'comment': ?comment,
      'interface-list': ?interfaceList,
      'l2mtu': ?l2mtu,
      'local-forwarding': ?localForwarding,
      'mtu': ?mtu,
      'name': ?name,
      'numbers': ?numbers,
      'openflow-switch': ?openflowSwitch,
      'vlan-id': ?vlanId,
      'vlan-mode': ?vlanMode,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/datapath`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/datapath', itemId);
  }

  /// Calls `POST /caps-man/datapath/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/datapath/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/datapath/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'arp', 'bridge', 'bridge-cost', 'bridge-horizon', 'client-to-client-forwarding', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/datapath/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/datapath/export` — export.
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
      '/caps-man/datapath/export',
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

  /// Calls `POST /caps-man/datapath/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/datapath/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/datapath/print` — print.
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

    /// Allowed: 'about', 'arp', 'bridge', 'bridge-cost', 'bridge-horizon', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'arp', 'bridge', 'bridge-cost', 'bridge-horizon', …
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
      '/caps-man/datapath/print',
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

  /// Calls `POST /caps-man/datapath/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,
    String? bridge,
    String? bridgeCost,

    /// Allowed: 'none'
    String? bridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? clientToClientForwarding,

    /// string value
    String? comment,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? interfaceList,
    String? l2mtu,

    /// Allowed: 'no', 'yes'
    String? localForwarding,
    String? mtu,

    /// string value
    String? name,
    String? numbers,
    String? openflowSwitch,
    String? vlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? vlanMode,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/datapath/reset',
      params: <String, String>{
        'arp': ?arp,
        'bridge': ?bridge,
        'bridge-cost': ?bridgeCost,
        'bridge-horizon': ?bridgeHorizon,
        'client-to-client-forwarding': ?clientToClientForwarding,
        'comment': ?comment,
        'interface-list': ?interfaceList,
        'l2mtu': ?l2mtu,
        'local-forwarding': ?localForwarding,
        'mtu': ?mtu,
        'name': ?name,
        'numbers': ?numbers,
        'openflow-switch': ?openflowSwitch,
        'vlan-id': ?vlanId,
        'vlan-mode': ?vlanMode,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/datapath/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'bridge', 'bridge-cost', 'bridge-horizon', 'client-to-client-forwarding', 'interface-list', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/datapath/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/interface`.
class CapsManInterfaceEndpoint {
  final MikrotikClient _client;
  const CapsManInterfaceEndpoint(this._client);

  /// Lists all records from `/caps-man/interface`.
  ///
  /// Equivalent to `GET /caps-man/interface`.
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
    return _client.print('/caps-man/interface', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/interface', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,

    /// time interval
    /// Allowed: 'auto'
    String? arpTimeout,
    String? channel,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,
    String? configuration,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? configurationCountry,

    /// 0s..15s    (time interval)
    String? configurationDisconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? configurationDistance,

    /// 0s..15s    (time interval)
    String? configurationFrameLifetime,

    /// Allowed: 'any', 'long'
    String? configurationGuardInterval,

    /// Allowed: 'no', 'yes'
    String? configurationHideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? configurationHwProtectionMode,
    String? configurationHwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? configurationInstallation,

    /// Allowed: 'enabled', 'disabled'
    String? configurationKeepaliveFrames,
    String? configurationLoadBalancingGroup,
    String? configurationMaxStaCount,

    /// Allowed: 'ap'
    String? configurationMode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? configurationMulticastHelper,

    /// 0|1|2|3[,ConfigurationRxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationRxChains,

    /// string value, max length 32
    String? configurationSsid,

    /// 0|1|2|3[,ConfigurationTxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationTxChains,
    String? copyFrom,
    String? datapath,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// Allowed: 'no', 'yes'
    String? disableRunningCheck,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? l2mtu,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// Allowed: 'none'
    String? masterInterface,
    String? mtu,

    /// string value
    String? name,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,

    /// string value
    String? radioName,
    String? rates,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesBasic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesBasic,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtSupportedMcs,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesSupported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesSupported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtSupportedMcs,
    String? security,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/interface', <String, String>{
      'arp': ?arp,
      'arp-timeout': ?arpTimeout,
      'channel': ?channel,
      'channel.band': ?channelBand,
      'channel.control-channel-width': ?channelControlChannelWidth,
      'channel.extension-channel': ?channelExtensionChannel,
      'channel.frequency': ?channelFrequency,
      'channel.reselect-interval': ?channelReselectInterval,
      'channel.save-selected': ?channelSaveSelected,
      'channel.secondary-frequency': ?channelSecondaryFrequency,
      'channel.skip-dfs-channels': ?channelSkipDfsChannels,
      'channel.tx-power': ?channelTxPower,
      'comment': ?comment,
      'configuration': ?configuration,
      'configuration.country': ?configurationCountry,
      'configuration.disconnect-timeout': ?configurationDisconnectTimeout,
      'configuration.distance': ?configurationDistance,
      'configuration.frame-lifetime': ?configurationFrameLifetime,
      'configuration.guard-interval': ?configurationGuardInterval,
      'configuration.hide-ssid': ?configurationHideSsid,
      'configuration.hw-protection-mode': ?configurationHwProtectionMode,
      'configuration.hw-retries': ?configurationHwRetries,
      'configuration.installation': ?configurationInstallation,
      'configuration.keepalive-frames': ?configurationKeepaliveFrames,
      'configuration.load-balancing-group': ?configurationLoadBalancingGroup,
      'configuration.max-sta-count': ?configurationMaxStaCount,
      'configuration.mode': ?configurationMode,
      'configuration.multicast-helper': ?configurationMulticastHelper,
      'configuration.rx-chains': ?configurationRxChains,
      'configuration.ssid': ?configurationSsid,
      'configuration.tx-chains': ?configurationTxChains,
      'copy-from': ?copyFrom,
      'datapath': ?datapath,
      'datapath.bridge': ?datapathBridge,
      'datapath.bridge-cost': ?datapathBridgeCost,
      'datapath.bridge-horizon': ?datapathBridgeHorizon,
      'datapath.client-to-client-forwarding': ?datapathClientToClientForwarding,
      'datapath.interface-list': ?datapathInterfaceList,
      'datapath.local-forwarding': ?datapathLocalForwarding,
      'datapath.openflow-switch': ?datapathOpenflowSwitch,
      'datapath.vlan-id': ?datapathVlanId,
      'datapath.vlan-mode': ?datapathVlanMode,
      'disable-running-check': ?disableRunningCheck,
      'disabled': ?disabled,
      'l2mtu': ?l2mtu,
      'mac-address': ?macAddress,
      'master-interface': ?masterInterface,
      'mtu': ?mtu,
      'name': ?name,
      'radio-mac': ?radioMac,
      'radio-name': ?radioName,
      'rates': ?rates,
      'rates.basic': ?ratesBasic,
      'rates.ht-basic-mcs': ?ratesHtBasicMcs,
      'rates.ht-supported-mcs': ?ratesHtSupportedMcs,
      'rates.supported': ?ratesSupported,
      'rates.vht-basic-mcs': ?ratesVhtBasicMcs,
      'rates.vht-supported-mcs': ?ratesVhtSupportedMcs,
      'security': ?security,
      'security.authentication-types': ?securityAuthenticationTypes,
      'security.disable-pmkid': ?securityDisablePmkid,
      'security.eap-methods': ?securityEapMethods,
      'security.eap-radius-accounting': ?securityEapRadiusAccounting,
      'security.encryption': ?securityEncryption,
      'security.group-encryption': ?securityGroupEncryption,
      'security.group-key-update': ?securityGroupKeyUpdate,
      'security.passphrase': ?securityPassphrase,
      'security.tls-certificate': ?securityTlsCertificate,
      'security.tls-mode': ?securityTlsMode,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,

    /// time interval
    /// Allowed: 'auto'
    String? arpTimeout,
    String? channel,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,
    String? configuration,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? configurationCountry,

    /// 0s..15s    (time interval)
    String? configurationDisconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? configurationDistance,

    /// 0s..15s    (time interval)
    String? configurationFrameLifetime,

    /// Allowed: 'any', 'long'
    String? configurationGuardInterval,

    /// Allowed: 'no', 'yes'
    String? configurationHideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? configurationHwProtectionMode,
    String? configurationHwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? configurationInstallation,

    /// Allowed: 'enabled', 'disabled'
    String? configurationKeepaliveFrames,
    String? configurationLoadBalancingGroup,
    String? configurationMaxStaCount,

    /// Allowed: 'ap'
    String? configurationMode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? configurationMulticastHelper,

    /// 0|1|2|3[,ConfigurationRxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationRxChains,

    /// string value, max length 32
    String? configurationSsid,

    /// 0|1|2|3[,ConfigurationTxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationTxChains,
    String? datapath,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// Allowed: 'no', 'yes'
    String? disableRunningCheck,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? l2mtu,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// Allowed: 'none'
    String? masterInterface,
    String? mtu,

    /// string value
    String? name,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,

    /// string value
    String? radioName,
    String? rates,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesBasic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesBasic,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtSupportedMcs,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesSupported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesSupported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtSupportedMcs,
    String? security,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/interface', itemId, <String, String>{
      'arp': ?arp,
      'arp-timeout': ?arpTimeout,
      'channel': ?channel,
      'channel.band': ?channelBand,
      'channel.control-channel-width': ?channelControlChannelWidth,
      'channel.extension-channel': ?channelExtensionChannel,
      'channel.frequency': ?channelFrequency,
      'channel.reselect-interval': ?channelReselectInterval,
      'channel.save-selected': ?channelSaveSelected,
      'channel.secondary-frequency': ?channelSecondaryFrequency,
      'channel.skip-dfs-channels': ?channelSkipDfsChannels,
      'channel.tx-power': ?channelTxPower,
      'comment': ?comment,
      'configuration': ?configuration,
      'configuration.country': ?configurationCountry,
      'configuration.disconnect-timeout': ?configurationDisconnectTimeout,
      'configuration.distance': ?configurationDistance,
      'configuration.frame-lifetime': ?configurationFrameLifetime,
      'configuration.guard-interval': ?configurationGuardInterval,
      'configuration.hide-ssid': ?configurationHideSsid,
      'configuration.hw-protection-mode': ?configurationHwProtectionMode,
      'configuration.hw-retries': ?configurationHwRetries,
      'configuration.installation': ?configurationInstallation,
      'configuration.keepalive-frames': ?configurationKeepaliveFrames,
      'configuration.load-balancing-group': ?configurationLoadBalancingGroup,
      'configuration.max-sta-count': ?configurationMaxStaCount,
      'configuration.mode': ?configurationMode,
      'configuration.multicast-helper': ?configurationMulticastHelper,
      'configuration.rx-chains': ?configurationRxChains,
      'configuration.ssid': ?configurationSsid,
      'configuration.tx-chains': ?configurationTxChains,
      'datapath': ?datapath,
      'datapath.bridge': ?datapathBridge,
      'datapath.bridge-cost': ?datapathBridgeCost,
      'datapath.bridge-horizon': ?datapathBridgeHorizon,
      'datapath.client-to-client-forwarding': ?datapathClientToClientForwarding,
      'datapath.interface-list': ?datapathInterfaceList,
      'datapath.local-forwarding': ?datapathLocalForwarding,
      'datapath.openflow-switch': ?datapathOpenflowSwitch,
      'datapath.vlan-id': ?datapathVlanId,
      'datapath.vlan-mode': ?datapathVlanMode,
      'disable-running-check': ?disableRunningCheck,
      'disabled': ?disabled,
      'l2mtu': ?l2mtu,
      'mac-address': ?macAddress,
      'master-interface': ?masterInterface,
      'mtu': ?mtu,
      'name': ?name,
      'numbers': ?numbers,
      'radio-mac': ?radioMac,
      'radio-name': ?radioName,
      'rates': ?rates,
      'rates.basic': ?ratesBasic,
      'rates.ht-basic-mcs': ?ratesHtBasicMcs,
      'rates.ht-supported-mcs': ?ratesHtSupportedMcs,
      'rates.supported': ?ratesSupported,
      'rates.vht-basic-mcs': ?ratesVhtBasicMcs,
      'rates.vht-supported-mcs': ?ratesVhtSupportedMcs,
      'security': ?security,
      'security.authentication-types': ?securityAuthenticationTypes,
      'security.disable-pmkid': ?securityDisablePmkid,
      'security.eap-methods': ?securityEapMethods,
      'security.eap-radius-accounting': ?securityEapRadiusAccounting,
      'security.encryption': ?securityEncryption,
      'security.group-encryption': ?securityGroupEncryption,
      'security.group-key-update': ?securityGroupKeyUpdate,
      'security.passphrase': ?securityPassphrase,
      'security.tls-certificate': ?securityTlsCertificate,
      'security.tls-mode': ?securityTlsMode,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/interface', itemId);
  }

  /// Calls `POST /caps-man/interface/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/interface/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/interface/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'arp', 'arp-timeout', 'channel', 'channel.band', 'channel.control-channel-width', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/interface/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/interface/export` — export.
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
      '/caps-man/interface/export',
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

  /// Calls `POST /caps-man/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/interface/print` — print.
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

    /// Allowed: 'about', 'arp', 'arp-timeout', 'bound', 'channel', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'arp', 'arp-timeout', 'bound', 'channel', …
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
      '/caps-man/interface/print',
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
        'oid': ?oid,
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

  /// Calls `POST /caps-man/interface/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'disabled', 'enabled', 'local-proxy-arp', 'proxy-arp', 'reply-only'
    String? arp,

    /// time interval
    /// Allowed: 'auto'
    String? arpTimeout,
    String? channel,

    /// Allowed: '2ghz-b', '2ghz-b/g', '2ghz-b/g/n', '2ghz-g/n', '2ghz-onlyg', …
    String? channelBand,

    /// Allowed: '10mhz', '20mhz', '40mhz-turbo', '5mhz'
    String? channelControlChannelWidth,

    /// Allowed: 'Ce', 'Ceee', 'Ceeeeeee', 'XX', 'XXXX', …
    String? channelExtensionChannel,
    String? channelFrequency,

    /// 1s..42w6d    (time interval)
    String? channelReselectInterval,

    /// Allowed: 'no', 'yes'
    String? channelSaveSelected,

    /// Allowed: 'disabled', ','
    String? channelSecondaryFrequency,

    /// Allowed: 'no', 'yes'
    String? channelSkipDfsChannels,
    String? channelTxPower,

    /// string value
    String? comment,
    String? configuration,

    /// Allowed: 'albania', 'algeria', 'argentina', 'armenia', 'aruba', …
    String? configurationCountry,

    /// 0s..15s    (time interval)
    String? configurationDisconnectTimeout,

    /// Allowed: 'dynamic', 'indoors'
    String? configurationDistance,

    /// 0s..15s    (time interval)
    String? configurationFrameLifetime,

    /// Allowed: 'any', 'long'
    String? configurationGuardInterval,

    /// Allowed: 'no', 'yes'
    String? configurationHideSsid,

    /// Allowed: 'cts-to-self', 'none', 'rts-cts'
    String? configurationHwProtectionMode,
    String? configurationHwRetries,

    /// Allowed: 'any', 'indoor', 'outdoor'
    String? configurationInstallation,

    /// Allowed: 'enabled', 'disabled'
    String? configurationKeepaliveFrames,
    String? configurationLoadBalancingGroup,
    String? configurationMaxStaCount,

    /// Allowed: 'ap'
    String? configurationMode,

    /// Allowed: 'default', 'dhcp', 'disabled', 'full'
    String? configurationMulticastHelper,

    /// 0|1|2|3[,ConfigurationRxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationRxChains,

    /// string value, max length 32
    String? configurationSsid,

    /// 0|1|2|3[,ConfigurationTxChains*]
    /// Allowed: '0', '1', '2', '3'
    String? configurationTxChains,
    String? datapath,
    String? datapathBridge,
    String? datapathBridgeCost,

    /// Allowed: 'none'
    String? datapathBridgeHorizon,

    /// Allowed: 'no', 'yes'
    String? datapathClientToClientForwarding,

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? datapathInterfaceList,

    /// Allowed: 'no', 'yes'
    String? datapathLocalForwarding,
    String? datapathOpenflowSwitch,
    String? datapathVlanId,

    /// Allowed: 'no-tag', 'use-service-tag', 'use-tag'
    String? datapathVlanMode,

    /// Allowed: 'no', 'yes'
    String? disableRunningCheck,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? l2mtu,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// Allowed: 'none'
    String? masterInterface,
    String? mtu,

    /// string value
    String? name,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,

    /// string value
    String? radioName,
    String? rates,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesBasic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesBasic,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,RatesHtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? ratesHtSupportedMcs,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,RatesSupported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? ratesSupported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? ratesVhtSupportedMcs,
    String? security,

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,SecurityAuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? securityAuthenticationTypes,

    /// Allowed: 'no', 'yes'
    String? securityDisablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? securityEapMethods,

    /// Allowed: 'no', 'yes'
    String? securityEapRadiusAccounting,

    /// aes-ccm|tkip[,SecurityEncryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? securityEncryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? securityGroupEncryption,

    /// 30s..1d    (time interval)
    String? securityGroupKeyUpdate,

    /// string value, min length 8, max length 63
    String? securityPassphrase,

    /// Allowed: 'none'
    String? securityTlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? securityTlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/reset',
      params: <String, String>{
        'arp': ?arp,
        'arp-timeout': ?arpTimeout,
        'channel': ?channel,
        'channel.band': ?channelBand,
        'channel.control-channel-width': ?channelControlChannelWidth,
        'channel.extension-channel': ?channelExtensionChannel,
        'channel.frequency': ?channelFrequency,
        'channel.reselect-interval': ?channelReselectInterval,
        'channel.save-selected': ?channelSaveSelected,
        'channel.secondary-frequency': ?channelSecondaryFrequency,
        'channel.skip-dfs-channels': ?channelSkipDfsChannels,
        'channel.tx-power': ?channelTxPower,
        'comment': ?comment,
        'configuration': ?configuration,
        'configuration.country': ?configurationCountry,
        'configuration.disconnect-timeout': ?configurationDisconnectTimeout,
        'configuration.distance': ?configurationDistance,
        'configuration.frame-lifetime': ?configurationFrameLifetime,
        'configuration.guard-interval': ?configurationGuardInterval,
        'configuration.hide-ssid': ?configurationHideSsid,
        'configuration.hw-protection-mode': ?configurationHwProtectionMode,
        'configuration.hw-retries': ?configurationHwRetries,
        'configuration.installation': ?configurationInstallation,
        'configuration.keepalive-frames': ?configurationKeepaliveFrames,
        'configuration.load-balancing-group': ?configurationLoadBalancingGroup,
        'configuration.max-sta-count': ?configurationMaxStaCount,
        'configuration.mode': ?configurationMode,
        'configuration.multicast-helper': ?configurationMulticastHelper,
        'configuration.rx-chains': ?configurationRxChains,
        'configuration.ssid': ?configurationSsid,
        'configuration.tx-chains': ?configurationTxChains,
        'datapath': ?datapath,
        'datapath.bridge': ?datapathBridge,
        'datapath.bridge-cost': ?datapathBridgeCost,
        'datapath.bridge-horizon': ?datapathBridgeHorizon,
        'datapath.client-to-client-forwarding':
            ?datapathClientToClientForwarding,
        'datapath.interface-list': ?datapathInterfaceList,
        'datapath.local-forwarding': ?datapathLocalForwarding,
        'datapath.openflow-switch': ?datapathOpenflowSwitch,
        'datapath.vlan-id': ?datapathVlanId,
        'datapath.vlan-mode': ?datapathVlanMode,
        'disable-running-check': ?disableRunningCheck,
        'disabled': ?disabled,
        'l2mtu': ?l2mtu,
        'mac-address': ?macAddress,
        'master-interface': ?masterInterface,
        'mtu': ?mtu,
        'name': ?name,
        'numbers': ?numbers,
        'radio-mac': ?radioMac,
        'radio-name': ?radioName,
        'rates': ?rates,
        'rates.basic': ?ratesBasic,
        'rates.ht-basic-mcs': ?ratesHtBasicMcs,
        'rates.ht-supported-mcs': ?ratesHtSupportedMcs,
        'rates.supported': ?ratesSupported,
        'rates.vht-basic-mcs': ?ratesVhtBasicMcs,
        'rates.vht-supported-mcs': ?ratesVhtSupportedMcs,
        'security': ?security,
        'security.authentication-types': ?securityAuthenticationTypes,
        'security.disable-pmkid': ?securityDisablePmkid,
        'security.eap-methods': ?securityEapMethods,
        'security.eap-radius-accounting': ?securityEapRadiusAccounting,
        'security.encryption': ?securityEncryption,
        'security.group-encryption': ?securityGroupEncryption,
        'security.group-key-update': ?securityGroupKeyUpdate,
        'security.passphrase': ?securityPassphrase,
        'security.tls-certificate': ?securityTlsCertificate,
        'security.tls-mode': ?securityTlsMode,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/interface/scan` — scan.
  Future<RosResponse> scan({
    String? asValue,

    /// time interval
    String? duration,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,
    String? interface$,

    /// Allowed: 'address', 'channel', 'nf', 'radio-name', 'routeros-version', …
    String? proplist,
    String? rounds,

    /// string value
    String? saveFile,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/scan',
      params: <String, String>{
        'as-value': ?asValue,
        'duration': ?duration,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interface': ?interface$,
        'proplist': ?proplist,
        'rounds': ?rounds,
        'save-file': ?saveFile,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/interface/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'channel', 'channel.band', 'channel.control-channel-width', 'channel.extension-channel', 'channel.frequency', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/interface/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/interface/hw-info`.
class CapsManInterfaceHwInfoEndpoint {
  final MikrotikClient _client;
  const CapsManInterfaceHwInfoEndpoint(this._client);
}

/// Typed endpoints for `/caps-man/interface/possible-channels`.
class CapsManInterfacePossibleChannelsEndpoint {
  final MikrotikClient _client;
  const CapsManInterfacePossibleChannelsEndpoint(this._client);
}

/// Typed endpoints for `/caps-man/interface/reselect-channel`.
class CapsManInterfaceReselectChannelEndpoint {
  final MikrotikClient _client;
  const CapsManInterfaceReselectChannelEndpoint(this._client);
}

/// Typed endpoints for `/caps-man/manager`.
class CapsManManagerEndpoint {
  final MikrotikClient _client;
  const CapsManManagerEndpoint(this._client);

  /// Lists all records from `/caps-man/manager`.
  ///
  /// Equivalent to `GET /caps-man/manager`.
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
    return _client.print('/caps-man/manager', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/manager/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/manager', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/caps-man/manager/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'auto', 'none'
    String? caCertificate,

    /// Allowed: 'auto', 'none'
    String? certificate,

    /// Allowed: 'no', 'yes'
    String? enabled,

    /// string value
    String? packagePath,

    /// Allowed: 'no', 'yes'
    String? requirePeerCertificate,

    /// Allowed: 'none', 'require-same-version', 'suggest-same-version'
    String? upgradePolicy,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/manager', itemId, <String, String>{
      'ca-certificate': ?caCertificate,
      'certificate': ?certificate,
      'enabled': ?enabled,
      'package-path': ?packagePath,
      'require-peer-certificate': ?requirePeerCertificate,
      'upgrade-policy': ?upgradePolicy,
      ...extra,
    });
  }

  /// Calls `POST /caps-man/manager/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'ca-certificate', 'certificate', 'enabled', 'package-path', 'require-peer-certificate', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /caps-man/manager/export` — export.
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
      '/caps-man/manager/export',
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

  /// Calls `POST /caps-man/manager/print` — print.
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
      '/caps-man/manager/print',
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

  /// Calls `POST /caps-man/manager/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'auto', 'none'
    String? caCertificate,

    /// Allowed: 'auto', 'none'
    String? certificate,

    /// Allowed: 'no', 'yes'
    String? enabled,

    /// string value
    String? packagePath,

    /// Allowed: 'no', 'yes'
    String? requirePeerCertificate,

    /// Allowed: 'none', 'require-same-version', 'suggest-same-version'
    String? upgradePolicy,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/reset',
      params: <String, String>{
        'ca-certificate': ?caCertificate,
        'certificate': ?certificate,
        'enabled': ?enabled,
        'package-path': ?packagePath,
        'require-peer-certificate': ?requirePeerCertificate,
        'upgrade-policy': ?upgradePolicy,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/manager/interface`.
class CapsManManagerInterfaceEndpoint {
  final MikrotikClient _client;
  const CapsManManagerInterfaceEndpoint(this._client);

  /// Lists all records from `/caps-man/manager/interface`.
  ///
  /// Equivalent to `GET /caps-man/manager/interface`.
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
      '/caps-man/manager/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/caps-man/manager/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/caps-man/manager/interface',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/caps-man/manager/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbid,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/manager/interface', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'forbid': ?forbid,
      'interface': ?interface$,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/manager/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbid,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/manager/interface', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'forbid': ?forbid,
      'interface': ?interface$,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/manager/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/manager/interface', itemId);
  }

  /// Calls `POST /caps-man/manager/interface/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/manager/interface/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/manager/interface/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'forbid', 'interface'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/manager/interface/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/manager/interface/export` — export.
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
      '/caps-man/manager/interface/export',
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

  /// Calls `POST /caps-man/manager/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/manager/interface/print` — print.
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

    /// Allowed: 'about', 'comment', 'default', 'disabled', 'dynamic', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'default', 'disabled', 'dynamic', …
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
      '/caps-man/manager/interface/print',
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

  /// Calls `POST /caps-man/manager/interface/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbid,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/manager/interface/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'forbid': ?forbid,
        'interface': ?interface$,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/provisioning`.
class CapsManProvisioningEndpoint {
  final MikrotikClient _client;
  const CapsManProvisioningEndpoint(this._client);

  /// Lists all records from `/caps-man/provisioning`.
  ///
  /// Equivalent to `GET /caps-man/provisioning`.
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
      '/caps-man/provisioning',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/caps-man/provisioning/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/provisioning', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/provisioning`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'create-disabled', 'create-dynamic-enabled', 'create-enabled', 'none'
    String? action,

    /// string value
    String? comment,

    /// string value
    String? commonNameRegexp,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'a', 'a-turbo', 'ac', 'an', 'b', …
    String? hwSupportedModes,

    /// string value
    String? identityRegexp,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipAddressRanges,
    String? masterConfiguration,

    /// Allowed: 'cap', 'identity', 'prefix', 'prefix-identity'
    String? nameFormat,

    /// string value
    String? namePrefix,
    String? placeBefore,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,
    String? slaveConfigurations,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/provisioning', <String, String>{
      'action': ?action,
      'comment': ?comment,
      'common-name-regexp': ?commonNameRegexp,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'hw-supported-modes': ?hwSupportedModes,
      'identity-regexp': ?identityRegexp,
      'ip-address-ranges': ?ipAddressRanges,
      'master-configuration': ?masterConfiguration,
      'name-format': ?nameFormat,
      'name-prefix': ?namePrefix,
      'place-before': ?placeBefore,
      'radio-mac': ?radioMac,
      'slave-configurations': ?slaveConfigurations,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/provisioning/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'create-disabled', 'create-dynamic-enabled', 'create-enabled', 'none'
    String? action,

    /// string value
    String? comment,

    /// string value
    String? commonNameRegexp,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'a', 'a-turbo', 'ac', 'an', 'b', …
    String? hwSupportedModes,

    /// string value
    String? identityRegexp,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipAddressRanges,
    String? masterConfiguration,

    /// Allowed: 'cap', 'identity', 'prefix', 'prefix-identity'
    String? nameFormat,

    /// string value
    String? namePrefix,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,
    String? slaveConfigurations,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/provisioning', itemId, <String, String>{
      'action': ?action,
      'comment': ?comment,
      'common-name-regexp': ?commonNameRegexp,
      'disabled': ?disabled,
      'hw-supported-modes': ?hwSupportedModes,
      'identity-regexp': ?identityRegexp,
      'ip-address-ranges': ?ipAddressRanges,
      'master-configuration': ?masterConfiguration,
      'name-format': ?nameFormat,
      'name-prefix': ?namePrefix,
      'numbers': ?numbers,
      'radio-mac': ?radioMac,
      'slave-configurations': ?slaveConfigurations,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/provisioning`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/provisioning', itemId);
  }

  /// Calls `POST /caps-man/provisioning/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/provisioning/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/provisioning/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/provisioning/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/provisioning/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'comment', 'common-name-regexp', 'hw-supported-modes', 'identity-regexp', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/provisioning/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/provisioning/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/provisioning/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /caps-man/provisioning/export` — export.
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
      '/caps-man/provisioning/export',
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

  /// Calls `POST /caps-man/provisioning/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/provisioning/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/provisioning/move` — move.
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/provisioning/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/provisioning/print` — print.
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

    /// Allowed: 'about', 'action', 'comment', 'common-name-regexp', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'comment', 'common-name-regexp', 'disabled', …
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
      '/caps-man/provisioning/print',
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

  /// Calls `POST /caps-man/provisioning/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'create-disabled', 'create-dynamic-enabled', 'create-enabled', 'none'
    String? action,

    /// string value
    String? comment,

    /// string value
    String? commonNameRegexp,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'a', 'a-turbo', 'ac', 'an', 'b', …
    String? hwSupportedModes,

    /// string value
    String? identityRegexp,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipAddressRanges,
    String? masterConfiguration,

    /// Allowed: 'cap', 'identity', 'prefix', 'prefix-identity'
    String? nameFormat,

    /// string value
    String? namePrefix,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? radioMac,
    String? slaveConfigurations,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/provisioning/reset',
      params: <String, String>{
        'action': ?action,
        'comment': ?comment,
        'common-name-regexp': ?commonNameRegexp,
        'disabled': ?disabled,
        'hw-supported-modes': ?hwSupportedModes,
        'identity-regexp': ?identityRegexp,
        'ip-address-ranges': ?ipAddressRanges,
        'master-configuration': ?masterConfiguration,
        'name-format': ?nameFormat,
        'name-prefix': ?namePrefix,
        'numbers': ?numbers,
        'radio-mac': ?radioMac,
        'slave-configurations': ?slaveConfigurations,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/radio`.
class CapsManRadioEndpoint {
  final MikrotikClient _client;
  const CapsManRadioEndpoint(this._client);

  /// Lists all records from `/caps-man/radio`.
  ///
  /// Equivalent to `GET /caps-man/radio`.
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
    return _client.print('/caps-man/radio', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/radio/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/radio', itemId, proplist: proplist);
  }

  /// Calls `POST /caps-man/radio/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/radio/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/radio/print` — print.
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

    /// Allowed: 'about', 'interface', 'local', 'provisioned', 'radio-mac', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'interface', 'local', 'provisioned', 'radio-mac', …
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
      '/caps-man/radio/print',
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

/// Typed endpoints for `/caps-man/radio/hw-info`.
class CapsManRadioHwInfoEndpoint {
  final MikrotikClient _client;
  const CapsManRadioHwInfoEndpoint(this._client);
}

/// Typed endpoints for `/caps-man/radio/provision`.
class CapsManRadioProvisionEndpoint {
  final MikrotikClient _client;
  const CapsManRadioProvisionEndpoint(this._client);
}

/// Typed endpoints for `/caps-man/rates`.
class CapsManRatesEndpoint {
  final MikrotikClient _client;
  const CapsManRatesEndpoint(this._client);

  /// Lists all records from `/caps-man/rates`.
  ///
  /// Equivalent to `GET /caps-man/rates`.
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
    return _client.print('/caps-man/rates', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/rates/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/rates', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/rates`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,Basic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? basic,

    /// string value
    String? comment,
    String? copyFrom,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,HtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? htBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,HtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? htSupportedMcs,

    /// string value
    String? name,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,Supported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? supported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? vhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? vhtSupportedMcs,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/rates', <String, String>{
      'basic': ?basic,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'ht-basic-mcs': ?htBasicMcs,
      'ht-supported-mcs': ?htSupportedMcs,
      'name': ?name,
      'supported': ?supported,
      'vht-basic-mcs': ?vhtBasicMcs,
      'vht-supported-mcs': ?vhtSupportedMcs,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/rates/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,Basic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? basic,

    /// string value
    String? comment,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,HtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? htBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,HtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? htSupportedMcs,

    /// string value
    String? name,
    String? numbers,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,Supported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? supported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? vhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? vhtSupportedMcs,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/rates', itemId, <String, String>{
      'basic': ?basic,
      'comment': ?comment,
      'ht-basic-mcs': ?htBasicMcs,
      'ht-supported-mcs': ?htSupportedMcs,
      'name': ?name,
      'numbers': ?numbers,
      'supported': ?supported,
      'vht-basic-mcs': ?vhtBasicMcs,
      'vht-supported-mcs': ?vhtSupportedMcs,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/rates`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/rates', itemId);
  }

  /// Calls `POST /caps-man/rates/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/rates/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/rates/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'basic', 'comment', 'ht-basic-mcs', 'ht-supported-mcs', 'name', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/rates/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/rates/export` — export.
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
      '/caps-man/rates/export',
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

  /// Calls `POST /caps-man/rates/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/rates/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/rates/print` — print.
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

    /// Allowed: 'about', 'basic', 'comment', 'ht-basic-mcs', 'ht-supported-mcs', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'basic', 'comment', 'ht-basic-mcs', 'ht-supported-mcs', …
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
      '/caps-man/rates/print',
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

  /// Calls `POST /caps-man/rates/reset` — reset.
  Future<RosResponse> reset({
    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,Basic*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? basic,

    /// string value
    String? comment,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,HtBasicMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? htBasicMcs,

    /// mcs-0|mcs-1|mcs-2|mcs-3|mcs-4|mcs-5|mcs-6|mcs-7|mcs-8|mcs-9|mcs-10|mcs-11|mcs-12|mcs-13|mcs-14|mcs-15|mcs-16|mcs-17|mcs-18|mcs-19|mcs-20|mcs-21|mcs-22|mcs-23[,HtSupportedMcs*]
    /// Allowed: 'mcs-0', 'mcs-1', 'mcs-2', 'mcs-3', 'mcs-4', …
    String? htSupportedMcs,

    /// string value
    String? name,
    String? numbers,

    /// 1Mbps|2Mbps|5.5Mbps|11Mbps|6Mbps|9Mbps|12Mbps|18Mbps|24Mbps|36Mbps|48Mbps|54Mbps[,Supported*]
    /// Allowed: '1Mbps', '2Mbps', '5.5Mbps', '11Mbps', '6Mbps', …
    String? supported,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? vhtBasicMcs,

    /// Allowed: 'mcs0-7', 'mcs0-8', 'mcs0-9', 'none'
    String? vhtSupportedMcs,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/rates/reset',
      params: <String, String>{
        'basic': ?basic,
        'comment': ?comment,
        'ht-basic-mcs': ?htBasicMcs,
        'ht-supported-mcs': ?htSupportedMcs,
        'name': ?name,
        'numbers': ?numbers,
        'supported': ?supported,
        'vht-basic-mcs': ?vhtBasicMcs,
        'vht-supported-mcs': ?vhtSupportedMcs,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/rates/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'basic', 'ht-basic-mcs', 'ht-supported-mcs', 'supported', 'vht-basic-mcs', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/rates/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/registration-table`.
class CapsManRegistrationTableEndpoint {
  final MikrotikClient _client;
  const CapsManRegistrationTableEndpoint(this._client);

  /// Lists all records from `/caps-man/registration-table`.
  ///
  /// Equivalent to `GET /caps-man/registration-table`.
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
      '/caps-man/registration-table',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/caps-man/registration-table/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/caps-man/registration-table',
      itemId,
      proplist: proplist,
    );
  }

  /// Removes the record with [itemId] from `/caps-man/registration-table`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/registration-table', itemId);
  }

  /// Calls `POST /caps-man/registration-table/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/registration-table/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/registration-table/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/registration-table/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/registration-table/print` — print.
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

    /// Allowed: 'about', 'bytes', 'comment', 'eap-identity', 'interface', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bytes', 'comment', 'eap-identity', 'interface', …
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
      '/caps-man/registration-table/print',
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
        'oid': ?oid,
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

  /// Calls `POST /caps-man/registration-table/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/registration-table/reset',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/caps-man/remote-cap`.
class CapsManRemoteCapEndpoint {
  final MikrotikClient _client;
  const CapsManRemoteCapEndpoint(this._client);

  /// Lists all records from `/caps-man/remote-cap`.
  ///
  /// Equivalent to `GET /caps-man/remote-cap`.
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
    return _client.print('/caps-man/remote-cap', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/remote-cap/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/remote-cap', itemId, proplist: proplist);
  }

  /// Removes the record with [itemId] from `/caps-man/remote-cap`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/remote-cap', itemId);
  }

  /// Calls `POST /caps-man/remote-cap/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/remote-cap/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/remote-cap/print` — print.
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

    /// Allowed: 'about', 'address', 'base-mac', 'board', 'identity', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'base-mac', 'board', 'identity', …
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
      '/caps-man/remote-cap/print',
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

  /// Calls `POST /caps-man/remote-cap/upgrade` — upgrade.
  Future<RosResponse> upgrade({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/remote-cap/upgrade',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }
}

/// Typed endpoints for `/caps-man/remote-cap/provision`.
class CapsManRemoteCapProvisionEndpoint {
  final MikrotikClient _client;
  const CapsManRemoteCapProvisionEndpoint(this._client);
}

/// Typed endpoints for `/caps-man/remote-cap/set-identity`.
class CapsManRemoteCapSetIdentityEndpoint {
  final MikrotikClient _client;
  const CapsManRemoteCapSetIdentityEndpoint(this._client);
}

/// Typed endpoints for `/caps-man/security`.
class CapsManSecurityEndpoint {
  final MikrotikClient _client;
  const CapsManSecurityEndpoint(this._client);

  /// Lists all records from `/caps-man/security`.
  ///
  /// Equivalent to `GET /caps-man/security`.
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
    return _client.print('/caps-man/security', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/caps-man/security/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/caps-man/security', itemId, proplist: proplist);
  }

  /// Creates a new record at `/caps-man/security`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,AuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? authenticationTypes,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? eapMethods,

    /// Allowed: 'no', 'yes'
    String? eapRadiusAccounting,

    /// aes-ccm|tkip[,Encryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? encryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? groupEncryption,

    /// 30s..1d    (time interval)
    String? groupKeyUpdate,

    /// string value
    String? name,

    /// string value, min length 8, max length 63
    String? passphrase,

    /// Allowed: 'none'
    String? tlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? tlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/caps-man/security', <String, String>{
      'authentication-types': ?authenticationTypes,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disable-pmkid': ?disablePmkid,
      'eap-methods': ?eapMethods,
      'eap-radius-accounting': ?eapRadiusAccounting,
      'encryption': ?encryption,
      'group-encryption': ?groupEncryption,
      'group-key-update': ?groupKeyUpdate,
      'name': ?name,
      'passphrase': ?passphrase,
      'tls-certificate': ?tlsCertificate,
      'tls-mode': ?tlsMode,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/caps-man/security/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,AuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? authenticationTypes,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? eapMethods,

    /// Allowed: 'no', 'yes'
    String? eapRadiusAccounting,

    /// aes-ccm|tkip[,Encryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? encryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? groupEncryption,

    /// 30s..1d    (time interval)
    String? groupKeyUpdate,

    /// string value
    String? name,
    String? numbers,

    /// string value, min length 8, max length 63
    String? passphrase,

    /// Allowed: 'none'
    String? tlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? tlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/caps-man/security', itemId, <String, String>{
      'authentication-types': ?authenticationTypes,
      'comment': ?comment,
      'disable-pmkid': ?disablePmkid,
      'eap-methods': ?eapMethods,
      'eap-radius-accounting': ?eapRadiusAccounting,
      'encryption': ?encryption,
      'group-encryption': ?groupEncryption,
      'group-key-update': ?groupKeyUpdate,
      'name': ?name,
      'numbers': ?numbers,
      'passphrase': ?passphrase,
      'tls-certificate': ?tlsCertificate,
      'tls-mode': ?tlsMode,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/caps-man/security`.
  Future<void> remove(String itemId) {
    return _client.remove('/caps-man/security', itemId);
  }

  /// Calls `POST /caps-man/security/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/security/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/security/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'authentication-types', 'comment', 'disable-pmkid', 'eap-methods', 'eap-radius-accounting', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/security/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/security/export` — export.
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
      '/caps-man/security/export',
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

  /// Calls `POST /caps-man/security/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/security/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /caps-man/security/print` — print.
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

    /// Allowed: 'about', 'authentication-types', 'comment', 'disable-pmkid', 'eap-methods', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'authentication-types', 'comment', 'disable-pmkid', 'eap-methods', …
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
      '/caps-man/security/print',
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

  /// Calls `POST /caps-man/security/reset` — reset.
  Future<RosResponse> reset({
    /// wpa-psk|wpa2-psk|wpa-eap|wpa2-eap[,AuthenticationTypes*]
    /// Allowed: 'wpa-psk', 'wpa2-psk', 'wpa-eap', 'wpa2-eap'
    String? authenticationTypes,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disablePmkid,

    /// Allowed: 'eap-tls', 'passthrough'
    String? eapMethods,

    /// Allowed: 'no', 'yes'
    String? eapRadiusAccounting,

    /// aes-ccm|tkip[,Encryption*]
    /// Allowed: 'aes-ccm', 'tkip'
    String? encryption,

    /// Allowed: 'aes-ccm', 'tkip'
    String? groupEncryption,

    /// 30s..1d    (time interval)
    String? groupKeyUpdate,

    /// string value
    String? name,
    String? numbers,

    /// string value, min length 8, max length 63
    String? passphrase,

    /// Allowed: 'none'
    String? tlsCertificate,

    /// Allowed: 'dont-verify-certificate', 'no-certificates', 'verify-certificate', 'verify-certificate-with-crl'
    String? tlsMode,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/security/reset',
      params: <String, String>{
        'authentication-types': ?authenticationTypes,
        'comment': ?comment,
        'disable-pmkid': ?disablePmkid,
        'eap-methods': ?eapMethods,
        'eap-radius-accounting': ?eapRadiusAccounting,
        'encryption': ?encryption,
        'group-encryption': ?groupEncryption,
        'group-key-update': ?groupKeyUpdate,
        'name': ?name,
        'numbers': ?numbers,
        'passphrase': ?passphrase,
        'tls-certificate': ?tlsCertificate,
        'tls-mode': ?tlsMode,
        ...extra,
      },
    );
  }

  /// Calls `POST /caps-man/security/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'authentication-types', 'disable-pmkid', 'eap-methods', 'eap-radius-accounting', 'encryption', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/caps-man/security/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/caps-man/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = CapsMan(client);
/// ros.capsMan.list();
/// ros.capsManAaa.list();
/// ```
class CapsMan {
  final MikrotikClient _client;
  CapsMan(this._client);

  /// `/caps-man` menu endpoints.
  late final CapsManEndpoint capsMan = CapsManEndpoint(_client);

  /// `/caps-man/aaa` menu endpoints.
  late final CapsManAaaEndpoint capsManAaa = CapsManAaaEndpoint(_client);

  /// `/caps-man/access-list` menu endpoints.
  late final CapsManAccessListEndpoint capsManAccessList =
      CapsManAccessListEndpoint(_client);

  /// `/caps-man/actual-interface-configuration` menu endpoints.
  late final CapsManActualInterfaceConfigurationEndpoint
  capsManActualInterfaceConfiguration =
      CapsManActualInterfaceConfigurationEndpoint(_client);

  /// `/caps-man/channel` menu endpoints.
  late final CapsManChannelEndpoint capsManChannel = CapsManChannelEndpoint(
    _client,
  );

  /// `/caps-man/configuration` menu endpoints.
  late final CapsManConfigurationEndpoint capsManConfiguration =
      CapsManConfigurationEndpoint(_client);

  /// `/caps-man/datapath` menu endpoints.
  late final CapsManDatapathEndpoint capsManDatapath = CapsManDatapathEndpoint(
    _client,
  );

  /// `/caps-man/interface` menu endpoints.
  late final CapsManInterfaceEndpoint capsManInterface =
      CapsManInterfaceEndpoint(_client);

  /// `/caps-man/interface/hw-info` menu endpoints.
  late final CapsManInterfaceHwInfoEndpoint capsManInterfaceHwInfo =
      CapsManInterfaceHwInfoEndpoint(_client);

  /// `/caps-man/interface/possible-channels` menu endpoints.
  late final CapsManInterfacePossibleChannelsEndpoint
  capsManInterfacePossibleChannels = CapsManInterfacePossibleChannelsEndpoint(
    _client,
  );

  /// `/caps-man/interface/reselect-channel` menu endpoints.
  late final CapsManInterfaceReselectChannelEndpoint
  capsManInterfaceReselectChannel = CapsManInterfaceReselectChannelEndpoint(
    _client,
  );

  /// `/caps-man/manager` menu endpoints.
  late final CapsManManagerEndpoint capsManManager = CapsManManagerEndpoint(
    _client,
  );

  /// `/caps-man/manager/interface` menu endpoints.
  late final CapsManManagerInterfaceEndpoint capsManManagerInterface =
      CapsManManagerInterfaceEndpoint(_client);

  /// `/caps-man/provisioning` menu endpoints.
  late final CapsManProvisioningEndpoint capsManProvisioning =
      CapsManProvisioningEndpoint(_client);

  /// `/caps-man/radio` menu endpoints.
  late final CapsManRadioEndpoint capsManRadio = CapsManRadioEndpoint(_client);

  /// `/caps-man/radio/hw-info` menu endpoints.
  late final CapsManRadioHwInfoEndpoint capsManRadioHwInfo =
      CapsManRadioHwInfoEndpoint(_client);

  /// `/caps-man/radio/provision` menu endpoints.
  late final CapsManRadioProvisionEndpoint capsManRadioProvision =
      CapsManRadioProvisionEndpoint(_client);

  /// `/caps-man/rates` menu endpoints.
  late final CapsManRatesEndpoint capsManRates = CapsManRatesEndpoint(_client);

  /// `/caps-man/registration-table` menu endpoints.
  late final CapsManRegistrationTableEndpoint capsManRegistrationTable =
      CapsManRegistrationTableEndpoint(_client);

  /// `/caps-man/remote-cap` menu endpoints.
  late final CapsManRemoteCapEndpoint capsManRemoteCap =
      CapsManRemoteCapEndpoint(_client);

  /// `/caps-man/remote-cap/provision` menu endpoints.
  late final CapsManRemoteCapProvisionEndpoint capsManRemoteCapProvision =
      CapsManRemoteCapProvisionEndpoint(_client);

  /// `/caps-man/remote-cap/set-identity` menu endpoints.
  late final CapsManRemoteCapSetIdentityEndpoint capsManRemoteCapSetIdentity =
      CapsManRemoteCapSetIdentityEndpoint(_client);

  /// `/caps-man/security` menu endpoints.
  late final CapsManSecurityEndpoint capsManSecurity = CapsManSecurityEndpoint(
    _client,
  );
}
