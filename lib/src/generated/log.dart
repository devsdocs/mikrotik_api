/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : log
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/log`.
///
/// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
class LogEndpoint {
  final MikrotikClient _client;
  const LogEndpoint(this._client);

  /// Lists all records from `/log`.
  ///
  /// Equivalent to `GET /log`.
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
    return _client.print('/log', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/log/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/log', itemId, proplist: proplist);
  }

  /// Calls `POST /log/find` — find.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/log/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /log/print` — print.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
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

    /// Allowed: 'about', 'buffer', 'extra-info', 'message', 'time', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'buffer', 'extra-info', 'message', 'time', …
    String? proplist,
    String? showIds,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withExtraInfo,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/log/print',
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
        'with-extra-info': ?withExtraInfo,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/log/debug`.
class LogDebugEndpoint {
  final MikrotikClient _client;
  const LogDebugEndpoint(this._client);
}

/// Typed endpoints for `/log/error`.
class LogErrorEndpoint {
  final MikrotikClient _client;
  const LogErrorEndpoint(this._client);
}

/// Typed endpoints for `/log/info`.
class LogInfoEndpoint {
  final MikrotikClient _client;
  const LogInfoEndpoint(this._client);
}

/// Typed endpoints for `/log/warning`.
class LogWarningEndpoint {
  final MikrotikClient _client;
  const LogWarningEndpoint(this._client);
}

/// Typed access to all `/log/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Log(client);
/// ros.log.list();
/// ros.logDebug.list();
/// ```
class Log {
  final MikrotikClient _client;
  Log(this._client);

  /// `/log` menu endpoints.
  late final LogEndpoint log = LogEndpoint(_client);

  /// `/log/debug` menu endpoints.
  late final LogDebugEndpoint logDebug = LogDebugEndpoint(_client);

  /// `/log/error` menu endpoints.
  late final LogErrorEndpoint logError = LogErrorEndpoint(_client);

  /// `/log/info` menu endpoints.
  late final LogInfoEndpoint logInfo = LogInfoEndpoint(_client);

  /// `/log/warning` menu endpoints.
  late final LogWarningEndpoint logWarning = LogWarningEndpoint(_client);
}
