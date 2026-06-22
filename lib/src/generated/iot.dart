/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : iot
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/iot`.
class IotEndpoint {
  final MikrotikClient _client;
  const IotEndpoint(this._client);

  /// Calls `POST /iot/export` — export.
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
      '/iot/export',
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

/// Typed endpoints for `/iot/bluetooth`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothEndpoint {
  final MikrotikClient _client;
  const IotBluetoothEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth`.
  ///
  /// Equivalent to `GET /iot/bluetooth`.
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
    return _client.print('/iot/bluetooth', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/bluetooth', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/bluetooth/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Choose whether to use an internal or an external Bluetooth antenna
    /// Allowed: 'external', 'internal'
    String? antenna,

    /// Descriptive name of Bluetooth chip/interface (string value)
    String? name,
    String? numbers,

    /// A user-configurable address for the Bluetooth chip (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? randomStaticAddress,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/bluetooth', itemId, <String, String>{
      'antenna': ?antenna,
      'name': ?name,
      'numbers': ?numbers,
      'random-static-address': ?randomStaticAddress,
      ...extra,
    });
  }

  /// Calls `POST /iot/bluetooth/edit` — edit.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'antenna', 'name', 'random-static-address'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/bluetooth/export` — export.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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
      '/iot/bluetooth/export',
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

  /// Calls `POST /iot/bluetooth/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'antenna', 'name', 'offline', 'public-address', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'antenna', 'name', 'offline', 'public-address', …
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
      '/iot/bluetooth/print',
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

  /// Calls `POST /iot/bluetooth/reset` — reset.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> reset({
    /// Choose whether to use an internal or an external Bluetooth antenna
    /// Allowed: 'external', 'internal'
    String? antenna,

    /// Descriptive name of Bluetooth chip/interface (string value)
    String? name,
    String? numbers,

    /// A user-configurable address for the Bluetooth chip (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? randomStaticAddress,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/reset',
      params: <String, String>{
        'antenna': ?antenna,
        'name': ?name,
        'numbers': ?numbers,
        'random-static-address': ?randomStaticAddress,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/bluetooth/advertisers`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothAdvertisersEndpoint {
  final MikrotikClient _client;
  const IotBluetoothAdvertisersEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/advertisers`.
  ///
  /// Equivalent to `GET /iot/bluetooth/advertisers`.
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
      '/iot/bluetooth/advertisers',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/advertisers/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/bluetooth/advertisers',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/iot/bluetooth/advertisers/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Choose a pre-configured structure for the advertisement packets. For more information see the "AD structures" section.
    String? adStructures,

    /// Channels used for advertising. (37|38|39[,ChannelMap*])
    /// Allowed: '37', '38', '39'
    String? channelMap,

    /// An option to disable or enable the Bluetooth chip to broadcast advertising packets.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Set advertising type → extended or legacy.When using legacy=no, AD structure length is extended up to 191 bytes. When using legacy=yes, AD structure length is limited at 31 bytes.Legacy advertising uses only "primary" Bluetooth channel to advertise the payload. Extended advertising uses "primary" and "secondary" channels at the same time.
    /// Allowed: 'no', 'yes'
    String? legacy,

    /// The maximal interval for broadcasting advertising packets.
    String? maxInterval,

    /// The minimal interval for broadcasting advertising packets.
    String? minInterval,
    String? numbers,

    /// The MAC address that is going to be used in the advertising packet's payload:public → To use the IEEE registered, permanent address.random-static → To use user-configurable address (will be changed on the next power-cycle).rpa-fallback-to-public → To use Resolvable Random Private Address (RPA) that can only be resolved if the receiver has our Identity Resolving Key (IRK). If RPA can not be generated, the public address will be used instead.rpa-fallback-to-random → Same as "rpa-fallback-to-public" but if RPA can not be generated, the random-static address will be used instead.
    /// Allowed: 'public', 'random-static', 'rpa-fallback-to-public', 'rpa-fallback-to-random'
    String? ownAddressType,

    /// Set "physical layer" for the device to use during advertising:CODED → the lowest rate of 125 kbps = longer range;1M → standard rate of 1 Mbps = average range;2M → the highest rate of 2 Mbps = short range;CODED is only supported by KNOT Embedded LTE.
    /// Allowed: '1M', '2M', 'CODED'
    String? phy,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/bluetooth/advertisers', itemId, <String, String>{
      'ad-structures': ?adStructures,
      'channel-map': ?channelMap,
      'disabled': ?disabled,
      'legacy': ?legacy,
      'max-interval': ?maxInterval,
      'min-interval': ?minInterval,
      'numbers': ?numbers,
      'own-address-type': ?ownAddressType,
      'phy': ?phy,
      ...extra,
    });
  }

  /// Calls `POST /iot/bluetooth/advertisers/disable` — disable.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/advertisers/edit` — edit.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'ad-structures', 'channel-map', 'legacy', 'max-interval', 'min-interval', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/bluetooth/advertisers/enable` — enable.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/advertisers/export` — export.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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
      '/iot/bluetooth/advertisers/export',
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

  /// Calls `POST /iot/bluetooth/advertisers/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/advertisers/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'ad-size', 'ad-structures', 'channel-map', 'device', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'ad-size', 'ad-structures', 'channel-map', 'device', …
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
      '/iot/bluetooth/advertisers/print',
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

  /// Calls `POST /iot/bluetooth/advertisers/reset` — reset.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> reset({
    /// Choose a pre-configured structure for the advertisement packets. For more information see the "AD structures" section.
    String? adStructures,

    /// Channels used for advertising. (37|38|39[,ChannelMap*])
    /// Allowed: '37', '38', '39'
    String? channelMap,

    /// An option to disable or enable the Bluetooth chip to broadcast advertising packets.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Set advertising type → extended or legacy.When using legacy=no, AD structure length is extended up to 191 bytes. When using legacy=yes, AD structure length is limited at 31 bytes.Legacy advertising uses only "primary" Bluetooth channel to advertise the payload. Extended advertising uses "primary" and "secondary" channels at the same time.
    /// Allowed: 'no', 'yes'
    String? legacy,

    /// The maximal interval for broadcasting advertising packets.
    String? maxInterval,

    /// The minimal interval for broadcasting advertising packets.
    String? minInterval,
    String? numbers,

    /// The MAC address that is going to be used in the advertising packet's payload:public → To use the IEEE registered, permanent address.random-static → To use user-configurable address (will be changed on the next power-cycle).rpa-fallback-to-public → To use Resolvable Random Private Address (RPA) that can only be resolved if the receiver has our Identity Resolving Key (IRK). If RPA can not be generated, the public address will be used instead.rpa-fallback-to-random → Same as "rpa-fallback-to-public" but if RPA can not be generated, the random-static address will be used instead.
    /// Allowed: 'public', 'random-static', 'rpa-fallback-to-public', 'rpa-fallback-to-random'
    String? ownAddressType,

    /// Set "physical layer" for the device to use during advertising:CODED → the lowest rate of 125 kbps = longer range;1M → standard rate of 1 Mbps = average range;2M → the highest rate of 2 Mbps = short range;CODED is only supported by KNOT Embedded LTE.
    /// Allowed: '1M', '2M', 'CODED'
    String? phy,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/reset',
      params: <String, String>{
        'ad-structures': ?adStructures,
        'channel-map': ?channelMap,
        'disabled': ?disabled,
        'legacy': ?legacy,
        'max-interval': ?maxInterval,
        'min-interval': ?minInterval,
        'numbers': ?numbers,
        'own-address-type': ?ownAddressType,
        'phy': ?phy,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/bluetooth/advertisers/ad-structures`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothAdvertisersAdStructuresEndpoint {
  final MikrotikClient _client;
  const IotBluetoothAdvertisersAdStructuresEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/advertisers/ad-structures`.
  ///
  /// Equivalent to `GET /iot/bluetooth/advertisers/ad-structures`.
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
      '/iot/bluetooth/advertisers/ad-structures',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/advertisers/ad-structures/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/bluetooth/advertisers/ad-structures',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/iot/bluetooth/advertisers/ad-structures`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// An option to copy an entry - for more information check the console documentation
    String? copyFrom,

    /// Define advertising packet's AdvData part of the payload (string value)
    String? data,

    /// Descriptive name of Bluetooth chip/interface (string value)
    String? name,

    /// An option to set AD structure's type:0x08 "Shortened Local Name" (in "text" format)0x09 "Complete Local Name" (in "text" format)0xFF "Manufacturer Specific Data" (in "hex" format)0x20 "Service Data 32-bit" (in "hex" format)
    /// Allowed: 'complete-local-name', 'manufacturer-data', 'service-data', 'short-local-name'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add(
      '/iot/bluetooth/advertisers/ad-structures',
      <String, String>{
        'copy-from': ?copyFrom,
        'data': ?data,
        'name': ?name,
        'type': ?type,
        ...extra,
      },
    );
  }

  /// Updates the record with [itemId] at `/iot/bluetooth/advertisers/ad-structures/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Define advertising packet's AdvData part of the payload (string value)
    String? data,

    /// Descriptive name of Bluetooth chip/interface (string value)
    String? name,
    String? numbers,

    /// An option to set AD structure's type:0x08 "Shortened Local Name" (in "text" format)0x09 "Complete Local Name" (in "text" format)0xFF "Manufacturer Specific Data" (in "hex" format)0x20 "Service Data 32-bit" (in "hex" format)
    /// Allowed: 'complete-local-name', 'manufacturer-data', 'service-data', 'short-local-name'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set(
      '/iot/bluetooth/advertisers/ad-structures',
      itemId,
      <String, String>{
        'data': ?data,
        'name': ?name,
        'numbers': ?numbers,
        'type': ?type,
        ...extra,
      },
    );
  }

  /// Removes the record with [itemId] from `/iot/bluetooth/advertisers/ad-structures`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/bluetooth/advertisers/ad-structures', itemId);
  }

  /// Calls `POST /iot/bluetooth/advertisers/ad-structures/edit` — edit.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'data', 'name', 'type'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/ad-structures/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/bluetooth/advertisers/ad-structures/export` — export.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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
      '/iot/bluetooth/advertisers/ad-structures/export',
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

  /// Calls `POST /iot/bluetooth/advertisers/ad-structures/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/ad-structures/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/advertisers/ad-structures/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'data', 'name', 'type'
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'data', 'name', 'type'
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
      '/iot/bluetooth/advertisers/ad-structures/print',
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

  /// Calls `POST /iot/bluetooth/advertisers/ad-structures/reset` — reset.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> reset({
    /// Define advertising packet's AdvData part of the payload (string value)
    String? data,

    /// Descriptive name of Bluetooth chip/interface (string value)
    String? name,
    String? numbers,

    /// An option to set AD structure's type:0x08 "Shortened Local Name" (in "text" format)0x09 "Complete Local Name" (in "text" format)0xFF "Manufacturer Specific Data" (in "hex" format)0x20 "Service Data 32-bit" (in "hex" format)
    /// Allowed: 'complete-local-name', 'manufacturer-data', 'service-data', 'short-local-name'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/advertisers/ad-structures/reset',
      params: <String, String>{
        'data': ?data,
        'name': ?name,
        'numbers': ?numbers,
        'type': ?type,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/bluetooth/connections`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothConnectionsEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/connections`.
  ///
  /// Equivalent to `GET /iot/bluetooth/connections`.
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
      '/iot/bluetooth/connections',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/connections/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/bluetooth/connections',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /iot/bluetooth/connections/connect` — connect.
  Future<RosResponse> connect({
    String? asValue,
    String? pdev,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/connections/connect',
      params: <String, String>{'as-value': ?asValue, 'pdev': ?pdev, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/connections/disconnect` — disconnect.
  Future<RosResponse> disconnect({
    String? asValue,
    String? pdev,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/connections/disconnect',
      params: <String, String>{'as-value': ?asValue, 'pdev': ?pdev, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/connections/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/connections/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/connections/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'direction', 'name'
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'direction', 'name'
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
      '/iot/bluetooth/connections/print',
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

/// Typed endpoints for `/iot/bluetooth/connections/async-data`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothConnectionsAsyncDataEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsAsyncDataEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/connections/async-data`.
  ///
  /// Equivalent to `GET /iot/bluetooth/connections/async-data`.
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
      '/iot/bluetooth/connections/async-data',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/connections/async-data/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/bluetooth/connections/async-data',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /iot/bluetooth/connections/async-data/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/connections/async-data/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/connections/async-data/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'data-bytes', 'data-hex', 'data-text', 'pdev', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'data-bytes', 'data-hex', 'data-text', 'pdev', …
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
      '/iot/bluetooth/connections/async-data/print',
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

/// Typed endpoints for `/iot/bluetooth/connections/async-data/clear`.
class IotBluetoothConnectionsAsyncDataClearEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsAsyncDataClearEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/connections/characteristics`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothConnectionsCharacteristicsEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsCharacteristicsEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/connections/characteristics`.
  ///
  /// Equivalent to `GET /iot/bluetooth/connections/characteristics`.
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
      '/iot/bluetooth/connections/characteristics',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/connections/characteristics/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/bluetooth/connections/characteristics',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /iot/bluetooth/connections/characteristics/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/connections/characteristics/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/connections/characteristics/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'handle', 'name', 'pdev', 'props', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'handle', 'name', 'pdev', 'props', …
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
      '/iot/bluetooth/connections/characteristics/print',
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

/// Typed endpoints for `/iot/bluetooth/connections/read`.
class IotBluetoothConnectionsReadEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsReadEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/connections/subscribe`.
class IotBluetoothConnectionsSubscribeEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsSubscribeEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/connections/unsubscribe`.
class IotBluetoothConnectionsUnsubscribeEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsUnsubscribeEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/connections/write`.
class IotBluetoothConnectionsWriteEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsWriteEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/connections/write-no-resp`.
class IotBluetoothConnectionsWriteNoRespEndpoint {
  final MikrotikClient _client;
  const IotBluetoothConnectionsWriteNoRespEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/decode-ad`.
class IotBluetoothDecodeAdEndpoint {
  final MikrotikClient _client;
  const IotBluetoothDecodeAdEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/peripheral-devices`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothPeripheralDevicesEndpoint {
  final MikrotikClient _client;
  const IotBluetoothPeripheralDevicesEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/peripheral-devices`.
  ///
  /// Equivalent to `GET /iot/bluetooth/peripheral-devices`.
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
      '/iot/bluetooth/peripheral-devices',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/peripheral-devices/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/bluetooth/peripheral-devices',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/iot/bluetooth/peripheral-devices/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Advertiser's address (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? address,

    /// Advertiser's address type
    /// Allowed: 'public', 'random'
    String? addressType,

    /// string value
    String? mtikKey,

    /// Descriptive name of Bluetooth chip/interface (string value)
    String? name,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? persist,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/iot/bluetooth/peripheral-devices', itemId, <String, String>{
          'address': ?address,
          'address-type': ?addressType,
          'mtik-key': ?mtikKey,
          'name': ?name,
          'numbers': ?numbers,
          'persist': ?persist,
          ...extra,
        });
  }

  /// Calls `POST /iot/bluetooth/peripheral-devices/edit` — edit.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'address-type', 'mtik-key', 'name', 'persist'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/peripheral-devices/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/bluetooth/peripheral-devices/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/peripheral-devices/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/peripheral-devices/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'address', 'address-type', 'beacon-types', 'eddy-battery-voltage', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'address-type', 'beacon-types', 'eddy-battery-voltage', …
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
      '/iot/bluetooth/peripheral-devices/print',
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

  /// Calls `POST /iot/bluetooth/peripheral-devices/reset` — reset.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> reset({
    /// Advertiser's address (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? address,

    /// Advertiser's address type
    /// Allowed: 'public', 'random'
    String? addressType,

    /// string value
    String? mtikKey,

    /// Descriptive name of Bluetooth chip/interface (string value)
    String? name,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? persist,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/peripheral-devices/reset',
      params: <String, String>{
        'address': ?address,
        'address-type': ?addressType,
        'mtik-key': ?mtikKey,
        'name': ?name,
        'numbers': ?numbers,
        'persist': ?persist,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/bluetooth/reset-counters`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothResetCountersEndpoint {
  final MikrotikClient _client;
  const IotBluetoothResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/scanners`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothScannersEndpoint {
  final MikrotikClient _client;
  const IotBluetoothScannersEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/scanners`.
  ///
  /// Equivalent to `GET /iot/bluetooth/scanners`.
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
      '/iot/bluetooth/scanners',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/scanners/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/bluetooth/scanners', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/bluetooth/scanners/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// An option to disable or enable the Bluetooth chip to broadcast advertising packets.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// An option to discard duplicate advertisements from the same advertiser:keep-newest → Keeps the newest report (discards the oldest). Only the newest PDU from a single AdvA will be kept.keep-oldest → Keeps the oldest report (discards the newest). Only the oldest PDU from a single AdvA will be kept. This type of PDU filtering happens at the controller level and as such it's the most efficient (energy/bandwidth-wise) method of duplicate filtering.keep-unique → Only displays advertisements that have a unique payload. Meaning, if 1+ identical payloads (AdvData) are found, only the first payload is going to be displayed, while the "clones" are discarded/ignored.off → Duplicates are not discarded. All PDUs with the same AdvA will be kept.A duplicate advertising report is an advertising report sent from the same device address. The actual data ("AdvData" part of the payload) may change/differ and it is not considered significant when determining duplicate advertising reports. Meaning that, for example, if the Bluetooth interface receives 10 payloads (payload after payload with a 1-second interval) from the same tag: if you are using the "keep-oldest" setting → Bluetooth interface will only display the first payload received (9 follow-up payloads will be filtered out) from that tag.if you are using the "keep-newest" setting → Bluetooth interface will only display the last payload received (each follow-up payload will rewrite the previous one) from that tag.
    /// Allowed: 'keep-newest', 'keep-oldest', 'keep-unique', 'off'
    String? filterDuplicates,

    /// An option to set up a filtering policy (controller-level advertisement filtering):default → When this policy is enabled, the scanner will only accept ADV_IND, ADV_NOCONN_IND, ADV_SCAN_IND, SCAN_RSP, and ADV_DIRECT_IND (where TargetA is the scanner's own Bluetooth address) PDU types.whitelist → When this policy is enabled, the scanner will only accept ADV_IND, ADV_NOCONN_IND, ADV_SCAN_IND, SCAN_RSP PDU types that are broadcasted by the advertiser, whose address is configured in the "Whitelist" section, and ADV_DIRECT_IND type PDU (where TargetA is the scanner's own Bluetooth address).
    /// Allowed: 'default', 'whitelist'
    String? filterPolicy,

    /// Time after which scanner will start scanning the next advertisement channel.
    String? interval,
    String? numbers,

    /// The MAC address that is going to be used in the advertising packet's payload:public → To use the IEEE registered, permanent address.random-static → To use user-configurable address (will be changed on the next power-cycle).rpa-fallback-to-public → To use Resolvable Random Private Address (RPA) that can only be resolved if the receiver has our Identity Resolving Key (IRK). If RPA can not be generated, the public address will be used instead.rpa-fallback-to-random → Same as "rpa-fallback-to-public" but if RPA can not be generated, the random-static address will be used instead.
    /// Allowed: 'public', 'random-static', 'rpa-fallback-to-public', 'rpa-fallback-to-random'
    String? ownAddressType,

    /// Set "physical layer" for the device to use during advertising:CODED → the lowest rate of 125 kbps = longer range;1M → standard rate of 1 Mbps = average range;2M → the highest rate of 2 Mbps = short range;CODED is only supported by KNOT Embedded LTE.
    /// Allowed: '1M', '2M', 'CODED'
    String? phy,

    /// An option to set AD structure's type:0x08 "Shortened Local Name" (in "text" format)0x09 "Complete Local Name" (in "text" format)0xFF "Manufacturer Specific Data" (in "hex" format)0x20 "Service Data 32-bit" (in "hex" format)
    /// Allowed: 'active', 'passive'
    String? type,

    /// The time that the scanner will spend scanning a single advertisement channel.
    String? window,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/bluetooth/scanners', itemId, <String, String>{
      'disabled': ?disabled,
      'filter-duplicates': ?filterDuplicates,
      'filter-policy': ?filterPolicy,
      'interval': ?interval,
      'numbers': ?numbers,
      'own-address-type': ?ownAddressType,
      'phy': ?phy,
      'type': ?type,
      'window': ?window,
      ...extra,
    });
  }

  /// Calls `POST /iot/bluetooth/scanners/disable` — disable.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/scanners/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/scanners/edit` — edit.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'filter-duplicates', 'filter-policy', 'interval', 'own-address-type', 'phy', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/scanners/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/bluetooth/scanners/enable` — enable.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/scanners/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/scanners/export` — export.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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
      '/iot/bluetooth/scanners/export',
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

  /// Calls `POST /iot/bluetooth/scanners/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/scanners/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/scanners/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'device', 'disabled', 'filter-duplicates', 'filter-policy', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'device', 'disabled', 'filter-duplicates', 'filter-policy', …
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
      '/iot/bluetooth/scanners/print',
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

  /// Calls `POST /iot/bluetooth/scanners/reset` — reset.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> reset({
    /// An option to disable or enable the Bluetooth chip to broadcast advertising packets.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// An option to discard duplicate advertisements from the same advertiser:keep-newest → Keeps the newest report (discards the oldest). Only the newest PDU from a single AdvA will be kept.keep-oldest → Keeps the oldest report (discards the newest). Only the oldest PDU from a single AdvA will be kept. This type of PDU filtering happens at the controller level and as such it's the most efficient (energy/bandwidth-wise) method of duplicate filtering.keep-unique → Only displays advertisements that have a unique payload. Meaning, if 1+ identical payloads (AdvData) are found, only the first payload is going to be displayed, while the "clones" are discarded/ignored.off → Duplicates are not discarded. All PDUs with the same AdvA will be kept.A duplicate advertising report is an advertising report sent from the same device address. The actual data ("AdvData" part of the payload) may change/differ and it is not considered significant when determining duplicate advertising reports. Meaning that, for example, if the Bluetooth interface receives 10 payloads (payload after payload with a 1-second interval) from the same tag: if you are using the "keep-oldest" setting → Bluetooth interface will only display the first payload received (9 follow-up payloads will be filtered out) from that tag.if you are using the "keep-newest" setting → Bluetooth interface will only display the last payload received (each follow-up payload will rewrite the previous one) from that tag.
    /// Allowed: 'keep-newest', 'keep-oldest', 'keep-unique', 'off'
    String? filterDuplicates,

    /// An option to set up a filtering policy (controller-level advertisement filtering):default → When this policy is enabled, the scanner will only accept ADV_IND, ADV_NOCONN_IND, ADV_SCAN_IND, SCAN_RSP, and ADV_DIRECT_IND (where TargetA is the scanner's own Bluetooth address) PDU types.whitelist → When this policy is enabled, the scanner will only accept ADV_IND, ADV_NOCONN_IND, ADV_SCAN_IND, SCAN_RSP PDU types that are broadcasted by the advertiser, whose address is configured in the "Whitelist" section, and ADV_DIRECT_IND type PDU (where TargetA is the scanner's own Bluetooth address).
    /// Allowed: 'default', 'whitelist'
    String? filterPolicy,

    /// Time after which scanner will start scanning the next advertisement channel.
    String? interval,
    String? numbers,

    /// The MAC address that is going to be used in the advertising packet's payload:public → To use the IEEE registered, permanent address.random-static → To use user-configurable address (will be changed on the next power-cycle).rpa-fallback-to-public → To use Resolvable Random Private Address (RPA) that can only be resolved if the receiver has our Identity Resolving Key (IRK). If RPA can not be generated, the public address will be used instead.rpa-fallback-to-random → Same as "rpa-fallback-to-public" but if RPA can not be generated, the random-static address will be used instead.
    /// Allowed: 'public', 'random-static', 'rpa-fallback-to-public', 'rpa-fallback-to-random'
    String? ownAddressType,

    /// Set "physical layer" for the device to use during advertising:CODED → the lowest rate of 125 kbps = longer range;1M → standard rate of 1 Mbps = average range;2M → the highest rate of 2 Mbps = short range;CODED is only supported by KNOT Embedded LTE.
    /// Allowed: '1M', '2M', 'CODED'
    String? phy,

    /// An option to set AD structure's type:0x08 "Shortened Local Name" (in "text" format)0x09 "Complete Local Name" (in "text" format)0xFF "Manufacturer Specific Data" (in "hex" format)0x20 "Service Data 32-bit" (in "hex" format)
    /// Allowed: 'active', 'passive'
    String? type,

    /// The time that the scanner will spend scanning a single advertisement channel.
    String? window,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/scanners/reset',
      params: <String, String>{
        'disabled': ?disabled,
        'filter-duplicates': ?filterDuplicates,
        'filter-policy': ?filterPolicy,
        'interval': ?interval,
        'numbers': ?numbers,
        'own-address-type': ?ownAddressType,
        'phy': ?phy,
        'type': ?type,
        'window': ?window,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/bluetooth/scanners/advertisements`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothScannersAdvertisementsEndpoint {
  final MikrotikClient _client;
  const IotBluetoothScannersAdvertisementsEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/scanners/advertisements`.
  ///
  /// Equivalent to `GET /iot/bluetooth/scanners/advertisements`.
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
      '/iot/bluetooth/scanners/advertisements',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/scanners/advertisements/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/bluetooth/scanners/advertisements',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /iot/bluetooth/scanners/advertisements/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/scanners/advertisements/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/scanners/advertisements/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'address', 'address-type', 'data', 'device', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'address-type', 'data', 'device', …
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
      '/iot/bluetooth/scanners/advertisements/print',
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

/// Typed endpoints for `/iot/bluetooth/scanners/advertisements/clear`.
class IotBluetoothScannersAdvertisementsClearEndpoint {
  final MikrotikClient _client;
  const IotBluetoothScannersAdvertisementsClearEndpoint(this._client);
}

/// Typed endpoints for `/iot/bluetooth/whitelist`.
///
/// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
class IotBluetoothWhitelistEndpoint {
  final MikrotikClient _client;
  const IotBluetoothWhitelistEndpoint(this._client);

  /// Lists all records from `/iot/bluetooth/whitelist`.
  ///
  /// Equivalent to `GET /iot/bluetooth/whitelist`.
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
      '/iot/bluetooth/whitelist',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/bluetooth/whitelist/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/bluetooth/whitelist', itemId, proplist: proplist);
  }

  /// Creates a new record at `/iot/bluetooth/whitelist`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Advertiser's address (string value)
    String? address,

    /// Advertiser's address type
    /// Allowed: 'any', 'public', 'random'
    String? addressType,

    /// Short description of the whitelisted entry (string value)
    String? comment,

    /// An option to copy an entry - for more information check the console documentation
    String? copyFrom,

    /// Select the Bluetooth interface/chip name
    String? device,

    /// An option to disable or enable the Bluetooth chip to broadcast advertising packets.
    /// Allowed: 'no', 'yes'
    String? disabled,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/iot/bluetooth/whitelist', <String, String>{
      'address': ?address,
      'address-type': ?addressType,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'device': ?device,
      'disabled': ?disabled,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/iot/bluetooth/whitelist/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Advertiser's address (string value)
    String? address,

    /// Advertiser's address type
    /// Allowed: 'any', 'public', 'random'
    String? addressType,

    /// Short description of the whitelisted entry (string value)
    String? comment,

    /// Select the Bluetooth interface/chip name
    String? device,

    /// An option to disable or enable the Bluetooth chip to broadcast advertising packets.
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/bluetooth/whitelist', itemId, <String, String>{
      'address': ?address,
      'address-type': ?addressType,
      'comment': ?comment,
      'device': ?device,
      'disabled': ?disabled,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/iot/bluetooth/whitelist`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/bluetooth/whitelist', itemId);
  }

  /// Calls `POST /iot/bluetooth/whitelist/comment` — comment.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> comment({
    /// Short description of the whitelisted entry (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/whitelist/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/bluetooth/whitelist/disable` — disable.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/whitelist/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/whitelist/edit` — edit.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'address-type', 'comment', 'device'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/whitelist/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/bluetooth/whitelist/enable` — enable.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/whitelist/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/whitelist/export` — export.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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
      '/iot/bluetooth/whitelist/export',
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

  /// Calls `POST /iot/bluetooth/whitelist/find` — find.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/whitelist/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/bluetooth/whitelist/print` — print.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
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

    /// Allowed: 'about', 'address', 'address-type', 'comment', 'device', …
    String? groupBy,

    /// Time after which scanner will start scanning the next advertisement channel. (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'address-type', 'comment', 'device', …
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
      '/iot/bluetooth/whitelist/print',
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

  /// Calls `POST /iot/bluetooth/whitelist/reset` — reset.
  ///
  /// See: [RouterOS Manual — Bluetooth](https://help.mikrotik.com/docs/spaces/ROS/pages/78086201/Bluetooth)
  Future<RosResponse> reset({
    /// Advertiser's address (string value)
    String? address,

    /// Advertiser's address type
    /// Allowed: 'any', 'public', 'random'
    String? addressType,

    /// Short description of the whitelisted entry (string value)
    String? comment,

    /// Select the Bluetooth interface/chip name
    String? device,

    /// An option to disable or enable the Bluetooth chip to broadcast advertising packets.
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/bluetooth/whitelist/reset',
      params: <String, String>{
        'address': ?address,
        'address-type': ?addressType,
        'comment': ?comment,
        'device': ?device,
        'disabled': ?disabled,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/lora`.
///
/// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
class IotLoraEndpoint {
  final MikrotikClient _client;
  const IotLoraEndpoint(this._client);

  /// Lists all records from `/iot/lora`.
  ///
  /// Equivalent to `GET /iot/lora`.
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
    return _client.print('/iot/lora', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/lora/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/lora/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? alt,

    /// Allowed: 'MMCX', 'uFL'
    String? antenna,
    String? antennaGain,

    /// Allowed: '2.4-ghz', 'as-923', 'au-915-1', 'au-915-2', 'custom', …
    String? channelPlan,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// crc-validation|dev-addr-validation|proprietary-traffic[,Forward*]
    /// Allowed: 'crc-validation', 'dev-addr-validation', 'proprietary-traffic'
    String? forward,

    /// string value
    String? gatewayId,
    String? lat,

    /// Allowed: 'no', 'yes'
    String? lbtEnabled,
    String? listenTime,
    String? long,

    /// string value, min length 1
    String? name,

    /// Allowed: 'private', 'public'
    String? network,
    String? numbers,
    String? rssiThreshold,
    String? servers,

    /// Allowed: 'no', 'yes'
    String? spoofGps,
    String? txImmediateDelayUs,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/lora', itemId, <String, String>{
      'alt': ?alt,
      'antenna': ?antenna,
      'antenna-gain': ?antennaGain,
      'channel-plan': ?channelPlan,
      'disabled': ?disabled,
      'forward': ?forward,
      'gateway-id': ?gatewayId,
      'lat': ?lat,
      'lbt-enabled': ?lbtEnabled,
      'listen-time': ?listenTime,
      'long': ?long,
      'name': ?name,
      'network': ?network,
      'numbers': ?numbers,
      'rssi-threshold': ?rssiThreshold,
      'servers': ?servers,
      'spoof-gps': ?spoofGps,
      'tx-immediate-delay-us': ?txImmediateDelayUs,
      ...extra,
    });
  }

  /// Calls `POST /iot/lora/disable` — disable.
  ///
  /// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/lora/edit` — edit.
  ///
  /// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'alt', 'antenna', 'antenna-gain', 'channel-plan', 'forward', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/lora/enable` — enable.
  ///
  /// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/lora/export` — export.
  ///
  /// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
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
      '/iot/lora/export',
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

  /// Calls `POST /iot/lora/find` — find.
  ///
  /// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/lora/print` — print.
  ///
  /// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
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

    /// Allowed: 'about', 'alt', 'antenna', 'antenna-gain', 'band', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'alt', 'antenna', 'antenna-gain', 'band', …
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
      '/iot/lora/print',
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

  /// Calls `POST /iot/lora/reset` — reset.
  ///
  /// See: [RouterOS Manual — Lora](https://help.mikrotik.com/docs/spaces/ROS/pages/16351615/Lora)
  Future<RosResponse> reset({
    String? alt,

    /// Allowed: 'MMCX', 'uFL'
    String? antenna,
    String? antennaGain,

    /// Allowed: '2.4-ghz', 'as-923', 'au-915-1', 'au-915-2', 'custom', …
    String? channelPlan,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// crc-validation|dev-addr-validation|proprietary-traffic[,Forward*]
    /// Allowed: 'crc-validation', 'dev-addr-validation', 'proprietary-traffic'
    String? forward,

    /// string value
    String? gatewayId,
    String? lat,

    /// Allowed: 'no', 'yes'
    String? lbtEnabled,
    String? listenTime,
    String? long,

    /// string value, min length 1
    String? name,

    /// Allowed: 'private', 'public'
    String? network,
    String? numbers,
    String? rssiThreshold,
    String? servers,

    /// Allowed: 'no', 'yes'
    String? spoofGps,
    String? txImmediateDelayUs,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/reset',
      params: <String, String>{
        'alt': ?alt,
        'antenna': ?antenna,
        'antenna-gain': ?antennaGain,
        'channel-plan': ?channelPlan,
        'disabled': ?disabled,
        'forward': ?forward,
        'gateway-id': ?gatewayId,
        'lat': ?lat,
        'lbt-enabled': ?lbtEnabled,
        'listen-time': ?listenTime,
        'long': ?long,
        'name': ?name,
        'network': ?network,
        'numbers': ?numbers,
        'rssi-threshold': ?rssiThreshold,
        'servers': ?servers,
        'spoof-gps': ?spoofGps,
        'tx-immediate-delay-us': ?txImmediateDelayUs,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/lora/channels`.
class IotLoraChannelsEndpoint {
  final MikrotikClient _client;
  const IotLoraChannelsEndpoint(this._client);

  /// Lists all records from `/iot/lora/channels`.
  ///
  /// Equivalent to `GET /iot/lora/channels`.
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
    return _client.print('/iot/lora/channels', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/lora/channels/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora/channels', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/lora/channels/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: '125_kHz', '15.6_kHz', '1600_kHz', '200_kHz', '250_kHz', …
    String? bandwidth,
    String? datarate,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? freqOff,
    String? numbers,

    /// Allowed: 'radio0', 'radio1', 'radio2', 'radio3'
    String? radio,

    /// Allowed: 'SF10', 'SF11', 'SF12', 'SF5', 'SF6', …
    String? spreadFactor,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/lora/channels', itemId, <String, String>{
      'bandwidth': ?bandwidth,
      'datarate': ?datarate,
      'disabled': ?disabled,
      'freq-off': ?freqOff,
      'numbers': ?numbers,
      'radio': ?radio,
      'spread-factor': ?spreadFactor,
      ...extra,
    });
  }

  /// Calls `POST /iot/lora/channels/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/channels/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/lora/channels/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bandwidth', 'datarate', 'freq-off', 'radio', 'spread-factor'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/channels/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/lora/channels/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/channels/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/lora/channels/export` — export.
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
      '/iot/lora/channels/export',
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

  /// Calls `POST /iot/lora/channels/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/channels/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/lora/channels/print` — print.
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

    /// Allowed: 'about', 'bandwidth', 'datarate', 'disabled', 'freq', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bandwidth', 'datarate', 'disabled', 'freq', …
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
      '/iot/lora/channels/print',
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

  /// Calls `POST /iot/lora/channels/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: '125_kHz', '15.6_kHz', '1600_kHz', '200_kHz', '250_kHz', …
    String? bandwidth,
    String? datarate,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? freqOff,
    String? numbers,

    /// Allowed: 'radio0', 'radio1', 'radio2', 'radio3'
    String? radio,

    /// Allowed: 'SF10', 'SF11', 'SF12', 'SF5', 'SF6', …
    String? spreadFactor,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/channels/reset',
      params: <String, String>{
        'bandwidth': ?bandwidth,
        'datarate': ?datarate,
        'disabled': ?disabled,
        'freq-off': ?freqOff,
        'numbers': ?numbers,
        'radio': ?radio,
        'spread-factor': ?spreadFactor,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/lora/joineui`.
class IotLoraJoineuiEndpoint {
  final MikrotikClient _client;
  const IotLoraJoineuiEndpoint(this._client);

  /// Lists all records from `/iot/lora/joineui`.
  ///
  /// Equivalent to `GET /iot/lora/joineui`.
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
    return _client.print('/iot/lora/joineui', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/lora/joineui/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora/joineui', itemId, proplist: proplist);
  }

  /// Creates a new record at `/iot/lora/joineui`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// string value, min length 1
    String? joineuis,

    /// Allowed: 'no', 'yes'
    String? logging,

    /// string value, min length 1
    String? name,

    /// Allowed: 'blacklist', 'whitelist'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/iot/lora/joineui', <String, String>{
      'copy-from': ?copyFrom,
      'joineuis': ?joineuis,
      'logging': ?logging,
      'name': ?name,
      'type': ?type,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/iot/lora/joineui/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value, min length 1
    String? joineuis,

    /// Allowed: 'no', 'yes'
    String? logging,

    /// string value, min length 1
    String? name,
    String? numbers,

    /// Allowed: 'blacklist', 'whitelist'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/lora/joineui', itemId, <String, String>{
      'joineuis': ?joineuis,
      'logging': ?logging,
      'name': ?name,
      'numbers': ?numbers,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/iot/lora/joineui`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/lora/joineui', itemId);
  }

  /// Calls `POST /iot/lora/joineui/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'joineuis', 'logging', 'name', 'type'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/joineui/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/lora/joineui/export` — export.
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
      '/iot/lora/joineui/export',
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

  /// Calls `POST /iot/lora/joineui/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/joineui/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/lora/joineui/print` — print.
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

    /// Allowed: 'about', 'joineuis', 'logging', 'name', 'type'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'joineuis', 'logging', 'name', 'type'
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
      '/iot/lora/joineui/print',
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

  /// Calls `POST /iot/lora/joineui/reset` — reset.
  Future<RosResponse> reset({
    /// string value, min length 1
    String? joineuis,

    /// Allowed: 'no', 'yes'
    String? logging,

    /// string value, min length 1
    String? name,
    String? numbers,

    /// Allowed: 'blacklist', 'whitelist'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/joineui/reset',
      params: <String, String>{
        'joineuis': ?joineuis,
        'logging': ?logging,
        'name': ?name,
        'numbers': ?numbers,
        'type': ?type,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/lora/netid`.
class IotLoraNetidEndpoint {
  final MikrotikClient _client;
  const IotLoraNetidEndpoint(this._client);

  /// Lists all records from `/iot/lora/netid`.
  ///
  /// Equivalent to `GET /iot/lora/netid`.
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
    return _client.print('/iot/lora/netid', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/lora/netid/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora/netid', itemId, proplist: proplist);
  }

  /// Creates a new record at `/iot/lora/netid`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? logging,

    /// string value, min length 1
    String? name,

    /// string value, min length 1
    String? netids,

    /// Allowed: 'blacklist', 'whitelist'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/iot/lora/netid', <String, String>{
      'copy-from': ?copyFrom,
      'logging': ?logging,
      'name': ?name,
      'netids': ?netids,
      'type': ?type,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/iot/lora/netid/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? logging,

    /// string value, min length 1
    String? name,

    /// string value, min length 1
    String? netids,
    String? numbers,

    /// Allowed: 'blacklist', 'whitelist'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/lora/netid', itemId, <String, String>{
      'logging': ?logging,
      'name': ?name,
      'netids': ?netids,
      'numbers': ?numbers,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/iot/lora/netid`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/lora/netid', itemId);
  }

  /// Calls `POST /iot/lora/netid/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'logging', 'name', 'netids', 'type'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/netid/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/lora/netid/export` — export.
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
      '/iot/lora/netid/export',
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

  /// Calls `POST /iot/lora/netid/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/netid/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/lora/netid/print` — print.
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

    /// Allowed: 'about', 'logging', 'name', 'netids', 'type'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'logging', 'name', 'netids', 'type'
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
      '/iot/lora/netid/print',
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

  /// Calls `POST /iot/lora/netid/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? logging,

    /// string value, min length 1
    String? name,

    /// string value, min length 1
    String? netids,
    String? numbers,

    /// Allowed: 'blacklist', 'whitelist'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/netid/reset',
      params: <String, String>{
        'logging': ?logging,
        'name': ?name,
        'netids': ?netids,
        'numbers': ?numbers,
        'type': ?type,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/lora/radios`.
class IotLoraRadiosEndpoint {
  final MikrotikClient _client;
  const IotLoraRadiosEndpoint(this._client);

  /// Lists all records from `/iot/lora/radios`.
  ///
  /// Equivalent to `GET /iot/lora/radios`.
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
    return _client.print('/iot/lora/radios', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/lora/radios/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora/radios', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/lora/radios/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? centerFreq,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    String? txFreqMax,
    String? txFreqMin,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/lora/radios', itemId, <String, String>{
      'center-freq': ?centerFreq,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'tx-freq-max': ?txFreqMax,
      'tx-freq-min': ?txFreqMin,
      ...extra,
    });
  }

  /// Calls `POST /iot/lora/radios/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/radios/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/lora/radios/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'center-freq', 'tx-freq-max', 'tx-freq-min'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/radios/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/lora/radios/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/radios/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/lora/radios/export` — export.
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
      '/iot/lora/radios/export',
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

  /// Calls `POST /iot/lora/radios/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/radios/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/lora/radios/print` — print.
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

    /// Allowed: 'about', 'center-freq', 'disabled', 'name', 'rssi-off', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'center-freq', 'disabled', 'name', 'rssi-off', …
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
      '/iot/lora/radios/print',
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

  /// Calls `POST /iot/lora/radios/reset` — reset.
  Future<RosResponse> reset({
    String? centerFreq,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,
    String? txFreqMax,
    String? txFreqMin,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/radios/reset',
      params: <String, String>{
        'center-freq': ?centerFreq,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'tx-freq-max': ?txFreqMax,
        'tx-freq-min': ?txFreqMin,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/lora/reset-devices`.
class IotLoraResetDevicesEndpoint {
  final MikrotikClient _client;
  const IotLoraResetDevicesEndpoint(this._client);
}

/// Typed endpoints for `/iot/lora/send`.
class IotLoraSendEndpoint {
  final MikrotikClient _client;
  const IotLoraSendEndpoint(this._client);
}

/// Typed endpoints for `/iot/lora/servers`.
class IotLoraServersEndpoint {
  final MikrotikClient _client;
  const IotLoraServersEndpoint(this._client);

  /// Lists all records from `/iot/lora/servers`.
  ///
  /// Equivalent to `GET /iot/lora/servers`.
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
    return _client.print('/iot/lora/servers', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/lora/servers/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora/servers', itemId, proplist: proplist);
  }

  /// Creates a new record at `/iot/lora/servers`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value, min length 1
    String? address,

    /// Allowed: 'none'
    String? certificate,
    String? copyFrom,
    String? downPort,
    String? interval,
    String? joineui,

    /// string value, min length 1
    String? key,

    /// string value, min length 1
    String? name,
    String? netid,
    String? port,

    /// Allowed: 'CUPS', 'LNS', 'UDP'
    String? protocol,

    /// Allowed: 'no', 'yes'
    String? ssl,
    String? upPort,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/iot/lora/servers', <String, String>{
      'address': ?address,
      'certificate': ?certificate,
      'copy-from': ?copyFrom,
      'down-port': ?downPort,
      'interval': ?interval,
      'joineui': ?joineui,
      'key': ?key,
      'name': ?name,
      'netid': ?netid,
      'port': ?port,
      'protocol': ?protocol,
      'ssl': ?ssl,
      'up-port': ?upPort,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/iot/lora/servers/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value, min length 1
    String? address,

    /// Allowed: 'none'
    String? certificate,
    String? downPort,
    String? interval,
    String? joineui,

    /// string value, min length 1
    String? key,

    /// string value, min length 1
    String? name,
    String? netid,
    String? numbers,
    String? port,

    /// Allowed: 'CUPS', 'LNS', 'UDP'
    String? protocol,

    /// Allowed: 'no', 'yes'
    String? ssl,
    String? upPort,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/lora/servers', itemId, <String, String>{
      'address': ?address,
      'certificate': ?certificate,
      'down-port': ?downPort,
      'interval': ?interval,
      'joineui': ?joineui,
      'key': ?key,
      'name': ?name,
      'netid': ?netid,
      'numbers': ?numbers,
      'port': ?port,
      'protocol': ?protocol,
      'ssl': ?ssl,
      'up-port': ?upPort,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/iot/lora/servers`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/lora/servers', itemId);
  }

  /// Calls `POST /iot/lora/servers/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'certificate', 'down-port', 'interval', 'joineui', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/servers/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/lora/servers/export` — export.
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
      '/iot/lora/servers/export',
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

  /// Calls `POST /iot/lora/servers/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/servers/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/lora/servers/print` — print.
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

    /// Allowed: 'about', 'address', 'certificate', 'down-port', 'interval', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'certificate', 'down-port', 'interval', …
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
      '/iot/lora/servers/print',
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

  /// Calls `POST /iot/lora/servers/reset` — reset.
  Future<RosResponse> reset({
    /// string value, min length 1
    String? address,

    /// Allowed: 'none'
    String? certificate,
    String? downPort,
    String? interval,
    String? joineui,

    /// string value, min length 1
    String? key,

    /// string value, min length 1
    String? name,
    String? netid,
    String? numbers,
    String? port,

    /// Allowed: 'CUPS', 'LNS', 'UDP'
    String? protocol,

    /// Allowed: 'no', 'yes'
    String? ssl,
    String? upPort,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/servers/reset',
      params: <String, String>{
        'address': ?address,
        'certificate': ?certificate,
        'down-port': ?downPort,
        'interval': ?interval,
        'joineui': ?joineui,
        'key': ?key,
        'name': ?name,
        'netid': ?netid,
        'numbers': ?numbers,
        'port': ?port,
        'protocol': ?protocol,
        'ssl': ?ssl,
        'up-port': ?upPort,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/lora/servers/reset-servers`.
class IotLoraServersResetServersEndpoint {
  final MikrotikClient _client;
  const IotLoraServersResetServersEndpoint(this._client);
}

/// Typed endpoints for `/iot/lora/traffic`.
class IotLoraTrafficEndpoint {
  final MikrotikClient _client;
  const IotLoraTrafficEndpoint(this._client);

  /// Lists all records from `/iot/lora/traffic`.
  ///
  /// Equivalent to `GET /iot/lora/traffic`.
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
    return _client.print('/iot/lora/traffic', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/lora/traffic/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora/traffic', itemId, proplist: proplist);
  }

  /// Calls `POST /iot/lora/traffic/export` — export.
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
      '/iot/lora/traffic/export',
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

  /// Calls `POST /iot/lora/traffic/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/traffic/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/lora/traffic/print` — print.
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

    /// Allowed: 'about', 'band', 'coderate', 'counter', 'crc', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'band', 'coderate', 'counter', 'crc', …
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
      '/iot/lora/traffic/print',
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

/// Typed endpoints for `/iot/lora/traffic/clear`.
class IotLoraTrafficClearEndpoint {
  final MikrotikClient _client;
  const IotLoraTrafficClearEndpoint(this._client);
}

/// Typed endpoints for `/iot/lora/traffic/options`.
class IotLoraTrafficOptionsEndpoint {
  final MikrotikClient _client;
  const IotLoraTrafficOptionsEndpoint(this._client);

  /// Lists all records from `/iot/lora/traffic/options`.
  ///
  /// Equivalent to `GET /iot/lora/traffic/options`.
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
    return _client.print(
      '/iot/lora/traffic/options',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/lora/traffic/options/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/lora/traffic/options', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/lora/traffic/options/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? crcErrors,
    String? pcktLimit,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/lora/traffic/options', itemId, <String, String>{
      'crc-errors': ?crcErrors,
      'pckt-limit': ?pcktLimit,
      ...extra,
    });
  }

  /// Calls `POST /iot/lora/traffic/options/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'crc-errors', 'pckt-limit'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/traffic/options/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /iot/lora/traffic/options/export` — export.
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
      '/iot/lora/traffic/options/export',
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

  /// Calls `POST /iot/lora/traffic/options/print` — print.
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
      '/iot/lora/traffic/options/print',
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

  /// Calls `POST /iot/lora/traffic/options/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? crcErrors,
    String? pcktLimit,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/lora/traffic/options/reset',
      params: <String, String>{
        'crc-errors': ?crcErrors,
        'pckt-limit': ?pcktLimit,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/modbus`.
class IotModbusEndpoint {
  final MikrotikClient _client;
  const IotModbusEndpoint(this._client);

  /// Lists all records from `/iot/modbus`.
  ///
  /// Equivalent to `GET /iot/modbus`.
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
    return _client.print('/iot/modbus', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/modbus/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/modbus', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/modbus/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? disableSecurityRules,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'serial0'
    String? hardwarePort,
    String? interframeGap,
    String? rxSwitchOffset,
    String? tcpPort,
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/modbus', itemId, <String, String>{
      'disable-security-rules': ?disableSecurityRules,
      'disabled': ?disabled,
      'hardware-port': ?hardwarePort,
      'interframe-gap': ?interframeGap,
      'rx-switch-offset': ?rxSwitchOffset,
      'tcp-port': ?tcpPort,
      'timeout': ?timeout,
      ...extra,
    });
  }

  /// Calls `POST /iot/modbus/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'disable-security-rules', 'disabled', 'hardware-port', 'interframe-gap', 'rx-switch-offset', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /iot/modbus/export` — export.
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
      '/iot/modbus/export',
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

  /// Calls `POST /iot/modbus/print` — print.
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
      '/iot/modbus/print',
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

  /// Calls `POST /iot/modbus/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? disableSecurityRules,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'serial0'
    String? hardwarePort,
    String? interframeGap,
    String? rxSwitchOffset,
    String? tcpPort,
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/reset',
      params: <String, String>{
        'disable-security-rules': ?disableSecurityRules,
        'disabled': ?disabled,
        'hardware-port': ?hardwarePort,
        'interframe-gap': ?interframeGap,
        'rx-switch-offset': ?rxSwitchOffset,
        'tcp-port': ?tcpPort,
        'timeout': ?timeout,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/modbus/read-holding-registers`.
class IotModbusReadHoldingRegistersEndpoint {
  final MikrotikClient _client;
  const IotModbusReadHoldingRegistersEndpoint(this._client);
}

/// Typed endpoints for `/iot/modbus/security-rules`.
class IotModbusSecurityRulesEndpoint {
  final MikrotikClient _client;
  const IotModbusSecurityRulesEndpoint(this._client);

  /// Lists all records from `/iot/modbus/security-rules`.
  ///
  /// Equivalent to `GET /iot/modbus/security-rules`.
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
      '/iot/modbus/security-rules',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/modbus/security-rules/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/modbus/security-rules',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/iot/modbus/security-rules`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? allowedFunctionCodes,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipRange,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/iot/modbus/security-rules', <String, String>{
      'allowed-function-codes': ?allowedFunctionCodes,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'ip-range': ?ipRange,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/iot/modbus/security-rules/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? allowedFunctionCodes,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipRange,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/modbus/security-rules', itemId, <String, String>{
      'allowed-function-codes': ?allowedFunctionCodes,
      'comment': ?comment,
      'disabled': ?disabled,
      'ip-range': ?ipRange,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/iot/modbus/security-rules`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/modbus/security-rules', itemId);
  }

  /// Calls `POST /iot/modbus/security-rules/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/security-rules/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/modbus/security-rules/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/security-rules/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/modbus/security-rules/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'allowed-function-codes', 'comment', 'ip-range'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/security-rules/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/modbus/security-rules/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/security-rules/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /iot/modbus/security-rules/export` — export.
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
      '/iot/modbus/security-rules/export',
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

  /// Calls `POST /iot/modbus/security-rules/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/security-rules/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/modbus/security-rules/print` — print.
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

    /// Allowed: 'about', 'allowed-function-codes', 'comment', 'disabled', 'ip-range'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'allowed-function-codes', 'comment', 'disabled', 'ip-range'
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
      '/iot/modbus/security-rules/print',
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

  /// Calls `POST /iot/modbus/security-rules/reset` — reset.
  Future<RosResponse> reset({
    String? allowedFunctionCodes,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipRange,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/modbus/security-rules/reset',
      params: <String, String>{
        'allowed-function-codes': ?allowedFunctionCodes,
        'comment': ?comment,
        'disabled': ?disabled,
        'ip-range': ?ipRange,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/modbus/transceive`.
class IotModbusTransceiveEndpoint {
  final MikrotikClient _client;
  const IotModbusTransceiveEndpoint(this._client);
}

/// Typed endpoints for `/iot/mqtt`.
///
/// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
class IotMqttEndpoint {
  final MikrotikClient _client;
  const IotMqttEndpoint(this._client);

  /// Lists all records from `/iot/mqtt`.
  ///
  /// Equivalent to `GET /iot/mqtt`.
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
    return _client.print('/iot/mqtt', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/mqtt/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/mqtt', itemId, proplist: proplist);
  }

  /// Calls `POST /iot/mqtt/connect` — connect.
  Future<RosResponse> connect({
    String? asValue,
    String? broker,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/connect',
      params: <String, String>{
        'as-value': ?asValue,
        'broker': ?broker,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/mqtt/disconnect` — disconnect.
  Future<RosResponse> disconnect({
    String? asValue,
    String? broker,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/disconnect',
      params: <String, String>{
        'as-value': ?asValue,
        'broker': ?broker,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/mqtt/export` — export.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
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
      '/iot/mqtt/export',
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

  /// Calls `POST /iot/mqtt/print` — print.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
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
      '/iot/mqtt/print',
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
}

/// Typed endpoints for `/iot/mqtt/brokers`.
///
/// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
class IotMqttBrokersEndpoint {
  final MikrotikClient _client;
  const IotMqttBrokersEndpoint(this._client);

  /// Lists all records from `/iot/mqtt/brokers`.
  ///
  /// Equivalent to `GET /iot/mqtt/brokers`.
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
    return _client.print('/iot/mqtt/brokers', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/mqtt/brokers/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/mqtt/brokers', itemId, proplist: proplist);
  }

  /// Creates a new record at `/iot/mqtt/brokers`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// IP address or hostname of the broker. (string value)
    String? address,

    /// When enabled, after the connection with the MQTT broker goes down/gets interrupted, RouterOS will try to re-establish the connection over and over again.
    /// Allowed: 'no', 'yes'
    String? autoConnect,

    /// The certificate that is going to be used for the SSL connection.
    /// Allowed: 'none'
    String? certificate,

    /// A unique ID used for the connection. The broker uses this ID to identify the client. (string value)
    String? clientId,
    String? copyFrom,

    /// A parameter that defines the time (in seconds), after which the client should "ping" the MQTT broker that it is "alive", to ensure the connection stays ongoing. This value should be set according to MQTT broker settings.
    String? keepAlive,

    /// Descriptive name of the broker. (string value)
    String? name,

    /// A parameter that defines how many scripts the on-message feature for this broker is allowed to run at the exact same time. Can be useful to reduce CPU, in cases when a large number of messages are constantly published.
    /// Allowed: 'off'
    String? parallelScriptsLimit,

    /// Password for the broker (if required by the broker). (string value)
    String? password,

    /// Network port used by the broker.
    String? port,

    /// Secure Socket Layer configuration.
    /// Allowed: 'no', 'yes'
    String? ssl,

    /// Username for the broker (if required by the broker). (string value)
    String? username,

    /// Configures a Last Will and Testament (LWT) message, which is going to be sent to the broker during the connection. This message will get stored on the broker. The message will not get published (by the broker), unless RouterOS unexpectedly disconnects from the broker (without sending proper "DISCONNECT" packet). (string value)
    String? willMessage,

    /// Configure QoS value for the LWT message.
    String? willQos,

    /// Configure whether to retain LWT message or not to retain it.
    /// Allowed: 'no', 'yes'
    String? willRetain,

    /// Configure an LWT topic, where the will-message should be published. (string value)
    String? willTopic,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/iot/mqtt/brokers', <String, String>{
      'address': ?address,
      'auto-connect': ?autoConnect,
      'certificate': ?certificate,
      'client-id': ?clientId,
      'copy-from': ?copyFrom,
      'keep-alive': ?keepAlive,
      'name': ?name,
      'parallel-scripts-limit': ?parallelScriptsLimit,
      'password': ?password,
      'port': ?port,
      'ssl': ?ssl,
      'username': ?username,
      'will-message': ?willMessage,
      'will-qos': ?willQos,
      'will-retain': ?willRetain,
      'will-topic': ?willTopic,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/iot/mqtt/brokers/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IP address or hostname of the broker. (string value)
    String? address,

    /// When enabled, after the connection with the MQTT broker goes down/gets interrupted, RouterOS will try to re-establish the connection over and over again.
    /// Allowed: 'no', 'yes'
    String? autoConnect,

    /// The certificate that is going to be used for the SSL connection.
    /// Allowed: 'none'
    String? certificate,

    /// A unique ID used for the connection. The broker uses this ID to identify the client. (string value)
    String? clientId,

    /// A parameter that defines the time (in seconds), after which the client should "ping" the MQTT broker that it is "alive", to ensure the connection stays ongoing. This value should be set according to MQTT broker settings.
    String? keepAlive,

    /// Descriptive name of the broker. (string value)
    String? name,
    String? numbers,

    /// A parameter that defines how many scripts the on-message feature for this broker is allowed to run at the exact same time. Can be useful to reduce CPU, in cases when a large number of messages are constantly published.
    /// Allowed: 'off'
    String? parallelScriptsLimit,

    /// Password for the broker (if required by the broker). (string value)
    String? password,

    /// Network port used by the broker.
    String? port,

    /// Secure Socket Layer configuration.
    /// Allowed: 'no', 'yes'
    String? ssl,

    /// Username for the broker (if required by the broker). (string value)
    String? username,

    /// Configures a Last Will and Testament (LWT) message, which is going to be sent to the broker during the connection. This message will get stored on the broker. The message will not get published (by the broker), unless RouterOS unexpectedly disconnects from the broker (without sending proper "DISCONNECT" packet). (string value)
    String? willMessage,

    /// Configure QoS value for the LWT message.
    String? willQos,

    /// Configure whether to retain LWT message or not to retain it.
    /// Allowed: 'no', 'yes'
    String? willRetain,

    /// Configure an LWT topic, where the will-message should be published. (string value)
    String? willTopic,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/mqtt/brokers', itemId, <String, String>{
      'address': ?address,
      'auto-connect': ?autoConnect,
      'certificate': ?certificate,
      'client-id': ?clientId,
      'keep-alive': ?keepAlive,
      'name': ?name,
      'numbers': ?numbers,
      'parallel-scripts-limit': ?parallelScriptsLimit,
      'password': ?password,
      'port': ?port,
      'ssl': ?ssl,
      'username': ?username,
      'will-message': ?willMessage,
      'will-qos': ?willQos,
      'will-retain': ?willRetain,
      'will-topic': ?willTopic,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/iot/mqtt/brokers`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/mqtt/brokers', itemId);
  }

  /// Calls `POST /iot/mqtt/brokers/edit` — edit.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'auto-connect', 'certificate', 'client-id', 'keep-alive', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/brokers/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/mqtt/brokers/export` — export.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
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
      '/iot/mqtt/brokers/export',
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

  /// Calls `POST /iot/mqtt/brokers/find` — find.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/brokers/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/mqtt/brokers/print` — print.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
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

    /// Allowed: '"Will message enabled"', 'about', 'address', 'auto-connect', 'certificate', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: '"Will message enabled"', 'about', 'address', 'auto-connect', 'certificate', …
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
      '/iot/mqtt/brokers/print',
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

  /// Calls `POST /iot/mqtt/brokers/reset` — reset.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
  Future<RosResponse> reset({
    /// IP address or hostname of the broker. (string value)
    String? address,

    /// When enabled, after the connection with the MQTT broker goes down/gets interrupted, RouterOS will try to re-establish the connection over and over again.
    /// Allowed: 'no', 'yes'
    String? autoConnect,

    /// The certificate that is going to be used for the SSL connection.
    /// Allowed: 'none'
    String? certificate,

    /// A unique ID used for the connection. The broker uses this ID to identify the client. (string value)
    String? clientId,

    /// A parameter that defines the time (in seconds), after which the client should "ping" the MQTT broker that it is "alive", to ensure the connection stays ongoing. This value should be set according to MQTT broker settings.
    String? keepAlive,

    /// Descriptive name of the broker. (string value)
    String? name,
    String? numbers,

    /// A parameter that defines how many scripts the on-message feature for this broker is allowed to run at the exact same time. Can be useful to reduce CPU, in cases when a large number of messages are constantly published.
    /// Allowed: 'off'
    String? parallelScriptsLimit,

    /// Password for the broker (if required by the broker). (string value)
    String? password,

    /// Network port used by the broker.
    String? port,

    /// Secure Socket Layer configuration.
    /// Allowed: 'no', 'yes'
    String? ssl,

    /// Username for the broker (if required by the broker). (string value)
    String? username,

    /// Configures a Last Will and Testament (LWT) message, which is going to be sent to the broker during the connection. This message will get stored on the broker. The message will not get published (by the broker), unless RouterOS unexpectedly disconnects from the broker (without sending proper "DISCONNECT" packet). (string value)
    String? willMessage,

    /// Configure QoS value for the LWT message.
    String? willQos,

    /// Configure whether to retain LWT message or not to retain it.
    /// Allowed: 'no', 'yes'
    String? willRetain,

    /// Configure an LWT topic, where the will-message should be published. (string value)
    String? willTopic,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/brokers/reset',
      params: <String, String>{
        'address': ?address,
        'auto-connect': ?autoConnect,
        'certificate': ?certificate,
        'client-id': ?clientId,
        'keep-alive': ?keepAlive,
        'name': ?name,
        'numbers': ?numbers,
        'parallel-scripts-limit': ?parallelScriptsLimit,
        'password': ?password,
        'port': ?port,
        'ssl': ?ssl,
        'username': ?username,
        'will-message': ?willMessage,
        'will-qos': ?willQos,
        'will-retain': ?willRetain,
        'will-topic': ?willTopic,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/mqtt/publish`.
class IotMqttPublishEndpoint {
  final MikrotikClient _client;
  const IotMqttPublishEndpoint(this._client);
}

/// Typed endpoints for `/iot/mqtt/subscribe`.
class IotMqttSubscribeEndpoint {
  final MikrotikClient _client;
  const IotMqttSubscribeEndpoint(this._client);
}

/// Typed endpoints for `/iot/mqtt/subscriptions`.
///
/// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
class IotMqttSubscriptionsEndpoint {
  final MikrotikClient _client;
  const IotMqttSubscriptionsEndpoint(this._client);

  /// Lists all records from `/iot/mqtt/subscriptions`.
  ///
  /// Equivalent to `GET /iot/mqtt/subscriptions`.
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
      '/iot/mqtt/subscriptions',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/mqtt/subscriptions/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/mqtt/subscriptions', itemId, proplist: proplist);
  }

  /// Creates a new record at `/iot/mqtt/subscriptions`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Select the broker, where to publish the message.
    String? broker,
    String? copyFrom,

    /// Configure a script that will be automatically initiated/run whenever a new message is received in the subscribed topic. (string value)
    String? onMessage,

    /// Quality of service parameter, as defined by the broker.qos=0 → the message will be received at most once (the message gets sent...fire and forget);qos=1 → the message will be received at least once (the message gets sent until the publisher receives a confirmation packet PUBACK from the broker);qos=2 → the message will be received exactly once (the message gets sent and a 4 way packet exchange happens to ensure it is delivered once);
    String? qos,

    /// Topic, as defined by the broker. (string value)
    String? topic,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/iot/mqtt/subscriptions', <String, String>{
      'broker': ?broker,
      'copy-from': ?copyFrom,
      'on-message': ?onMessage,
      'qos': ?qos,
      'topic': ?topic,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/iot/mqtt/subscriptions/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Select the broker, where to publish the message.
    String? broker,
    String? numbers,

    /// Configure a script that will be automatically initiated/run whenever a new message is received in the subscribed topic. (string value)
    String? onMessage,

    /// Quality of service parameter, as defined by the broker.qos=0 → the message will be received at most once (the message gets sent...fire and forget);qos=1 → the message will be received at least once (the message gets sent until the publisher receives a confirmation packet PUBACK from the broker);qos=2 → the message will be received exactly once (the message gets sent and a 4 way packet exchange happens to ensure it is delivered once);
    String? qos,

    /// Topic, as defined by the broker. (string value)
    String? topic,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/mqtt/subscriptions', itemId, <String, String>{
      'broker': ?broker,
      'numbers': ?numbers,
      'on-message': ?onMessage,
      'qos': ?qos,
      'topic': ?topic,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/iot/mqtt/subscriptions`.
  Future<void> remove(String itemId) {
    return _client.remove('/iot/mqtt/subscriptions', itemId);
  }

  /// Calls `POST /iot/mqtt/subscriptions/edit` — edit.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'broker', 'on-message', 'qos', 'topic'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/subscriptions/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/mqtt/subscriptions/export` — export.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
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
      '/iot/mqtt/subscriptions/export',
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

  /// Calls `POST /iot/mqtt/subscriptions/find` — find.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/subscriptions/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/mqtt/subscriptions/print` — print.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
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

    /// Allowed: 'about', 'broker', 'on-message', 'qos', 'topic'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'broker', 'on-message', 'qos', 'topic'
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
      '/iot/mqtt/subscriptions/print',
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

  /// Calls `POST /iot/mqtt/subscriptions/reset` — reset.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
  Future<RosResponse> reset({
    /// Select the broker, where to publish the message.
    String? broker,
    String? numbers,

    /// Configure a script that will be automatically initiated/run whenever a new message is received in the subscribed topic. (string value)
    String? onMessage,

    /// Quality of service parameter, as defined by the broker.qos=0 → the message will be received at most once (the message gets sent...fire and forget);qos=1 → the message will be received at least once (the message gets sent until the publisher receives a confirmation packet PUBACK from the broker);qos=2 → the message will be received exactly once (the message gets sent and a 4 way packet exchange happens to ensure it is delivered once);
    String? qos,

    /// Topic, as defined by the broker. (string value)
    String? topic,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/subscriptions/reset',
      params: <String, String>{
        'broker': ?broker,
        'numbers': ?numbers,
        'on-message': ?onMessage,
        'qos': ?qos,
        'topic': ?topic,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/mqtt/subscriptions/monitor-data`.
class IotMqttSubscriptionsMonitorDataEndpoint {
  final MikrotikClient _client;
  const IotMqttSubscriptionsMonitorDataEndpoint(this._client);
}

/// Typed endpoints for `/iot/mqtt/subscriptions/recv`.
///
/// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
class IotMqttSubscriptionsRecvEndpoint {
  final MikrotikClient _client;
  const IotMqttSubscriptionsRecvEndpoint(this._client);

  /// Lists all records from `/iot/mqtt/subscriptions/recv`.
  ///
  /// Equivalent to `GET /iot/mqtt/subscriptions/recv`.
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
      '/iot/mqtt/subscriptions/recv',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/mqtt/subscriptions/recv/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/mqtt/subscriptions/recv',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /iot/mqtt/subscriptions/recv/find` — find.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/mqtt/subscriptions/recv/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/mqtt/subscriptions/recv/print` — print.
  ///
  /// See: [RouterOS Manual — MQTT](https://help.mikrotik.com/docs/spaces/ROS/pages/46759978/MQTT)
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

    /// Allowed: 'about', 'broker', 'data', 'time', 'topic'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'broker', 'data', 'time', 'topic'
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
      '/iot/mqtt/subscriptions/recv/print',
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

/// Typed endpoints for `/iot/mqtt/subscriptions/recv/clear`.
class IotMqttSubscriptionsRecvClearEndpoint {
  final MikrotikClient _client;
  const IotMqttSubscriptionsRecvClearEndpoint(this._client);
}

/// Typed endpoints for `/iot/mqtt/unsubscribe`.
class IotMqttUnsubscribeEndpoint {
  final MikrotikClient _client;
  const IotMqttUnsubscribeEndpoint(this._client);
}

/// Typed endpoints for `/iot/wiliot`.
///
/// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
class IotWiliotEndpoint {
  final MikrotikClient _client;
  const IotWiliotEndpoint(this._client);

  /// Lists all records from `/iot/wiliot`.
  ///
  /// Equivalent to `GET /iot/wiliot`.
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
    return _client.print('/iot/wiliot', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/wiliot/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/wiliot', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/wiliot/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Select Bluetooth interface which will be used for advertising (relaying commands obtained from the MQTT server).
    /// Allowed: 'none'
    String? advertiser,

    /// Select a role for the device:gateway. In this mode, the device establishes MQTT connection with the server and forward scanner's captured IoT Pixel beacons to it. It also advertises commands to the nearby bridges received from the subscribed topic.bridge. In this mode, the device energizes surrounding IoT Pixel's (powering them up).bridge mode is not implemented yet. (gateway|bridge[,Features*])
    /// Allowed: 'gateway', 'bridge'
    String? features,

    /// Set GPS latitude value to be included during connection with the server when using "spoof-gps".
    String? lat,
    String? long,

    /// Select Bluetooth interface which will be used for scanning (capturing Pixel's payloads).
    /// Allowed: 'none'
    String? scanner,

    /// Set the server for the MQTT connection.
    /// Allowed: 'none', '"Wiliot US East"'
    String? server,

    /// Choose whether to use manual GPS coordinates, which are going to be delivered to the server.
    /// Allowed: 'no', 'yes'
    String? spoofGps,

    /// Allowed: 'ether1', 'lo', 'none'
    String? wiFi,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/wiliot', itemId, <String, String>{
      'advertiser': ?advertiser,
      'features': ?features,
      'lat': ?lat,
      'long': ?long,
      'scanner': ?scanner,
      'server': ?server,
      'spoof-gps': ?spoofGps,
      'wi-fi': ?wiFi,
      ...extra,
    });
  }

  /// Calls `POST /iot/wiliot/disable` — disable.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> disable([Map<String, String> params = const {}]) {
    return _client.command('/iot/wiliot/disable', params: params);
  }

  /// Calls `POST /iot/wiliot/edit` — edit.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> edit({
    /// Allowed: 'advertiser', 'features', 'lat', 'long', 'scanner', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /iot/wiliot/enable` — enable.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> enable([Map<String, String> params = const {}]) {
    return _client.command('/iot/wiliot/enable', params: params);
  }

  /// Calls `POST /iot/wiliot/export` — export.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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
      '/iot/wiliot/export',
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

  /// Calls `POST /iot/wiliot/print` — print.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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
      '/iot/wiliot/print',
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

  /// Calls `POST /iot/wiliot/reset` — reset.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> reset({
    /// Select Bluetooth interface which will be used for advertising (relaying commands obtained from the MQTT server).
    /// Allowed: 'none'
    String? advertiser,

    /// Select a role for the device:gateway. In this mode, the device establishes MQTT connection with the server and forward scanner's captured IoT Pixel beacons to it. It also advertises commands to the nearby bridges received from the subscribed topic.bridge. In this mode, the device energizes surrounding IoT Pixel's (powering them up).bridge mode is not implemented yet. (gateway|bridge[,Features*])
    /// Allowed: 'gateway', 'bridge'
    String? features,

    /// Set GPS latitude value to be included during connection with the server when using "spoof-gps".
    String? lat,
    String? long,

    /// Select Bluetooth interface which will be used for scanning (capturing Pixel's payloads).
    /// Allowed: 'none'
    String? scanner,

    /// Set the server for the MQTT connection.
    /// Allowed: 'none', '"Wiliot US East"'
    String? server,

    /// Choose whether to use manual GPS coordinates, which are going to be delivered to the server.
    /// Allowed: 'no', 'yes'
    String? spoofGps,

    /// Allowed: 'ether1', 'lo', 'none'
    String? wiFi,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/reset',
      params: <String, String>{
        'advertiser': ?advertiser,
        'features': ?features,
        'lat': ?lat,
        'long': ?long,
        'scanner': ?scanner,
        'server': ?server,
        'spoof-gps': ?spoofGps,
        'wi-fi': ?wiFi,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/wiliot/bluetooth-traffic`.
///
/// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
class IotWiliotBluetoothTrafficEndpoint {
  final MikrotikClient _client;
  const IotWiliotBluetoothTrafficEndpoint(this._client);

  /// Lists all records from `/iot/wiliot/bluetooth-traffic`.
  ///
  /// Equivalent to `GET /iot/wiliot/bluetooth-traffic`.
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
      '/iot/wiliot/bluetooth-traffic',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/wiliot/bluetooth-traffic/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/iot/wiliot/bluetooth-traffic',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /iot/wiliot/bluetooth-traffic/find` — find.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/bluetooth-traffic/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/wiliot/bluetooth-traffic/print` — print.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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

    /// Allowed: 'about', 'address', 'payload', 'rssi', 'time'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'payload', 'rssi', 'time'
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
      '/iot/wiliot/bluetooth-traffic/print',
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

/// Typed endpoints for `/iot/wiliot/bluetooth-traffic/clear`.
class IotWiliotBluetoothTrafficClearEndpoint {
  final MikrotikClient _client;
  const IotWiliotBluetoothTrafficClearEndpoint(this._client);
}

/// Typed endpoints for `/iot/wiliot/clear`.
class IotWiliotClearEndpoint {
  final MikrotikClient _client;
  const IotWiliotClearEndpoint(this._client);
}

/// Typed endpoints for `/iot/wiliot/mqtt-traffic`.
///
/// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
class IotWiliotMqttTrafficEndpoint {
  final MikrotikClient _client;
  const IotWiliotMqttTrafficEndpoint(this._client);

  /// Lists all records from `/iot/wiliot/mqtt-traffic`.
  ///
  /// Equivalent to `GET /iot/wiliot/mqtt-traffic`.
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
      '/iot/wiliot/mqtt-traffic',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/iot/wiliot/mqtt-traffic/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/wiliot/mqtt-traffic', itemId, proplist: proplist);
  }

  /// Calls `POST /iot/wiliot/mqtt-traffic/find` — find.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/mqtt-traffic/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/wiliot/mqtt-traffic/print` — print.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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

    /// Allowed: 'about', 'data', 'time', 'topic'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'data', 'time', 'topic'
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
      '/iot/wiliot/mqtt-traffic/print',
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

/// Typed endpoints for `/iot/wiliot/mqtt-traffic/clear`.
class IotWiliotMqttTrafficClearEndpoint {
  final MikrotikClient _client;
  const IotWiliotMqttTrafficClearEndpoint(this._client);
}

/// Typed endpoints for `/iot/wiliot/options`.
///
/// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
class IotWiliotOptionsEndpoint {
  final MikrotikClient _client;
  const IotWiliotOptionsEndpoint(this._client);

  /// Lists all records from `/iot/wiliot/options`.
  ///
  /// Equivalent to `GET /iot/wiliot/options`.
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
    return _client.print('/iot/wiliot/options', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/wiliot/options/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/wiliot/options', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/wiliot/options/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? pcktLimit,
    String? tokenRefreshHandicap,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/wiliot/options', itemId, <String, String>{
      'pckt-limit': ?pcktLimit,
      'token-refresh-handicap': ?tokenRefreshHandicap,
      ...extra,
    });
  }

  /// Calls `POST /iot/wiliot/options/edit` — edit.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> edit({
    /// Allowed: 'pckt-limit', 'token-refresh-handicap'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/options/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /iot/wiliot/options/export` — export.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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
      '/iot/wiliot/options/export',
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

  /// Calls `POST /iot/wiliot/options/print` — print.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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
      '/iot/wiliot/options/print',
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

  /// Calls `POST /iot/wiliot/options/reset` — reset.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> reset({
    String? pcktLimit,
    String? tokenRefreshHandicap,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/options/reset',
      params: <String, String>{
        'pckt-limit': ?pcktLimit,
        'token-refresh-handicap': ?tokenRefreshHandicap,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/wiliot/servers`.
///
/// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
class IotWiliotServersEndpoint {
  final MikrotikClient _client;
  const IotWiliotServersEndpoint(this._client);

  /// Lists all records from `/iot/wiliot/servers`.
  ///
  /// Equivalent to `GET /iot/wiliot/servers`.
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
    return _client.print('/iot/wiliot/servers', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/iot/wiliot/servers/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/iot/wiliot/servers', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/iot/wiliot/servers/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IP/domain name address of the MQTT server. (string value, min length 1)
    String? address,

    /// Specify certificate to be used for the SSL MQTT connection if required by the server.
    /// Allowed: 'none'
    String? certificate,

    /// Server's name. (string value, min length 1)
    String? name,
    String? numbers,

    /// TCP port used by the MQTT server.
    String? port,

    /// To enable SSL communication with the server.
    /// Allowed: 'no', 'yes'
    String? ssl,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/iot/wiliot/servers', itemId, <String, String>{
      'address': ?address,
      'certificate': ?certificate,
      'name': ?name,
      'numbers': ?numbers,
      'port': ?port,
      'ssl': ?ssl,
      ...extra,
    });
  }

  /// Calls `POST /iot/wiliot/servers/edit` — edit.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'certificate', 'name', 'port', 'ssl'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/servers/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /iot/wiliot/servers/export` — export.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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
      '/iot/wiliot/servers/export',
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

  /// Calls `POST /iot/wiliot/servers/find` — find.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/servers/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /iot/wiliot/servers/print` — print.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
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

    /// Allowed: 'about', 'address', 'certificate', 'name', 'port', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'certificate', 'name', 'port', …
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
      '/iot/wiliot/servers/print',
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

  /// Calls `POST /iot/wiliot/servers/reset` — reset.
  ///
  /// See: [RouterOS Manual — Wiliot](https://help.mikrotik.com/docs/spaces/ROS/pages/367919113/Wiliot)
  Future<RosResponse> reset({
    /// IP/domain name address of the MQTT server. (string value, min length 1)
    String? address,

    /// Specify certificate to be used for the SSL MQTT connection if required by the server.
    /// Allowed: 'none'
    String? certificate,

    /// Server's name. (string value, min length 1)
    String? name,
    String? numbers,

    /// TCP port used by the MQTT server.
    String? port,

    /// To enable SSL communication with the server.
    /// Allowed: 'no', 'yes'
    String? ssl,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/iot/wiliot/servers/reset',
      params: <String, String>{
        'address': ?address,
        'certificate': ?certificate,
        'name': ?name,
        'numbers': ?numbers,
        'port': ?port,
        'ssl': ?ssl,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/iot/wiliot/servers/defaults`.
class IotWiliotServersDefaultsEndpoint {
  final MikrotikClient _client;
  const IotWiliotServersDefaultsEndpoint(this._client);
}

/// Typed access to all `/iot/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Iot(client);
/// ros.iot.list();
/// ros.iotBluetooth.list();
/// ```
class Iot {
  final MikrotikClient _client;
  Iot(this._client);

  /// `/iot` menu endpoints.
  late final IotEndpoint iot = IotEndpoint(_client);

  /// `/iot/bluetooth` menu endpoints.
  late final IotBluetoothEndpoint iotBluetooth = IotBluetoothEndpoint(_client);

  /// `/iot/bluetooth/advertisers` menu endpoints.
  late final IotBluetoothAdvertisersEndpoint iotBluetoothAdvertisers =
      IotBluetoothAdvertisersEndpoint(_client);

  /// `/iot/bluetooth/advertisers/ad-structures` menu endpoints.
  late final IotBluetoothAdvertisersAdStructuresEndpoint
  iotBluetoothAdvertisersAdStructures =
      IotBluetoothAdvertisersAdStructuresEndpoint(_client);

  /// `/iot/bluetooth/connections` menu endpoints.
  late final IotBluetoothConnectionsEndpoint iotBluetoothConnections =
      IotBluetoothConnectionsEndpoint(_client);

  /// `/iot/bluetooth/connections/async-data` menu endpoints.
  late final IotBluetoothConnectionsAsyncDataEndpoint
  iotBluetoothConnectionsAsyncData = IotBluetoothConnectionsAsyncDataEndpoint(
    _client,
  );

  /// `/iot/bluetooth/connections/async-data/clear` menu endpoints.
  late final IotBluetoothConnectionsAsyncDataClearEndpoint
  iotBluetoothConnectionsAsyncDataClear =
      IotBluetoothConnectionsAsyncDataClearEndpoint(_client);

  /// `/iot/bluetooth/connections/characteristics` menu endpoints.
  late final IotBluetoothConnectionsCharacteristicsEndpoint
  iotBluetoothConnectionsCharacteristics =
      IotBluetoothConnectionsCharacteristicsEndpoint(_client);

  /// `/iot/bluetooth/connections/read` menu endpoints.
  late final IotBluetoothConnectionsReadEndpoint iotBluetoothConnectionsRead =
      IotBluetoothConnectionsReadEndpoint(_client);

  /// `/iot/bluetooth/connections/subscribe` menu endpoints.
  late final IotBluetoothConnectionsSubscribeEndpoint
  iotBluetoothConnectionsSubscribe = IotBluetoothConnectionsSubscribeEndpoint(
    _client,
  );

  /// `/iot/bluetooth/connections/unsubscribe` menu endpoints.
  late final IotBluetoothConnectionsUnsubscribeEndpoint
  iotBluetoothConnectionsUnsubscribe =
      IotBluetoothConnectionsUnsubscribeEndpoint(_client);

  /// `/iot/bluetooth/connections/write` menu endpoints.
  late final IotBluetoothConnectionsWriteEndpoint iotBluetoothConnectionsWrite =
      IotBluetoothConnectionsWriteEndpoint(_client);

  /// `/iot/bluetooth/connections/write-no-resp` menu endpoints.
  late final IotBluetoothConnectionsWriteNoRespEndpoint
  iotBluetoothConnectionsWriteNoResp =
      IotBluetoothConnectionsWriteNoRespEndpoint(_client);

  /// `/iot/bluetooth/decode-ad` menu endpoints.
  late final IotBluetoothDecodeAdEndpoint iotBluetoothDecodeAd =
      IotBluetoothDecodeAdEndpoint(_client);

  /// `/iot/bluetooth/peripheral-devices` menu endpoints.
  late final IotBluetoothPeripheralDevicesEndpoint
  iotBluetoothPeripheralDevices = IotBluetoothPeripheralDevicesEndpoint(
    _client,
  );

  /// `/iot/bluetooth/reset-counters` menu endpoints.
  late final IotBluetoothResetCountersEndpoint iotBluetoothResetCounters =
      IotBluetoothResetCountersEndpoint(_client);

  /// `/iot/bluetooth/scanners` menu endpoints.
  late final IotBluetoothScannersEndpoint iotBluetoothScanners =
      IotBluetoothScannersEndpoint(_client);

  /// `/iot/bluetooth/scanners/advertisements` menu endpoints.
  late final IotBluetoothScannersAdvertisementsEndpoint
  iotBluetoothScannersAdvertisements =
      IotBluetoothScannersAdvertisementsEndpoint(_client);

  /// `/iot/bluetooth/scanners/advertisements/clear` menu endpoints.
  late final IotBluetoothScannersAdvertisementsClearEndpoint
  iotBluetoothScannersAdvertisementsClear =
      IotBluetoothScannersAdvertisementsClearEndpoint(_client);

  /// `/iot/bluetooth/whitelist` menu endpoints.
  late final IotBluetoothWhitelistEndpoint iotBluetoothWhitelist =
      IotBluetoothWhitelistEndpoint(_client);

  /// `/iot/lora` menu endpoints.
  late final IotLoraEndpoint iotLora = IotLoraEndpoint(_client);

  /// `/iot/lora/channels` menu endpoints.
  late final IotLoraChannelsEndpoint iotLoraChannels = IotLoraChannelsEndpoint(
    _client,
  );

  /// `/iot/lora/joineui` menu endpoints.
  late final IotLoraJoineuiEndpoint iotLoraJoineui = IotLoraJoineuiEndpoint(
    _client,
  );

  /// `/iot/lora/netid` menu endpoints.
  late final IotLoraNetidEndpoint iotLoraNetid = IotLoraNetidEndpoint(_client);

  /// `/iot/lora/radios` menu endpoints.
  late final IotLoraRadiosEndpoint iotLoraRadios = IotLoraRadiosEndpoint(
    _client,
  );

  /// `/iot/lora/reset-devices` menu endpoints.
  late final IotLoraResetDevicesEndpoint iotLoraResetDevices =
      IotLoraResetDevicesEndpoint(_client);

  /// `/iot/lora/send` menu endpoints.
  late final IotLoraSendEndpoint iotLoraSend = IotLoraSendEndpoint(_client);

  /// `/iot/lora/servers` menu endpoints.
  late final IotLoraServersEndpoint iotLoraServers = IotLoraServersEndpoint(
    _client,
  );

  /// `/iot/lora/servers/reset-servers` menu endpoints.
  late final IotLoraServersResetServersEndpoint iotLoraServersResetServers =
      IotLoraServersResetServersEndpoint(_client);

  /// `/iot/lora/traffic` menu endpoints.
  late final IotLoraTrafficEndpoint iotLoraTraffic = IotLoraTrafficEndpoint(
    _client,
  );

  /// `/iot/lora/traffic/clear` menu endpoints.
  late final IotLoraTrafficClearEndpoint iotLoraTrafficClear =
      IotLoraTrafficClearEndpoint(_client);

  /// `/iot/lora/traffic/options` menu endpoints.
  late final IotLoraTrafficOptionsEndpoint iotLoraTrafficOptions =
      IotLoraTrafficOptionsEndpoint(_client);

  /// `/iot/modbus` menu endpoints.
  late final IotModbusEndpoint iotModbus = IotModbusEndpoint(_client);

  /// `/iot/modbus/read-holding-registers` menu endpoints.
  late final IotModbusReadHoldingRegistersEndpoint
  iotModbusReadHoldingRegisters = IotModbusReadHoldingRegistersEndpoint(
    _client,
  );

  /// `/iot/modbus/security-rules` menu endpoints.
  late final IotModbusSecurityRulesEndpoint iotModbusSecurityRules =
      IotModbusSecurityRulesEndpoint(_client);

  /// `/iot/modbus/transceive` menu endpoints.
  late final IotModbusTransceiveEndpoint iotModbusTransceive =
      IotModbusTransceiveEndpoint(_client);

  /// `/iot/mqtt` menu endpoints.
  late final IotMqttEndpoint iotMqtt = IotMqttEndpoint(_client);

  /// `/iot/mqtt/brokers` menu endpoints.
  late final IotMqttBrokersEndpoint iotMqttBrokers = IotMqttBrokersEndpoint(
    _client,
  );

  /// `/iot/mqtt/publish` menu endpoints.
  late final IotMqttPublishEndpoint iotMqttPublish = IotMqttPublishEndpoint(
    _client,
  );

  /// `/iot/mqtt/subscribe` menu endpoints.
  late final IotMqttSubscribeEndpoint iotMqttSubscribe =
      IotMqttSubscribeEndpoint(_client);

  /// `/iot/mqtt/subscriptions` menu endpoints.
  late final IotMqttSubscriptionsEndpoint iotMqttSubscriptions =
      IotMqttSubscriptionsEndpoint(_client);

  /// `/iot/mqtt/subscriptions/monitor-data` menu endpoints.
  late final IotMqttSubscriptionsMonitorDataEndpoint
  iotMqttSubscriptionsMonitorData = IotMqttSubscriptionsMonitorDataEndpoint(
    _client,
  );

  /// `/iot/mqtt/subscriptions/recv` menu endpoints.
  late final IotMqttSubscriptionsRecvEndpoint iotMqttSubscriptionsRecv =
      IotMqttSubscriptionsRecvEndpoint(_client);

  /// `/iot/mqtt/subscriptions/recv/clear` menu endpoints.
  late final IotMqttSubscriptionsRecvClearEndpoint
  iotMqttSubscriptionsRecvClear = IotMqttSubscriptionsRecvClearEndpoint(
    _client,
  );

  /// `/iot/mqtt/unsubscribe` menu endpoints.
  late final IotMqttUnsubscribeEndpoint iotMqttUnsubscribe =
      IotMqttUnsubscribeEndpoint(_client);

  /// `/iot/wiliot` menu endpoints.
  late final IotWiliotEndpoint iotWiliot = IotWiliotEndpoint(_client);

  /// `/iot/wiliot/bluetooth-traffic` menu endpoints.
  late final IotWiliotBluetoothTrafficEndpoint iotWiliotBluetoothTraffic =
      IotWiliotBluetoothTrafficEndpoint(_client);

  /// `/iot/wiliot/bluetooth-traffic/clear` menu endpoints.
  late final IotWiliotBluetoothTrafficClearEndpoint
  iotWiliotBluetoothTrafficClear = IotWiliotBluetoothTrafficClearEndpoint(
    _client,
  );

  /// `/iot/wiliot/clear` menu endpoints.
  late final IotWiliotClearEndpoint iotWiliotClear = IotWiliotClearEndpoint(
    _client,
  );

  /// `/iot/wiliot/mqtt-traffic` menu endpoints.
  late final IotWiliotMqttTrafficEndpoint iotWiliotMqttTraffic =
      IotWiliotMqttTrafficEndpoint(_client);

  /// `/iot/wiliot/mqtt-traffic/clear` menu endpoints.
  late final IotWiliotMqttTrafficClearEndpoint iotWiliotMqttTrafficClear =
      IotWiliotMqttTrafficClearEndpoint(_client);

  /// `/iot/wiliot/options` menu endpoints.
  late final IotWiliotOptionsEndpoint iotWiliotOptions =
      IotWiliotOptionsEndpoint(_client);

  /// `/iot/wiliot/servers` menu endpoints.
  late final IotWiliotServersEndpoint iotWiliotServers =
      IotWiliotServersEndpoint(_client);

  /// `/iot/wiliot/servers/defaults` menu endpoints.
  late final IotWiliotServersDefaultsEndpoint iotWiliotServersDefaults =
      IotWiliotServersDefaultsEndpoint(_client);
}
