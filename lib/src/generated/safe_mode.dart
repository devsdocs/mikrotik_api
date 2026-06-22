/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : safe-mode
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/safe-mode`.
class SafeModeEndpoint {
  final MikrotikClient _client;
  const SafeModeEndpoint(this._client);

  /// Lists all records from `/safe-mode`.
  ///
  /// Equivalent to `GET /safe-mode`.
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
    return _client.print('/safe-mode', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/safe-mode/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/safe-mode', itemId, proplist: proplist);
  }

  /// Calls `POST /safe-mode/export` — export.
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
      '/safe-mode/export',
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

  /// Calls `POST /safe-mode/print` — print.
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
      '/safe-mode/print',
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

  /// Calls `POST /safe-mode/release` — release.
  Future<RosResponse> release([Map<String, String> params = const {}]) {
    return _client.command('/safe-mode/release', params: params);
  }
}

/// Typed endpoints for `/safe-mode/take`.
class SafeModeTakeEndpoint {
  final MikrotikClient _client;
  const SafeModeTakeEndpoint(this._client);
}

/// Typed endpoints for `/safe-mode/toggle`.
class SafeModeToggleEndpoint {
  final MikrotikClient _client;
  const SafeModeToggleEndpoint(this._client);
}

/// Typed endpoints for `/safe-mode/unroll`.
class SafeModeUnrollEndpoint {
  final MikrotikClient _client;
  const SafeModeUnrollEndpoint(this._client);
}

/// Typed access to all `/safe-mode/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = SafeMode(client);
/// ros.safeMode.list();
/// ros.safeModeTake.list();
/// ```
class SafeMode {
  final MikrotikClient _client;
  SafeMode(this._client);

  /// `/safe-mode` menu endpoints.
  late final SafeModeEndpoint safeMode = SafeModeEndpoint(_client);

  /// `/safe-mode/take` menu endpoints.
  late final SafeModeTakeEndpoint safeModeTake = SafeModeTakeEndpoint(_client);

  /// `/safe-mode/toggle` menu endpoints.
  late final SafeModeToggleEndpoint safeModeToggle = SafeModeToggleEndpoint(
    _client,
  );

  /// `/safe-mode/unroll` menu endpoints.
  late final SafeModeUnrollEndpoint safeModeUnroll = SafeModeUnrollEndpoint(
    _client,
  );
}
