/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : app
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/app`.
///
/// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
class AppEndpoint {
  final MikrotikClient _client;
  const AppEndpoint(this._client);

  /// Lists all records from `/app`.
  ///
  /// Equivalent to `GET /app`.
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
    return _client.print('/app', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/app/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/app', itemId, proplist: proplist);
  }

  /// Creates a new record at `/app`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'yes'
    String? autoUpdate,

    /// string value
    String? containerCommandLines,

    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? copyFrom,

    /// Allowed: '"0000:00:00.0"', '"0000:00:01.0"', '"0000:00:01.1"', '"0000:00:01.3"', '"0000:00:02.0"', …
    String? devices,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? environment,

    /// string value
    String? extraMounts,
    String? firewallRedirects,

    /// Allowed: 'internal', 'lan', 'default'
    String? network,

    /// Allowed: 'no', 'yes'
    String? networkOutgoingAccess,
    String? networkPvid,

    /// string value
    String? requiredHwDevices,

    /// string value
    String? requiredMounts,

    /// string value
    String? secrets,

    /// Allowed: 'no', 'yes'
    String? useHttps,

    /// string value, min length 1
    String? yaml,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/app', <String, String>{
      'auto-update': ?autoUpdate,
      'container-command-lines': ?containerCommandLines,
      'copy-from': ?copyFrom,
      'devices': ?devices,
      'disabled': ?disabled,
      'environment': ?environment,
      'extra-mounts': ?extraMounts,
      'firewall-redirects': ?firewallRedirects,
      'network': ?network,
      'network-outgoing-access': ?networkOutgoingAccess,
      'network-pvid': ?networkPvid,
      'required-hw-devices': ?requiredHwDevices,
      'required-mounts': ?requiredMounts,
      'secrets': ?secrets,
      'use-https': ?useHttps,
      'yaml': ?yaml,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/app/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? autoUpdate,

    /// string value
    String? containerCommandLines,

    /// Allowed: '"0000:00:00.0"', '"0000:00:01.0"', '"0000:00:01.1"', '"0000:00:01.3"', '"0000:00:02.0"', …
    String? devices,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? environment,

    /// string value
    String? extraMounts,
    String? firewallRedirects,

    /// Allowed: 'internal', 'lan', 'default'
    String? network,

    /// Allowed: 'no', 'yes'
    String? networkOutgoingAccess,
    String? networkPvid,

    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,

    /// string value
    String? requiredHwDevices,

    /// string value
    String? requiredMounts,

    /// string value
    String? secrets,

    /// Allowed: 'no', 'yes'
    String? useHttps,

    /// string value, min length 1
    String? yaml,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/app', itemId, <String, String>{
      'auto-update': ?autoUpdate,
      'container-command-lines': ?containerCommandLines,
      'devices': ?devices,
      'disabled': ?disabled,
      'environment': ?environment,
      'extra-mounts': ?extraMounts,
      'firewall-redirects': ?firewallRedirects,
      'network': ?network,
      'network-outgoing-access': ?networkOutgoingAccess,
      'network-pvid': ?networkPvid,
      'numbers': ?numbers,
      'required-hw-devices': ?requiredHwDevices,
      'required-mounts': ?requiredMounts,
      'secrets': ?secrets,
      'use-https': ?useHttps,
      'yaml': ?yaml,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/app`.
  Future<void> remove(String itemId) {
    return _client.remove('/app', itemId);
  }

  /// Calls `POST /app/cleanup` — cleanup.
  Future<RosResponse> cleanup({
    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/cleanup',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /app/disable` — disable.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> disable({
    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /app/edit` — edit.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> edit({
    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? number,

    /// Allowed: 'auto-update', 'container-command-lines', 'devices', 'environment', 'extra-mounts', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /app/enable` — enable.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> enable({
    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /app/export` — export.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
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
      '/app/export',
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

  /// Calls `POST /app/find` — find.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /app/print` — print.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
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

    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? from,

    /// Allowed: 'about', 'app-size', 'app-store-url', 'auto-update', 'category', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'app-size', 'app-store-url', 'auto-update', 'category', …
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
      '/app/print',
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

  /// Calls `POST /app/reset` — reset.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? autoUpdate,

    /// string value
    String? containerCommandLines,

    /// Allowed: '"0000:00:00.0"', '"0000:00:01.0"', '"0000:00:01.1"', '"0000:00:01.3"', '"0000:00:02.0"', …
    String? devices,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? environment,

    /// string value
    String? extraMounts,
    String? firewallRedirects,

    /// Allowed: 'internal', 'lan', 'default'
    String? network,

    /// Allowed: 'no', 'yes'
    String? networkOutgoingAccess,
    String? networkPvid,

    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,

    /// string value
    String? requiredHwDevices,

    /// string value
    String? requiredMounts,

    /// string value
    String? secrets,

    /// Allowed: 'no', 'yes'
    String? useHttps,

    /// string value, min length 1
    String? yaml,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/reset',
      params: <String, String>{
        'auto-update': ?autoUpdate,
        'container-command-lines': ?containerCommandLines,
        'devices': ?devices,
        'disabled': ?disabled,
        'environment': ?environment,
        'extra-mounts': ?extraMounts,
        'firewall-redirects': ?firewallRedirects,
        'network': ?network,
        'network-outgoing-access': ?networkOutgoingAccess,
        'network-pvid': ?networkPvid,
        'numbers': ?numbers,
        'required-hw-devices': ?requiredHwDevices,
        'required-mounts': ?requiredMounts,
        'secrets': ?secrets,
        'use-https': ?useHttps,
        'yaml': ?yaml,
        ...extra,
      },
    );
  }

  /// Calls `POST /app/restart` — restart.
  Future<RosResponse> restart({
    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/restart',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /app/setup` — setup.
  ///
  /// See: [RouterOS Manual — Setup](https://help.mikrotik.com/docs/spaces/ROS/pages/16351624/Setup)
  Future<RosResponse> setup([Map<String, String> params = const {}]) {
    return _client.command('/app/setup', params: params);
  }

  /// Calls `POST /app/unset` — unset.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> unset({
    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,

    /// Allowed: 'auto-update'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /app/update` — update.
  Future<RosResponse> update({
    /// Allowed: 'HA-otbr-matter', 'adventurelog', 'babybuddy', 'backrest', 'birdnet-go', …
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/update',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }
}

/// Typed endpoints for `/app/network`.
///
/// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
class AppNetworkEndpoint {
  final MikrotikClient _client;
  const AppNetworkEndpoint(this._client);

  /// Lists all records from `/app/network`.
  ///
  /// Equivalent to `GET /app/network`.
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
    return _client.print('/app/network', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/app/network/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/app/network', itemId, proplist: proplist);
  }

  /// Calls `POST /app/network/find` — find.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/network/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /app/network/print` — print.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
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

    /// Allowed: 'internal', 'lan'
    String? from,

    /// Allowed: 'about', 'allow-outgoing-access', 'bridge-interface', 'cmds', 'external', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'allow-outgoing-access', 'bridge-interface', 'cmds', 'external', …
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
      '/app/network/print',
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

  /// Calls `POST /app/network/reset` — reset.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? allowOutgoingAccess,

    /// string value
    String? name,

    /// Allowed: 'internal', 'lan'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/network/reset',
      params: <String, String>{
        'allow-outgoing-access': ?allowOutgoingAccess,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/app/settings`.
///
/// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
class AppSettingsEndpoint {
  final MikrotikClient _client;
  const AppSettingsEndpoint(this._client);

  /// Lists all records from `/app/settings`.
  ///
  /// Equivalent to `GET /app/settings`.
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
    return _client.print('/app/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/app/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/app/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/app/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value, min length 1
    String? appStoreUrls,

    /// Allowed: 'no', 'yes'
    String? autoUpdate,

    /// Allowed: 'none'
    String? disk,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? downloadPath,

    /// Allowed: 'none'
    String? lanBridge,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? mediaPath,

    /// string value, min length 1
    String? registryMirrors,

    /// A.B.C.D    (IP address)
    String? routerIp,

    /// Allowed: 'no', 'yes'
    String? showInWebfig,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/app/settings', itemId, <String, String>{
      'app-store-urls': ?appStoreUrls,
      'auto-update': ?autoUpdate,
      'disk': ?disk,
      'download-path': ?downloadPath,
      'lan-bridge': ?lanBridge,
      'media-path': ?mediaPath,
      'registry-mirrors': ?registryMirrors,
      'router-ip': ?routerIp,
      'show-in-webfig': ?showInWebfig,
      ...extra,
    });
  }

  /// Calls `POST /app/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> edit({
    /// Allowed: 'app-store-urls', 'auto-update', 'disk', 'download-path', 'lan-bridge', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /app/settings/export` — export.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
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
      '/app/settings/export',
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

  /// Calls `POST /app/settings/print` — print.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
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
      '/app/settings/print',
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

  /// Calls `POST /app/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — Apps](https://help.mikrotik.com/docs/spaces/ROS/pages/343244823/Apps)
  Future<RosResponse> reset({
    /// string value, min length 1
    String? appStoreUrls,

    /// Allowed: 'no', 'yes'
    String? autoUpdate,

    /// Allowed: 'none'
    String? disk,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? downloadPath,

    /// Allowed: 'none'
    String? lanBridge,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? mediaPath,

    /// string value, min length 1
    String? registryMirrors,

    /// A.B.C.D    (IP address)
    String? routerIp,

    /// Allowed: 'no', 'yes'
    String? showInWebfig,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/app/settings/reset',
      params: <String, String>{
        'app-store-urls': ?appStoreUrls,
        'auto-update': ?autoUpdate,
        'disk': ?disk,
        'download-path': ?downloadPath,
        'lan-bridge': ?lanBridge,
        'media-path': ?mediaPath,
        'registry-mirrors': ?registryMirrors,
        'router-ip': ?routerIp,
        'show-in-webfig': ?showInWebfig,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/app/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = App(client);
/// ros.app.list();
/// ros.appNetwork.list();
/// ```
class App {
  final MikrotikClient _client;
  App(this._client);

  /// `/app` menu endpoints.
  late final AppEndpoint app = AppEndpoint(_client);

  /// `/app/network` menu endpoints.
  late final AppNetworkEndpoint appNetwork = AppNetworkEndpoint(_client);

  /// `/app/settings` menu endpoints.
  late final AppSettingsEndpoint appSettings = AppSettingsEndpoint(_client);
}
