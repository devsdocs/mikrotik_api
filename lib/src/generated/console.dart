/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : console
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/console`.
///
/// See: [RouterOS Manual — Console](https://help.mikrotik.com/docs/spaces/ROS/pages/8978498/Console)
class ConsoleEndpoint {
  final MikrotikClient _client;
  const ConsoleEndpoint(this._client);

  /// Calls `POST /console/export` — export.
  ///
  /// See: [RouterOS Manual — Console](https://help.mikrotik.com/docs/spaces/ROS/pages/8978498/Console)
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
      '/console/export',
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

/// Typed endpoints for `/console/clear-history`.
class ConsoleClearHistoryEndpoint {
  final MikrotikClient _client;
  const ConsoleClearHistoryEndpoint(this._client);
}

/// Typed endpoints for `/console/inspect`.
class ConsoleInspectEndpoint {
  final MikrotikClient _client;
  const ConsoleInspectEndpoint(this._client);
}

/// Typed endpoints for `/console/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class ConsoleSettingsEndpoint {
  final MikrotikClient _client;
  const ConsoleSettingsEndpoint(this._client);

  /// Lists all records from `/console/settings`.
  ///
  /// Equivalent to `GET /console/settings`.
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
    return _client.print('/console/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/console/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/console/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/console/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? logScriptErrors,

    /// Allowed: 'no', 'yes'
    String? sanitizeNames,
    String? tabWidth,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/console/settings', itemId, <String, String>{
      'log-script-errors': ?logScriptErrors,
      'sanitize-names': ?sanitizeNames,
      'tab-width': ?tabWidth,
      ...extra,
    });
  }

  /// Calls `POST /console/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> edit({
    /// Allowed: 'log-script-errors', 'sanitize-names', 'tab-width'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/console/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /console/settings/export` — export.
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
      '/console/settings/export',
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

  /// Calls `POST /console/settings/print` — print.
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
      '/console/settings/print',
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

  /// Calls `POST /console/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? logScriptErrors,

    /// Allowed: 'no', 'yes'
    String? sanitizeNames,
    String? tabWidth,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/console/settings/reset',
      params: <String, String>{
        'log-script-errors': ?logScriptErrors,
        'sanitize-names': ?sanitizeNames,
        'tab-width': ?tabWidth,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/console/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Console(client);
/// ros.console.list();
/// ros.consoleClearHistory.list();
/// ```
class Console {
  final MikrotikClient _client;
  Console(this._client);

  /// `/console` menu endpoints.
  late final ConsoleEndpoint console = ConsoleEndpoint(_client);

  /// `/console/clear-history` menu endpoints.
  late final ConsoleClearHistoryEndpoint consoleClearHistory =
      ConsoleClearHistoryEndpoint(_client);

  /// `/console/inspect` menu endpoints.
  late final ConsoleInspectEndpoint consoleInspect = ConsoleInspectEndpoint(
    _client,
  );

  /// `/console/settings` menu endpoints.
  late final ConsoleSettingsEndpoint consoleSettings = ConsoleSettingsEndpoint(
    _client,
  );
}
