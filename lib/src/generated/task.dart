/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : task
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/task`.
class TaskEndpoint {
  final MikrotikClient _client;
  const TaskEndpoint(this._client);

  /// Lists all records from `/task`.
  ///
  /// Equivalent to `GET /task`.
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
    return _client.print('/task', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/task/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/task', itemId, proplist: proplist);
  }

  /// Creates a new record at `/task`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? append,
    String? copyFrom,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? fileName,
    String? maxLines,
    String? maxSize,
    String? noHeaderPaging,

    /// 10s..1h    (time interval)
    String? saveInterval,
    String? saveTimestamp,

    /// string value
    String? source,
    String? switchTo,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/task', <String, String>{
      'append': ?append,
      'copy-from': ?copyFrom,
      'file-name': ?fileName,
      'max-lines': ?maxLines,
      'max-size': ?maxSize,
      'no-header-paging': ?noHeaderPaging,
      'save-interval': ?saveInterval,
      'save-timestamp': ?saveTimestamp,
      'source': ?source,
      'switch-to': ?switchTo,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/task`.
  Future<void> remove(String itemId) {
    return _client.remove('/task', itemId);
  }

  /// Calls `POST /task/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/task/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /task/print` — print.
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

    /// Allowed: 'about', 'append', 'autosave', 'current', 'file-name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'append', 'autosave', 'current', 'file-name', …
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
      '/task/print',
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

  /// Calls `POST /task/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'append'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/task/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/task/next`.
class TaskNextEndpoint {
  final MikrotikClient _client;
  const TaskNextEndpoint(this._client);
}

/// Typed endpoints for `/task/terminate`.
class TaskTerminateEndpoint {
  final MikrotikClient _client;
  const TaskTerminateEndpoint(this._client);
}

/// Typed access to all `/task/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Task(client);
/// ros.task.list();
/// ros.taskNext.list();
/// ```
class Task {
  final MikrotikClient _client;
  Task(this._client);

  /// `/task` menu endpoints.
  late final TaskEndpoint task = TaskEndpoint(_client);

  /// `/task/next` menu endpoints.
  late final TaskNextEndpoint taskNext = TaskNextEndpoint(_client);

  /// `/task/terminate` menu endpoints.
  late final TaskTerminateEndpoint taskTerminate = TaskTerminateEndpoint(
    _client,
  );
}
