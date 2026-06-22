/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : dude
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/dude`.
///
/// See: [RouterOS Manual — Dude](https://help.mikrotik.com/docs/spaces/ROS/pages/377225250/Dude)
class DudeEndpoint {
  final MikrotikClient _client;
  const DudeEndpoint(this._client);

  /// Lists all records from `/dude`.
  ///
  /// Equivalent to `GET /dude`.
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
    return _client.print('/dude', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/dude/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? dataDirectory,

    /// Allowed: 'no', 'yes'
    String? enabled,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude', itemId, <String, String>{
      'data-directory': ?dataDirectory,
      'enabled': ?enabled,
      ...extra,
    });
  }

  /// Calls `POST /dude/edit` — edit.
  ///
  /// See: [RouterOS Manual — Dude](https://help.mikrotik.com/docs/spaces/ROS/pages/377225250/Dude)
  Future<RosResponse> edit({
    /// Allowed: 'data-directory', 'enabled'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /dude/export` — export.
  ///
  /// See: [RouterOS Manual — Dude](https://help.mikrotik.com/docs/spaces/ROS/pages/377225250/Dude)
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
      '/dude/export',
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

  /// Calls `POST /dude/print` — print.
  ///
  /// See: [RouterOS Manual — Dude](https://help.mikrotik.com/docs/spaces/ROS/pages/377225250/Dude)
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
      '/dude/print',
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

  /// Calls `POST /dude/reset` — reset.
  ///
  /// See: [RouterOS Manual — Dude](https://help.mikrotik.com/docs/spaces/ROS/pages/377225250/Dude)
  Future<RosResponse> reset({
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? dataDirectory,

    /// Allowed: 'no', 'yes'
    String? enabled,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/reset',
      params: <String, String>{
        'data-directory': ?dataDirectory,
        'enabled': ?enabled,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/agent`.
class DudeAgentEndpoint {
  final MikrotikClient _client;
  const DudeAgentEndpoint(this._client);

  /// Lists all records from `/dude/agent`.
  ///
  /// Equivalent to `GET /dude/agent`.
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
    return _client.print('/dude/agent', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/agent/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/agent', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/agent`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/agent', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/agent/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/agent', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/agent`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/agent', itemId);
  }

  /// Calls `POST /dude/agent/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/agent/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/agent/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/agent/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/agent/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/agent/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/agent/print` — print.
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

    /// Allowed: 'about', 'comment', 'name'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name'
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
      '/dude/agent/print',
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

  /// Calls `POST /dude/agent/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/agent/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/device`.
class DudeDeviceEndpoint {
  final MikrotikClient _client;
  const DudeDeviceEndpoint(this._client);

  /// Lists all records from `/dude/device`.
  ///
  /// Equivalent to `GET /dude/device`.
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
    return _client.print('/dude/device', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/device/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/device', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/device`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/device', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/device/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/device', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/device`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/device', itemId);
  }

  /// Calls `POST /dude/device/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/device/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/device/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/device/print` — print.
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

    /// Allowed: 'about', 'comment', 'name'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name'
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
      '/dude/device/print',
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

  /// Calls `POST /dude/device/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/device-type`.
class DudeDeviceTypeEndpoint {
  final MikrotikClient _client;
  const DudeDeviceTypeEndpoint(this._client);

  /// Lists all records from `/dude/device-type`.
  ///
  /// Equivalent to `GET /dude/device-type`.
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
    return _client.print('/dude/device-type', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/device-type/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/device-type', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/device-type`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/device-type', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/device-type/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/device-type', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/device-type`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/device-type', itemId);
  }

  /// Calls `POST /dude/device-type/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device-type/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/device-type/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device-type/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/device-type/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device-type/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/device-type/print` — print.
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

    /// Allowed: 'about', 'comment', 'name'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name'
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
      '/dude/device-type/print',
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

  /// Calls `POST /dude/device-type/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/device-type/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/export-db`.
class DudeExportDbEndpoint {
  final MikrotikClient _client;
  const DudeExportDbEndpoint(this._client);
}

/// Typed endpoints for `/dude/import-db`.
class DudeImportDbEndpoint {
  final MikrotikClient _client;
  const DudeImportDbEndpoint(this._client);
}

/// Typed endpoints for `/dude/notification`.
class DudeNotificationEndpoint {
  final MikrotikClient _client;
  const DudeNotificationEndpoint(this._client);

  /// Lists all records from `/dude/notification`.
  ///
  /// Equivalent to `GET /dude/notification`.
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
    return _client.print('/dude/notification', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/notification/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/notification', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/notification`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/notification', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/notification/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/notification', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/notification`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/notification', itemId);
  }

  /// Calls `POST /dude/notification/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/notification/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/notification/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/notification/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/notification/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/notification/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/notification/print` — print.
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

    /// Allowed: 'about', 'comment', 'name'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name'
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
      '/dude/notification/print',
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

  /// Calls `POST /dude/notification/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/notification/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/probe`.
class DudeProbeEndpoint {
  final MikrotikClient _client;
  const DudeProbeEndpoint(this._client);

  /// Lists all records from `/dude/probe`.
  ///
  /// Equivalent to `GET /dude/probe`.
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
    return _client.print('/dude/probe', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/probe/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/probe', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/probe`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/probe', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/probe/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/probe', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/probe`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/probe', itemId);
  }

  /// Calls `POST /dude/probe/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/probe/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/probe/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/probe/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/probe/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/probe/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/probe/print` — print.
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

    /// Allowed: 'about', 'comment', 'name'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name'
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
      '/dude/probe/print',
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

  /// Calls `POST /dude/probe/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/probe/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/address`.
///
/// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
class DudeRosAddressEndpoint {
  final MikrotikClient _client;
  const DudeRosAddressEndpoint(this._client);

  /// Lists all records from `/dude/ros/address`.
  ///
  /// Equivalent to `GET /dude/ros/address`.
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
    return _client.print('/dude/ros/address', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/address/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/address', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/ros/address`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// IPv4 address with a netmask. (A.B.C.D    (IP address))
    String? address,

    /// A.B.C.D    (IP address)
    String? broadcast,

    /// Descriptive name of an item. (string value)
    String? comment,
    String? copyFrom,
    String? device,

    /// Whether address is disabled or not. By default it is not disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Specifies the interface on which the IPv4 address is configured. You can select it from the pool of interfaces available on the router.
    String? interface$,

    /// A.B.C.D    (IP address)
    String? netmask,

    /// Network address, that is calculated from address parameter using address itself and the netmask. (A.B.C.D    (IP address))
    String? network,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/ros/address', <String, String>{
      'address': ?address,
      'broadcast': ?broadcast,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'device': ?device,
      'disabled': ?disabled,
      'interface': ?interface$,
      'netmask': ?netmask,
      'network': ?network,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/ros/address/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IPv4 address with a netmask. (A.B.C.D    (IP address))
    String? address,

    /// A.B.C.D    (IP address)
    String? broadcast,

    /// Descriptive name of an item. (string value)
    String? comment,
    String? device,

    /// Whether address is disabled or not. By default it is not disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Specifies the interface on which the IPv4 address is configured. You can select it from the pool of interfaces available on the router.
    String? interface$,

    /// A.B.C.D    (IP address)
    String? netmask,

    /// Network address, that is calculated from address parameter using address itself and the netmask. (A.B.C.D    (IP address))
    String? network,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/address', itemId, <String, String>{
      'address': ?address,
      'broadcast': ?broadcast,
      'comment': ?comment,
      'device': ?device,
      'disabled': ?disabled,
      'interface': ?interface$,
      'netmask': ?netmask,
      'network': ?network,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/ros/address`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/ros/address', itemId);
  }

  /// Calls `POST /dude/ros/address/comment` — comment.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> comment({
    /// Descriptive name of an item. (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/address/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/address/disable` — disable.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/address/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/address/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'broadcast', 'comment', 'device', 'interface', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/address/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/address/enable` — enable.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/address/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/address/find` — find.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/address/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/address/print` — print.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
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

    /// Allowed: 'about', 'actual-interface', 'address', 'broadcast', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'actual-interface', 'address', 'broadcast', 'comment', …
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
      '/dude/ros/address/print',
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

  /// Calls `POST /dude/ros/address/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> reset({
    /// IPv4 address with a netmask. (A.B.C.D    (IP address))
    String? address,

    /// A.B.C.D    (IP address)
    String? broadcast,

    /// Descriptive name of an item. (string value)
    String? comment,
    String? device,

    /// Whether address is disabled or not. By default it is not disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Specifies the interface on which the IPv4 address is configured. You can select it from the pool of interfaces available on the router.
    String? interface$,

    /// A.B.C.D    (IP address)
    String? netmask,

    /// Network address, that is calculated from address parameter using address itself and the netmask. (A.B.C.D    (IP address))
    String? network,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/address/reset',
      params: <String, String>{
        'address': ?address,
        'broadcast': ?broadcast,
        'comment': ?comment,
        'device': ?device,
        'disabled': ?disabled,
        'interface': ?interface$,
        'netmask': ?netmask,
        'network': ?network,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/arp`.
///
/// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
class DudeRosArpEndpoint {
  final MikrotikClient _client;
  const DudeRosArpEndpoint(this._client);

  /// Lists all records from `/dude/ros/arp`.
  ///
  /// Equivalent to `GET /dude/ros/arp`.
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
    return _client.print('/dude/ros/arp', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/arp/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/arp', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/ros/arp`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// IP address to be mapped (A.B.C.D    (IP address))
    String? address,

    /// string value
    String? comment,
    String? copyFrom,
    String? device,

    /// Whether the ARP entry is disabled
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Interface name the IP address is assigned to
    String? interface$,

    /// MAC address to be mapped to (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? macAddress,

    /// Static proxy-arp entry for individual IP addresses. When an ARP query is received for the specific IP address, the device will respond with its own MAC address. No need to set proxy-arp on the interface itself for all the MAC addresses to be proxied. The interface will respond to an ARP request only when the device has an active route towards the destination
    /// Allowed: 'no', 'yes'
    String? published,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/ros/arp', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'device': ?device,
      'disabled': ?disabled,
      'interface': ?interface$,
      'mac-address': ?macAddress,
      'published': ?published,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/ros/arp/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IP address to be mapped (A.B.C.D    (IP address))
    String? address,

    /// string value
    String? comment,
    String? device,

    /// Whether the ARP entry is disabled
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Interface name the IP address is assigned to
    String? interface$,

    /// MAC address to be mapped to (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? macAddress,
    String? numbers,

    /// Static proxy-arp entry for individual IP addresses. When an ARP query is received for the specific IP address, the device will respond with its own MAC address. No need to set proxy-arp on the interface itself for all the MAC addresses to be proxied. The interface will respond to an ARP request only when the device has an active route towards the destination
    /// Allowed: 'no', 'yes'
    String? published,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/arp', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'device': ?device,
      'disabled': ?disabled,
      'interface': ?interface$,
      'mac-address': ?macAddress,
      'numbers': ?numbers,
      'published': ?published,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/ros/arp`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/ros/arp', itemId);
  }

  /// Calls `POST /dude/ros/arp/comment` — comment.
  ///
  /// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/arp/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/arp/disable` — disable.
  ///
  /// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/arp/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/arp/edit` — edit.
  ///
  /// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'comment', 'device', 'interface', 'mac-address', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/arp/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/arp/enable` — enable.
  ///
  /// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/arp/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/arp/find` — find.
  ///
  /// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/arp/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/arp/print` — print.
  ///
  /// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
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

    /// Allowed: 'DHCP', 'about', 'address', 'comment', 'complete', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'DHCP', 'about', 'address', 'comment', 'complete', …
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
      '/dude/ros/arp/print',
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

  /// Calls `POST /dude/ros/arp/reset` — reset.
  ///
  /// See: [RouterOS Manual — ARP](https://help.mikrotik.com/docs/spaces/ROS/pages/100892687/ARP)
  Future<RosResponse> reset({
    /// IP address to be mapped (A.B.C.D    (IP address))
    String? address,

    /// string value
    String? comment,
    String? device,

    /// Whether the ARP entry is disabled
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Interface name the IP address is assigned to
    String? interface$,

    /// MAC address to be mapped to (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? macAddress,
    String? numbers,

    /// Static proxy-arp entry for individual IP addresses. When an ARP query is received for the specific IP address, the device will respond with its own MAC address. No need to set proxy-arp on the interface itself for all the MAC addresses to be proxied. The interface will respond to an ARP request only when the device has an active route towards the destination
    /// Allowed: 'no', 'yes'
    String? published,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/arp/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'device': ?device,
        'disabled': ?disabled,
        'interface': ?interface$,
        'mac-address': ?macAddress,
        'numbers': ?numbers,
        'published': ?published,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/health`.
///
/// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
class DudeRosHealthEndpoint {
  final MikrotikClient _client;
  const DudeRosHealthEndpoint(this._client);

  /// Lists all records from `/dude/ros/health`.
  ///
  /// Equivalent to `GET /dude/ros/health`.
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
    return _client.print('/dude/ros/health', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/health/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/health', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/dude/ros/health/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Enables/disables CPU overtemperature monitoring. (Available for ARM/ARM64 devices)
    /// Allowed: 'no', 'yes'
    String? cpuOvertempCheck,

    /// Delay after startup before enabling overtemperature monitoring. (time interval)
    String? cpuOvertempStartupDelay,

    /// Maximum temperature before triggering an overtemperature protection.
    String? cpuOvertempThreshold,
    String? device,

    /// Allowed: 'auto', 'manual'
    String? fanMode,
    String? fanOnThreshold,

    /// Allowed: 'auto', 'off', 'on'
    String? fanSwitch,
    String? numbers,

    /// Allowed: 'fail', 'ok'
    String? psu1State,

    /// Allowed: 'fail', 'ok'
    String? psu2State,

    /// Allowed: 'auxiliary', 'main'
    String? useFan,

    /// Allowed: 'auxiliary', 'main'
    String? useFan2,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/health', itemId, <String, String>{
      'cpu-overtemp-check': ?cpuOvertempCheck,
      'cpu-overtemp-startup-delay': ?cpuOvertempStartupDelay,
      'cpu-overtemp-threshold': ?cpuOvertempThreshold,
      'device': ?device,
      'fan-mode': ?fanMode,
      'fan-on-threshold': ?fanOnThreshold,
      'fan-switch': ?fanSwitch,
      'numbers': ?numbers,
      'psu1-state': ?psu1State,
      'psu2-state': ?psu2State,
      'use-fan': ?useFan,
      'use-fan2': ?useFan2,
      ...extra,
    });
  }

  /// Calls `POST /dude/ros/health/edit` — edit.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'cpu-overtemp-check', 'cpu-overtemp-startup-delay', 'cpu-overtemp-threshold', 'device', 'fan-mode', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/health/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/health/find` — find.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/health/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/health/print` — print.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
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

    /// Allowed: 'about', 'active-fan', 'active-fan2', 'battery', 'board-temperature1', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active-fan', 'active-fan2', 'battery', 'board-temperature1', …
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
      '/dude/ros/health/print',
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

  /// Calls `POST /dude/ros/health/reset` — reset.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
  Future<RosResponse> reset({
    /// Enables/disables CPU overtemperature monitoring. (Available for ARM/ARM64 devices)
    /// Allowed: 'no', 'yes'
    String? cpuOvertempCheck,

    /// Delay after startup before enabling overtemperature monitoring. (time interval)
    String? cpuOvertempStartupDelay,

    /// Maximum temperature before triggering an overtemperature protection.
    String? cpuOvertempThreshold,
    String? device,

    /// Allowed: 'auto', 'manual'
    String? fanMode,
    String? fanOnThreshold,

    /// Allowed: 'auto', 'off', 'on'
    String? fanSwitch,
    String? numbers,

    /// Allowed: 'fail', 'ok'
    String? psu1State,

    /// Allowed: 'fail', 'ok'
    String? psu2State,

    /// Allowed: 'auxiliary', 'main'
    String? useFan,

    /// Allowed: 'auxiliary', 'main'
    String? useFan2,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/health/reset',
      params: <String, String>{
        'cpu-overtemp-check': ?cpuOvertempCheck,
        'cpu-overtemp-startup-delay': ?cpuOvertempStartupDelay,
        'cpu-overtemp-threshold': ?cpuOvertempThreshold,
        'device': ?device,
        'fan-mode': ?fanMode,
        'fan-on-threshold': ?fanOnThreshold,
        'fan-switch': ?fanSwitch,
        'numbers': ?numbers,
        'psu1-state': ?psu1State,
        'psu2-state': ?psu2State,
        'use-fan': ?useFan,
        'use-fan2': ?useFan2,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/interface`.
class DudeRosInterfaceEndpoint {
  final MikrotikClient _client;
  const DudeRosInterfaceEndpoint(this._client);

  /// Lists all records from `/dude/ros/interface`.
  ///
  /// Equivalent to `GET /dude/ros/interface`.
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
    return _client.print('/dude/ros/interface', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/interface', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/dude/ros/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? l2mtu,

    /// Allowed: 'auto'
    String? mtu,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/interface', itemId, <String, String>{
      'comment': ?comment,
      'device': ?device,
      'disabled': ?disabled,
      'l2mtu': ?l2mtu,
      'mtu': ?mtu,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /dude/ros/interface/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/interface/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/interface/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'device', 'l2mtu', 'mtu', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/interface/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/interface/print` — print.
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

    /// Allowed: 'about', 'actual-mtu', 'comment', 'default-name', 'device', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'actual-mtu', 'comment', 'default-name', 'device', …
    String? proplist,
    String? showIds,
    String? stats,
    String? statsDetail,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/interface/print',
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
        'stats-detail': ?statsDetail,
        'terse': ?terse,
        'timestamp': ?timestamp,
        'value-list': ?valueList,
        'where': ?where,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/interface/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? l2mtu,

    /// Allowed: 'auto'
    String? mtu,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/interface/reset',
      params: <String, String>{
        'comment': ?comment,
        'device': ?device,
        'disabled': ?disabled,
        'l2mtu': ?l2mtu,
        'mtu': ?mtu,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/lease`.
class DudeRosLeaseEndpoint {
  final MikrotikClient _client;
  const DudeRosLeaseEndpoint(this._client);

  /// Lists all records from `/dude/ros/lease`.
  ///
  /// Equivalent to `GET /dude/ros/lease`.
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
    return _client.print('/dude/ros/lease', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/lease/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/lease', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/ros/lease`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// A.B.C.D    (IP address)
    String? address,

    /// string value
    String? addressLists,

    /// Allowed: 'no', 'yes'
    String? alwaysBroadcast,

    /// Allowed: 'no', 'yes'
    String? blockAccess,

    /// string value
    String? clientId,

    /// string value
    String? comment,
    String? copyFrom,
    String? device,
    String? dhcpOption,

    /// Allowed: 'none'
    String? dhcpOptionSet,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// time interval
    String? leaseTime,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,

    /// string value
    String? rateLimit,

    /// Allowed: 'all'
    String? server,

    /// Allowed: 'no', 'yes'
    String? useSrcMac,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/ros/lease', <String, String>{
      'address': ?address,
      'address-lists': ?addressLists,
      'always-broadcast': ?alwaysBroadcast,
      'block-access': ?blockAccess,
      'client-id': ?clientId,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'device': ?device,
      'dhcp-option': ?dhcpOption,
      'dhcp-option-set': ?dhcpOptionSet,
      'disabled': ?disabled,
      'insert-queue-before': ?insertQueueBefore,
      'lease-time': ?leaseTime,
      'mac-address': ?macAddress,
      'rate-limit': ?rateLimit,
      'server': ?server,
      'use-src-mac': ?useSrcMac,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/ros/lease/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// A.B.C.D    (IP address)
    String? address,

    /// string value
    String? addressLists,

    /// Allowed: 'no', 'yes'
    String? alwaysBroadcast,

    /// Allowed: 'no', 'yes'
    String? blockAccess,

    /// string value
    String? clientId,

    /// string value
    String? comment,
    String? device,
    String? dhcpOption,

    /// Allowed: 'none'
    String? dhcpOptionSet,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// time interval
    String? leaseTime,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,
    String? numbers,

    /// string value
    String? rateLimit,

    /// Allowed: 'all'
    String? server,

    /// Allowed: 'no', 'yes'
    String? useSrcMac,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/lease', itemId, <String, String>{
      'address': ?address,
      'address-lists': ?addressLists,
      'always-broadcast': ?alwaysBroadcast,
      'block-access': ?blockAccess,
      'client-id': ?clientId,
      'comment': ?comment,
      'device': ?device,
      'dhcp-option': ?dhcpOption,
      'dhcp-option-set': ?dhcpOptionSet,
      'disabled': ?disabled,
      'insert-queue-before': ?insertQueueBefore,
      'lease-time': ?leaseTime,
      'mac-address': ?macAddress,
      'numbers': ?numbers,
      'rate-limit': ?rateLimit,
      'server': ?server,
      'use-src-mac': ?useSrcMac,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/ros/lease`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/ros/lease', itemId);
  }

  /// Calls `POST /dude/ros/lease/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/lease/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/lease/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/lease/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/lease/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'address-lists', 'always-broadcast', 'block-access', 'client-id', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/lease/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/lease/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/lease/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/lease/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/lease/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/lease/print` — print.
  Future<RosResponse> print({
    String? active,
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

    /// Allowed: 'about', 'active-address', 'active-client-id', 'active-mac-address', 'active-server', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active-address', 'active-client-id', 'active-mac-address', 'active-server', …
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
      '/dude/ros/lease/print',
      params: <String, String>{
        'active': ?active,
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

  /// Calls `POST /dude/ros/lease/reset` — reset.
  Future<RosResponse> reset({
    /// A.B.C.D    (IP address)
    String? address,

    /// string value
    String? addressLists,

    /// Allowed: 'no', 'yes'
    String? alwaysBroadcast,

    /// Allowed: 'no', 'yes'
    String? blockAccess,

    /// string value
    String? clientId,

    /// string value
    String? comment,
    String? device,
    String? dhcpOption,

    /// Allowed: 'none'
    String? dhcpOptionSet,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// time interval
    String? leaseTime,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macAddress,
    String? numbers,

    /// string value
    String? rateLimit,

    /// Allowed: 'all'
    String? server,

    /// Allowed: 'no', 'yes'
    String? useSrcMac,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/lease/reset',
      params: <String, String>{
        'address': ?address,
        'address-lists': ?addressLists,
        'always-broadcast': ?alwaysBroadcast,
        'block-access': ?blockAccess,
        'client-id': ?clientId,
        'comment': ?comment,
        'device': ?device,
        'dhcp-option': ?dhcpOption,
        'dhcp-option-set': ?dhcpOptionSet,
        'disabled': ?disabled,
        'insert-queue-before': ?insertQueueBefore,
        'lease-time': ?leaseTime,
        'mac-address': ?macAddress,
        'numbers': ?numbers,
        'rate-limit': ?rateLimit,
        'server': ?server,
        'use-src-mac': ?useSrcMac,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/lease/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'insert-queue-before'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/lease/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/neighbor`.
///
/// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
class DudeRosNeighborEndpoint {
  final MikrotikClient _client;
  const DudeRosNeighborEndpoint(this._client);

  /// Lists all records from `/dude/ros/neighbor`.
  ///
  /// Equivalent to `GET /dude/ros/neighbor`.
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
    return _client.print('/dude/ros/neighbor', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/neighbor', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/dude/ros/neighbor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? device,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/neighbor', itemId, <String, String>{
      'device': ?device,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /dude/ros/neighbor/edit` — edit.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'device'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/neighbor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/neighbor/print` — print.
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

    /// Allowed: 'about', 'address', 'address4', 'address6', 'age', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'address4', 'address6', 'age', …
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
      '/dude/ros/neighbor/print',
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
        'terse': ?terse,
        'timestamp': ?timestamp,
        'value-list': ?valueList,
        'where': ?where,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/neighbor/reset` — reset.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> reset({
    String? device,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/neighbor/reset',
      params: <String, String>{
        'device': ?device,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/queue`.
class DudeRosQueueEndpoint {
  final MikrotikClient _client;
  const DudeRosQueueEndpoint(this._client);

  /// Lists all records from `/dude/ros/queue`.
  ///
  /// Equivalent to `GET /dude/ros/queue`.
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
    return _client.print('/dude/ros/queue', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/queue/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/queue', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/ros/queue`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? bucketSize,
    String? burstLimit,
    String? burstThreshold,

    /// time interval
    String? burstTime,

    /// string value
    String? comment,
    String? copyFrom,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D/M    (IP prefix)
    String? dst,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,

    /// string value
    String? packetMarks,

    /// Allowed: 'none'
    String? parent,
    String? priority,
    String? queue,

    /// A.B.C.D/M    (IP prefix)
    String? target,

    /// time interval
    String? time,
    String? totalBucketSize,
    String? totalBurstLimit,
    String? totalBurstThreshold,

    /// time interval
    String? totalBurstTime,
    String? totalLimitAt,
    String? totalMaxLimit,
    String? totalPriority,
    String? totalQueue,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/ros/queue', <String, String>{
      'bucket-size': ?bucketSize,
      'burst-limit': ?burstLimit,
      'burst-threshold': ?burstThreshold,
      'burst-time': ?burstTime,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'device': ?device,
      'disabled': ?disabled,
      'dst': ?dst,
      'limit-at': ?limitAt,
      'max-limit': ?maxLimit,
      'name': ?name,
      'packet-marks': ?packetMarks,
      'parent': ?parent,
      'priority': ?priority,
      'queue': ?queue,
      'target': ?target,
      'time': ?time,
      'total-bucket-size': ?totalBucketSize,
      'total-burst-limit': ?totalBurstLimit,
      'total-burst-threshold': ?totalBurstThreshold,
      'total-burst-time': ?totalBurstTime,
      'total-limit-at': ?totalLimitAt,
      'total-max-limit': ?totalMaxLimit,
      'total-priority': ?totalPriority,
      'total-queue': ?totalQueue,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/ros/queue/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? bucketSize,
    String? burstLimit,
    String? burstThreshold,

    /// time interval
    String? burstTime,

    /// string value
    String? comment,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D/M    (IP prefix)
    String? dst,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? packetMarks,

    /// Allowed: 'none'
    String? parent,
    String? priority,
    String? queue,

    /// A.B.C.D/M    (IP prefix)
    String? target,

    /// time interval
    String? time,
    String? totalBucketSize,
    String? totalBurstLimit,
    String? totalBurstThreshold,

    /// time interval
    String? totalBurstTime,
    String? totalLimitAt,
    String? totalMaxLimit,
    String? totalPriority,
    String? totalQueue,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/queue', itemId, <String, String>{
      'bucket-size': ?bucketSize,
      'burst-limit': ?burstLimit,
      'burst-threshold': ?burstThreshold,
      'burst-time': ?burstTime,
      'comment': ?comment,
      'device': ?device,
      'disabled': ?disabled,
      'dst': ?dst,
      'limit-at': ?limitAt,
      'max-limit': ?maxLimit,
      'name': ?name,
      'numbers': ?numbers,
      'packet-marks': ?packetMarks,
      'parent': ?parent,
      'priority': ?priority,
      'queue': ?queue,
      'target': ?target,
      'time': ?time,
      'total-bucket-size': ?totalBucketSize,
      'total-burst-limit': ?totalBurstLimit,
      'total-burst-threshold': ?totalBurstThreshold,
      'total-burst-time': ?totalBurstTime,
      'total-limit-at': ?totalLimitAt,
      'total-max-limit': ?totalMaxLimit,
      'total-priority': ?totalPriority,
      'total-queue': ?totalQueue,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/ros/queue`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/ros/queue', itemId);
  }

  /// Calls `POST /dude/ros/queue/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/queue/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/queue/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/queue/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/queue/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bucket-size', 'burst-limit', 'burst-threshold', 'burst-time', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/queue/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/queue/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/queue/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/queue/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/queue/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/queue/print` — print.
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? bytes,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'bucket-size', 'burst-limit', 'burst-threshold', 'burst-time', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,
    String? packets,

    /// Allowed: 'about', 'bucket-size', 'burst-limit', 'burst-threshold', 'burst-time', …
    String? proplist,
    String? rate,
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
      '/dude/ros/queue/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'brief': ?brief,
        'bytes': ?bytes,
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
        'packets': ?packets,
        'proplist': ?proplist,
        'rate': ?rate,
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

  /// Calls `POST /dude/ros/queue/reset` — reset.
  Future<RosResponse> reset({
    String? bucketSize,
    String? burstLimit,
    String? burstThreshold,

    /// time interval
    String? burstTime,

    /// string value
    String? comment,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D/M    (IP prefix)
    String? dst,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? packetMarks,

    /// Allowed: 'none'
    String? parent,
    String? priority,
    String? queue,

    /// A.B.C.D/M    (IP prefix)
    String? target,

    /// time interval
    String? time,
    String? totalBucketSize,
    String? totalBurstLimit,
    String? totalBurstThreshold,

    /// time interval
    String? totalBurstTime,
    String? totalLimitAt,
    String? totalMaxLimit,
    String? totalPriority,
    String? totalQueue,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/queue/reset',
      params: <String, String>{
        'bucket-size': ?bucketSize,
        'burst-limit': ?burstLimit,
        'burst-threshold': ?burstThreshold,
        'burst-time': ?burstTime,
        'comment': ?comment,
        'device': ?device,
        'disabled': ?disabled,
        'dst': ?dst,
        'limit-at': ?limitAt,
        'max-limit': ?maxLimit,
        'name': ?name,
        'numbers': ?numbers,
        'packet-marks': ?packetMarks,
        'parent': ?parent,
        'priority': ?priority,
        'queue': ?queue,
        'target': ?target,
        'time': ?time,
        'total-bucket-size': ?totalBucketSize,
        'total-burst-limit': ?totalBurstLimit,
        'total-burst-threshold': ?totalBurstThreshold,
        'total-burst-time': ?totalBurstTime,
        'total-limit-at': ?totalLimitAt,
        'total-max-limit': ?totalMaxLimit,
        'total-priority': ?totalPriority,
        'total-queue': ?totalQueue,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/queue/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'dst', 'target', 'time'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/queue/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/registration-table`.
class DudeRosRegistrationTableEndpoint {
  final MikrotikClient _client;
  const DudeRosRegistrationTableEndpoint(this._client);

  /// Lists all records from `/dude/ros/registration-table`.
  ///
  /// Equivalent to `GET /dude/ros/registration-table`.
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
      '/dude/ros/registration-table',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/dude/ros/registration-table/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/dude/ros/registration-table',
      itemId,
      proplist: proplist,
    );
  }

  /// Removes the record with [itemId] from `/dude/ros/registration-table`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/ros/registration-table', itemId);
  }

  /// Calls `POST /dude/ros/registration-table/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'device'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/registration-table/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/registration-table/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/registration-table/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/registration-table/print` — print.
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

    /// Allowed: '802.1x-port-enabled', 'about', 'ack-timeout', 'ap', 'ap-tx-limit', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: '802.1x-port-enabled', 'about', 'ack-timeout', 'ap', 'ap-tx-limit', …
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
      '/dude/ros/registration-table/print',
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

  /// Calls `POST /dude/ros/registration-table/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? device,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/registration-table/reset',
      params: <String, String>{
        'comment': ?comment,
        'device': ?device,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/resource`.
///
/// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
class DudeRosResourceEndpoint {
  final MikrotikClient _client;
  const DudeRosResourceEndpoint(this._client);

  /// Lists all records from `/dude/ros/resource`.
  ///
  /// Equivalent to `GET /dude/ros/resource`.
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
    return _client.print('/dude/ros/resource', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/resource/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/resource', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/dude/ros/resource/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? device,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/resource', itemId, <String, String>{
      'device': ?device,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /dude/ros/resource/edit` — edit.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'device'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/resource/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/resource/find` — find.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/resource/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/resource/print` — print.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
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

    /// Allowed: 'about', 'architecture-name', 'bad-blocks', 'board-name', 'build-time', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'architecture-name', 'bad-blocks', 'board-name', 'build-time', …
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
      '/dude/ros/resource/print',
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

  /// Calls `POST /dude/ros/resource/reset` — reset.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> reset({
    String? device,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/resource/reset',
      params: <String, String>{
        'device': ?device,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/route`.
///
/// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
class DudeRosRouteEndpoint {
  final MikrotikClient _client;
  const DudeRosRouteEndpoint(this._client);

  /// Lists all records from `/dude/ros/route`.
  ///
  /// Equivalent to `GET /dude/ros/route`.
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
    return _client.print('/dude/ros/route', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/ros/route/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/route', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/ros/route`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? bgpAsPath,

    /// Allowed: 'no', 'yes'
    String? bgpAtomicAggregate,

    /// Allowed: 'local-as', 'no-advertise', 'no-export'
    String? bgpCommunities,
    String? bgpLocalPref,
    String? bgpMed,

    /// Allowed: 'egp', 'igp', 'incomplete'
    String? bgpOrigin,

    /// Allowed: 'default'
    String? bgpPrepend,

    /// Allowed: 'arp', 'ping'
    String? checkGateway,

    /// string value
    String? comment,
    String? copyFrom,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? distance,

    /// A.B.C.D/M    (IP prefix)
    String? dstAddress,

    /// A.B.C.D    (IP address)
    String? gateway,

    /// A.B.C.D    (IP address)
    String? prefSrc,
    String? routeTag,

    /// string value
    String? routingMark,
    String? scope,
    String? targetScope,

    /// Allowed: 'blackhole', 'prohibit', 'unicast', 'unreachable'
    String? type,
    String? vrfInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/ros/route', <String, String>{
      'bgp-as-path': ?bgpAsPath,
      'bgp-atomic-aggregate': ?bgpAtomicAggregate,
      'bgp-communities': ?bgpCommunities,
      'bgp-local-pref': ?bgpLocalPref,
      'bgp-med': ?bgpMed,
      'bgp-origin': ?bgpOrigin,
      'bgp-prepend': ?bgpPrepend,
      'check-gateway': ?checkGateway,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'device': ?device,
      'disabled': ?disabled,
      'distance': ?distance,
      'dst-address': ?dstAddress,
      'gateway': ?gateway,
      'pref-src': ?prefSrc,
      'route-tag': ?routeTag,
      'routing-mark': ?routingMark,
      'scope': ?scope,
      'target-scope': ?targetScope,
      'type': ?type,
      'vrf-interface': ?vrfInterface,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/ros/route/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? bgpAsPath,

    /// Allowed: 'no', 'yes'
    String? bgpAtomicAggregate,

    /// Allowed: 'local-as', 'no-advertise', 'no-export'
    String? bgpCommunities,
    String? bgpLocalPref,
    String? bgpMed,

    /// Allowed: 'egp', 'igp', 'incomplete'
    String? bgpOrigin,

    /// Allowed: 'default'
    String? bgpPrepend,

    /// Allowed: 'arp', 'ping'
    String? checkGateway,

    /// string value
    String? comment,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? distance,

    /// A.B.C.D/M    (IP prefix)
    String? dstAddress,

    /// A.B.C.D    (IP address)
    String? gateway,
    String? numbers,

    /// A.B.C.D    (IP address)
    String? prefSrc,
    String? routeTag,

    /// string value
    String? routingMark,
    String? scope,
    String? targetScope,

    /// Allowed: 'blackhole', 'prohibit', 'unicast', 'unreachable'
    String? type,
    String? vrfInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/route', itemId, <String, String>{
      'bgp-as-path': ?bgpAsPath,
      'bgp-atomic-aggregate': ?bgpAtomicAggregate,
      'bgp-communities': ?bgpCommunities,
      'bgp-local-pref': ?bgpLocalPref,
      'bgp-med': ?bgpMed,
      'bgp-origin': ?bgpOrigin,
      'bgp-prepend': ?bgpPrepend,
      'check-gateway': ?checkGateway,
      'comment': ?comment,
      'device': ?device,
      'disabled': ?disabled,
      'distance': ?distance,
      'dst-address': ?dstAddress,
      'gateway': ?gateway,
      'numbers': ?numbers,
      'pref-src': ?prefSrc,
      'route-tag': ?routeTag,
      'routing-mark': ?routingMark,
      'scope': ?scope,
      'target-scope': ?targetScope,
      'type': ?type,
      'vrf-interface': ?vrfInterface,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/ros/route`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/ros/route', itemId);
  }

  /// Calls `POST /dude/ros/route/comment` — comment.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/route/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/route/disable` — disable.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/route/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/route/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bgp-as-path', 'bgp-atomic-aggregate', 'bgp-communities', 'bgp-local-pref', 'bgp-med', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/route/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/route/enable` — enable.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/route/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /dude/ros/route/find` — find.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/route/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/route/print` — print.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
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

    /// Allowed: 'about', 'active', 'bgp', 'bgp-as-path', 'bgp-atomic-aggregate', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active', 'bgp', 'bgp-as-path', 'bgp-atomic-aggregate', …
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
      '/dude/ros/route/print',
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

  /// Calls `POST /dude/ros/route/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> reset({
    /// string value
    String? bgpAsPath,

    /// Allowed: 'no', 'yes'
    String? bgpAtomicAggregate,

    /// Allowed: 'local-as', 'no-advertise', 'no-export'
    String? bgpCommunities,
    String? bgpLocalPref,
    String? bgpMed,

    /// Allowed: 'egp', 'igp', 'incomplete'
    String? bgpOrigin,

    /// Allowed: 'default'
    String? bgpPrepend,

    /// Allowed: 'arp', 'ping'
    String? checkGateway,

    /// string value
    String? comment,
    String? device,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? distance,

    /// A.B.C.D/M    (IP prefix)
    String? dstAddress,

    /// A.B.C.D    (IP address)
    String? gateway,
    String? numbers,

    /// A.B.C.D    (IP address)
    String? prefSrc,
    String? routeTag,

    /// string value
    String? routingMark,
    String? scope,
    String? targetScope,

    /// Allowed: 'blackhole', 'prohibit', 'unicast', 'unreachable'
    String? type,
    String? vrfInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/route/reset',
      params: <String, String>{
        'bgp-as-path': ?bgpAsPath,
        'bgp-atomic-aggregate': ?bgpAtomicAggregate,
        'bgp-communities': ?bgpCommunities,
        'bgp-local-pref': ?bgpLocalPref,
        'bgp-med': ?bgpMed,
        'bgp-origin': ?bgpOrigin,
        'bgp-prepend': ?bgpPrepend,
        'check-gateway': ?checkGateway,
        'comment': ?comment,
        'device': ?device,
        'disabled': ?disabled,
        'distance': ?distance,
        'dst-address': ?dstAddress,
        'gateway': ?gateway,
        'numbers': ?numbers,
        'pref-src': ?prefSrc,
        'route-tag': ?routeTag,
        'routing-mark': ?routingMark,
        'scope': ?scope,
        'target-scope': ?targetScope,
        'type': ?type,
        'vrf-interface': ?vrfInterface,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/route/unset` — unset.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'bgp-as-path', 'bgp-atomic-aggregate', 'bgp-communities', 'bgp-ext-communities', 'bgp-local-pref', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/route/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/ros/routerboard`.
///
/// See: [RouterOS Manual — RouterBOARD](https://help.mikrotik.com/docs/spaces/ROS/pages/40992878/RouterBOARD)
class DudeRosRouterboardEndpoint {
  final MikrotikClient _client;
  const DudeRosRouterboardEndpoint(this._client);

  /// Lists all records from `/dude/ros/routerboard`.
  ///
  /// Equivalent to `GET /dude/ros/routerboard`.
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
      '/dude/ros/routerboard',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/dude/ros/routerboard/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/ros/routerboard', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/dude/ros/routerboard/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? device,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/ros/routerboard', itemId, <String, String>{
      'device': ?device,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /dude/ros/routerboard/edit` — edit.
  ///
  /// See: [RouterOS Manual — RouterBOARD](https://help.mikrotik.com/docs/spaces/ROS/pages/40992878/RouterBOARD)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'device'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/routerboard/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/ros/routerboard/find` — find.
  ///
  /// See: [RouterOS Manual — RouterBOARD](https://help.mikrotik.com/docs/spaces/ROS/pages/40992878/RouterBOARD)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/routerboard/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/ros/routerboard/print` — print.
  ///
  /// See: [RouterOS Manual — RouterBOARD](https://help.mikrotik.com/docs/spaces/ROS/pages/40992878/RouterBOARD)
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

    /// Allowed: 'about', 'current-firmware', 'device', 'factory-firmware', 'firmware-type', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// Name of the script that will be run upon pressing the button. The script must be defined and named in the "/system scripts" menu (script)
    String? onEvent,

    /// Allowed: 'about', 'current-firmware', 'device', 'factory-firmware', 'firmware-type', …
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
      '/dude/ros/routerboard/print',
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

  /// Calls `POST /dude/ros/routerboard/reset` — reset.
  ///
  /// See: [RouterOS Manual — RouterBOARD](https://help.mikrotik.com/docs/spaces/ROS/pages/40992878/RouterBOARD)
  Future<RosResponse> reset({
    String? device,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/ros/routerboard/reset',
      params: <String, String>{
        'device': ?device,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/service`.
class DudeServiceEndpoint {
  final MikrotikClient _client;
  const DudeServiceEndpoint(this._client);

  /// Lists all records from `/dude/service`.
  ///
  /// Equivalent to `GET /dude/service`.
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
    return _client.print('/dude/service', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/service/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/service', itemId, proplist: proplist);
  }

  /// Creates a new record at `/dude/service`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/dude/service', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/dude/service/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/dude/service', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/dude/service`.
  Future<void> remove(String itemId) {
    return _client.remove('/dude/service', itemId);
  }

  /// Calls `POST /dude/service/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/service/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/service/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/service/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /dude/service/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/service/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /dude/service/print` — print.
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

    /// Allowed: 'about', 'comment', 'name'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name'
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
      '/dude/service/print',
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

  /// Calls `POST /dude/service/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/dude/service/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/dude/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class DudeSettingsEndpoint {
  final MikrotikClient _client;
  const DudeSettingsEndpoint(this._client);

  /// Lists all records from `/dude/settings`.
  ///
  /// Equivalent to `GET /dude/settings`.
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
    return _client.print('/dude/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/dude/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/dude/settings', itemId, proplist: proplist);
  }

  /// Calls `POST /dude/settings/export` — export.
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
      '/dude/settings/export',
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

  /// Calls `POST /dude/settings/print` — print.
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
      '/dude/settings/print',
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

/// Typed endpoints for `/dude/vacuum-db`.
class DudeVacuumDbEndpoint {
  final MikrotikClient _client;
  const DudeVacuumDbEndpoint(this._client);
}

/// Typed access to all `/dude/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Dude(client);
/// ros.dude.list();
/// ros.dudeAgent.list();
/// ```
class Dude {
  final MikrotikClient _client;
  Dude(this._client);

  /// `/dude` menu endpoints.
  late final DudeEndpoint dude = DudeEndpoint(_client);

  /// `/dude/agent` menu endpoints.
  late final DudeAgentEndpoint dudeAgent = DudeAgentEndpoint(_client);

  /// `/dude/device` menu endpoints.
  late final DudeDeviceEndpoint dudeDevice = DudeDeviceEndpoint(_client);

  /// `/dude/device-type` menu endpoints.
  late final DudeDeviceTypeEndpoint dudeDeviceType = DudeDeviceTypeEndpoint(
    _client,
  );

  /// `/dude/export-db` menu endpoints.
  late final DudeExportDbEndpoint dudeExportDb = DudeExportDbEndpoint(_client);

  /// `/dude/import-db` menu endpoints.
  late final DudeImportDbEndpoint dudeImportDb = DudeImportDbEndpoint(_client);

  /// `/dude/notification` menu endpoints.
  late final DudeNotificationEndpoint dudeNotification =
      DudeNotificationEndpoint(_client);

  /// `/dude/probe` menu endpoints.
  late final DudeProbeEndpoint dudeProbe = DudeProbeEndpoint(_client);

  /// `/dude/ros/address` menu endpoints.
  late final DudeRosAddressEndpoint dudeRosAddress = DudeRosAddressEndpoint(
    _client,
  );

  /// `/dude/ros/arp` menu endpoints.
  late final DudeRosArpEndpoint dudeRosArp = DudeRosArpEndpoint(_client);

  /// `/dude/ros/health` menu endpoints.
  late final DudeRosHealthEndpoint dudeRosHealth = DudeRosHealthEndpoint(
    _client,
  );

  /// `/dude/ros/interface` menu endpoints.
  late final DudeRosInterfaceEndpoint dudeRosInterface =
      DudeRosInterfaceEndpoint(_client);

  /// `/dude/ros/lease` menu endpoints.
  late final DudeRosLeaseEndpoint dudeRosLease = DudeRosLeaseEndpoint(_client);

  /// `/dude/ros/neighbor` menu endpoints.
  late final DudeRosNeighborEndpoint dudeRosNeighbor = DudeRosNeighborEndpoint(
    _client,
  );

  /// `/dude/ros/queue` menu endpoints.
  late final DudeRosQueueEndpoint dudeRosQueue = DudeRosQueueEndpoint(_client);

  /// `/dude/ros/registration-table` menu endpoints.
  late final DudeRosRegistrationTableEndpoint dudeRosRegistrationTable =
      DudeRosRegistrationTableEndpoint(_client);

  /// `/dude/ros/resource` menu endpoints.
  late final DudeRosResourceEndpoint dudeRosResource = DudeRosResourceEndpoint(
    _client,
  );

  /// `/dude/ros/route` menu endpoints.
  late final DudeRosRouteEndpoint dudeRosRoute = DudeRosRouteEndpoint(_client);

  /// `/dude/ros/routerboard` menu endpoints.
  late final DudeRosRouterboardEndpoint dudeRosRouterboard =
      DudeRosRouterboardEndpoint(_client);

  /// `/dude/service` menu endpoints.
  late final DudeServiceEndpoint dudeService = DudeServiceEndpoint(_client);

  /// `/dude/settings` menu endpoints.
  late final DudeSettingsEndpoint dudeSettings = DudeSettingsEndpoint(_client);

  /// `/dude/vacuum-db` menu endpoints.
  late final DudeVacuumDbEndpoint dudeVacuumDb = DudeVacuumDbEndpoint(_client);
}
