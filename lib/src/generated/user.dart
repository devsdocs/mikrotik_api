/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : user
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/user`.
///
/// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
class UserEndpoint {
  final MikrotikClient _client;
  const UserEndpoint(this._client);

  /// Lists all records from `/user`.
  ///
  /// Equivalent to `GET /user`.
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
    return _client.print('/user', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Host or network address from which the user is allowed to log in (A.B.C.D/M    (IP prefix))
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'admin'
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the group the user belongs to
    /// Allowed: 'full', 'read', 'write'
    String? group,

    /// Specifies inactivity action - logout (user will be logged out) or lockscreen (session will be locked, require password input to continue). Works only for CLI sessions.
    /// Allowed: 'lockscreen', 'logout', 'none'
    String? inactivityPolicy,

    /// Specifies time after which user will be logged out or session will be locked. Minimal timeout - 1 minute, maximal timeout - 24 hours. Works only for CLI sessions. (1m..1d    (time interval))
    String? inactivityTimeout,

    /// The name of the user group (string value)
    String? name,

    /// User password. If not specified, it is left blank (hit [Enter] when logging in). It conforms to standard Unix characteristics of passwords and may contain letters, digits, "*" and "_" symbols. (string value)
    String? password,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'group': ?group,
      'inactivity-policy': ?inactivityPolicy,
      'inactivity-timeout': ?inactivityTimeout,
      'name': ?name,
      'password': ?password,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Host or network address from which the user is allowed to log in (A.B.C.D/M    (IP prefix))
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the group the user belongs to
    /// Allowed: 'full', 'read', 'write'
    String? group,

    /// Specifies inactivity action - logout (user will be logged out) or lockscreen (session will be locked, require password input to continue). Works only for CLI sessions.
    /// Allowed: 'lockscreen', 'logout', 'none'
    String? inactivityPolicy,

    /// Specifies time after which user will be logged out or session will be locked. Minimal timeout - 1 minute, maximal timeout - 24 hours. Works only for CLI sessions. (1m..1d    (time interval))
    String? inactivityTimeout,

    /// The name of the user group (string value)
    String? name,

    /// see documentation
    /// Allowed: 'admin'
    String? numbers,

    /// User password. If not specified, it is left blank (hit [Enter] when logging in). It conforms to standard Unix characteristics of passwords and may contain letters, digits, "*" and "_" symbols. (string value)
    String? password,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'disabled': ?disabled,
      'group': ?group,
      'inactivity-policy': ?inactivityPolicy,
      'inactivity-timeout': ?inactivityTimeout,
      'name': ?name,
      'numbers': ?numbers,
      'password': ?password,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user`.
  Future<void> remove(String itemId) {
    return _client.remove('/user', itemId);
  }

  /// Calls `POST /user/comment` — comment.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// see documentation
    /// Allowed: 'admin'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user/disable` — disable.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> disable({
    /// see documentation
    /// Allowed: 'admin'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /user/edit` — edit.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> edit({
    /// Allowed: 'admin'
    String? number,

    /// Allowed: 'address', 'comment', 'group', 'inactivity-policy', 'inactivity-timeout', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user/enable` — enable.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> enable({
    /// see documentation
    /// Allowed: 'admin'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /user/find` — find.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user/print` — print.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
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
    /// Allowed: 'admin'
    String? from,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'expired', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'expired', …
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
      '/user/print',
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

  /// Calls `POST /user/reset` — reset.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> reset({
    /// Host or network address from which the user is allowed to log in (A.B.C.D/M    (IP prefix))
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the group the user belongs to
    /// Allowed: 'full', 'read', 'write'
    String? group,

    /// Specifies inactivity action - logout (user will be logged out) or lockscreen (session will be locked, require password input to continue). Works only for CLI sessions.
    /// Allowed: 'lockscreen', 'logout', 'none'
    String? inactivityPolicy,

    /// Specifies time after which user will be logged out or session will be locked. Minimal timeout - 1 minute, maximal timeout - 24 hours. Works only for CLI sessions. (1m..1d    (time interval))
    String? inactivityTimeout,

    /// The name of the user group (string value)
    String? name,

    /// see documentation
    /// Allowed: 'admin'
    String? numbers,

    /// User password. If not specified, it is left blank (hit [Enter] when logging in). It conforms to standard Unix characteristics of passwords and may contain letters, digits, "*" and "_" symbols. (string value)
    String? password,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'disabled': ?disabled,
        'group': ?group,
        'inactivity-policy': ?inactivityPolicy,
        'inactivity-timeout': ?inactivityTimeout,
        'name': ?name,
        'numbers': ?numbers,
        'password': ?password,
        ...extra,
      },
    );
  }

  /// Calls `POST /user/export` — export.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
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
      '/user/export',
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

/// Typed endpoints for `/user/aaa`.
class UserAaaEndpoint {
  final MikrotikClient _client;
  const UserAaaEndpoint(this._client);

  /// Lists all records from `/user/aaa`.
  ///
  /// Equivalent to `GET /user/aaa`.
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
    return _client.print('/user/aaa', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user/aaa/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user/aaa', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/user/aaa/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? accounting,

    /// Allowed: 'full', 'read', 'write'
    String? defaultGroup,

    /// Allowed: 'full', 'read', 'write'
    String? excludeGroups,

    /// time interval
    String? interimUpdate,

    /// Allowed: 'no', 'yes'
    String? useRadius,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user/aaa', itemId, <String, String>{
      'accounting': ?accounting,
      'default-group': ?defaultGroup,
      'exclude-groups': ?excludeGroups,
      'interim-update': ?interimUpdate,
      'use-radius': ?useRadius,
      ...extra,
    });
  }

  /// Calls `POST /user/aaa/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'accounting', 'default-group', 'exclude-groups', 'interim-update', 'use-radius'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/aaa/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /user/aaa/export` — export.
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
      '/user/aaa/export',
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

  /// Calls `POST /user/aaa/print` — print.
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
      '/user/aaa/print',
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

  /// Calls `POST /user/aaa/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? accounting,

    /// Allowed: 'full', 'read', 'write'
    String? defaultGroup,

    /// Allowed: 'full', 'read', 'write'
    String? excludeGroups,

    /// time interval
    String? interimUpdate,

    /// Allowed: 'no', 'yes'
    String? useRadius,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/aaa/reset',
      params: <String, String>{
        'accounting': ?accounting,
        'default-group': ?defaultGroup,
        'exclude-groups': ?excludeGroups,
        'interim-update': ?interimUpdate,
        'use-radius': ?useRadius,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user/active`.
///
/// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
class UserActiveEndpoint {
  final MikrotikClient _client;
  const UserActiveEndpoint(this._client);

  /// Lists all records from `/user/active`.
  ///
  /// Equivalent to `GET /user/active`.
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
    return _client.print('/user/active', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user/active/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user/active', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user/active`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user/active', <String, String>{
      'copy-from': ?copyFrom,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user/active`.
  Future<void> remove(String itemId) {
    return _client.remove('/user/active', itemId);
  }

  /// Calls `POST /user/active/find` — find.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/active/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user/active/print` — print.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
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

    /// Allowed: 'about', 'address', 'by-romon', 'group', 'name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'by-romon', 'group', 'name', …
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
      '/user/active/print',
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

/// Typed endpoints for `/user/expire-password`.
class UserExpirePasswordEndpoint {
  final MikrotikClient _client;
  const UserExpirePasswordEndpoint(this._client);
}

/// Typed endpoints for `/user/group`.
class UserGroupEndpoint {
  final MikrotikClient _client;
  const UserGroupEndpoint(this._client);

  /// Lists all records from `/user/group`.
  ///
  /// Equivalent to `GET /user/group`.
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
    return _client.print('/user/group', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user/group/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user/group', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user/group`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'full', 'read', 'write'
    String? copyFrom,

    /// string value
    String? name,

    /// Allowed: '!', 'api', 'ftp', 'local', 'password', …
    String? policy,

    /// Allowed: 'default'
    String? skin,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user/group', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      'policy': ?policy,
      'skin': ?skin,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user/group/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,

    /// Allowed: 'full', 'read', 'write'
    String? numbers,

    /// Allowed: '!', 'api', 'ftp', 'local', 'password', …
    String? policy,

    /// Allowed: 'default'
    String? skin,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user/group', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      'policy': ?policy,
      'skin': ?skin,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user/group`.
  Future<void> remove(String itemId) {
    return _client.remove('/user/group', itemId);
  }

  /// Calls `POST /user/group/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// Allowed: 'full', 'read', 'write'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/group/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user/group/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'full', 'read', 'write'
    String? number,

    /// Allowed: 'comment', 'name', 'policy', 'skin'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/group/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user/group/export` — export.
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
      '/user/group/export',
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

  /// Calls `POST /user/group/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/group/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user/group/print` — print.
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

    /// Allowed: 'full', 'read', 'write'
    String? from,

    /// Allowed: 'about', 'comment', 'name', 'policy', 'skin'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name', 'policy', 'skin'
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
      '/user/group/print',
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

  /// Calls `POST /user/group/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,

    /// Allowed: 'full', 'read', 'write'
    String? numbers,

    /// Allowed: '!', 'api', 'ftp', 'local', 'password', …
    String? policy,

    /// Allowed: 'default'
    String? skin,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/group/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        'policy': ?policy,
        'skin': ?skin,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user/recursive-print`.
///
/// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
class UserRecursivePrintEndpoint {
  final MikrotikClient _client;
  const UserRecursivePrintEndpoint(this._client);
}

/// Typed endpoints for `/user/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class UserSettingsEndpoint {
  final MikrotikClient _client;
  const UserSettingsEndpoint(this._client);

  /// Lists all records from `/user/settings`.
  ///
  /// Equivalent to `GET /user/settings`.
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
    return _client.print('/user/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/user/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? minimumCategories,
    String? minimumPasswordLength,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user/settings', itemId, <String, String>{
      'minimum-categories': ?minimumCategories,
      'minimum-password-length': ?minimumPasswordLength,
      ...extra,
    });
  }

  /// Calls `POST /user/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> edit({
    /// Allowed: 'minimum-categories', 'minimum-password-length'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /user/settings/export` — export.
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
      '/user/settings/export',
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

  /// Calls `POST /user/settings/print` — print.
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
      '/user/settings/print',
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

  /// Calls `POST /user/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> reset({
    String? minimumCategories,
    String? minimumPasswordLength,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/settings/reset',
      params: <String, String>{
        'minimum-categories': ?minimumCategories,
        'minimum-password-length': ?minimumPasswordLength,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user/ssh-keys`.
///
/// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
class UserSshKeysEndpoint {
  final MikrotikClient _client;
  const UserSshKeysEndpoint(this._client);

  /// Lists all records from `/user/ssh-keys`.
  ///
  /// Equivalent to `GET /user/ssh-keys`.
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
    return _client.print('/user/ssh-keys', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user/ssh-keys/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user/ssh-keys', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user/ssh-keys`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? key,

    /// Allowed: 'admin'
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user/ssh-keys', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'key': ?key,
      'user': ?user,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user/ssh-keys`.
  Future<void> remove(String itemId) {
    return _client.remove('/user/ssh-keys', itemId);
  }

  /// Calls `POST /user/ssh-keys/find` — find.
  ///
  /// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/ssh-keys/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user/ssh-keys/print` — print.
  ///
  /// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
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

    /// Allowed: 'about', 'bits', 'comment', 'fingerprint', 'info', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bits', 'comment', 'fingerprint', 'info', …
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
      '/user/ssh-keys/print',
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

/// Typed endpoints for `/user/ssh-keys/import`.
///
/// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
class UserSshKeysImportEndpoint {
  final MikrotikClient _client;
  const UserSshKeysImportEndpoint(this._client);
}

/// Typed endpoints for `/user/ssh-keys/private`.
///
/// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
class UserSshKeysPrivateEndpoint {
  final MikrotikClient _client;
  const UserSshKeysPrivateEndpoint(this._client);

  /// Lists all records from `/user/ssh-keys/private`.
  ///
  /// Equivalent to `GET /user/ssh-keys/private`.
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
      '/user/ssh-keys/private',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user/ssh-keys/private/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user/ssh-keys/private', itemId, proplist: proplist);
  }

  /// Removes the record with [itemId] from `/user/ssh-keys/private`.
  Future<void> remove(String itemId) {
    return _client.remove('/user/ssh-keys/private', itemId);
  }

  /// Calls `POST /user/ssh-keys/private/find` — find.
  ///
  /// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/ssh-keys/private/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user/ssh-keys/private/print` — print.
  ///
  /// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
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

    /// Allowed: 'about', 'bits', 'comment', 'info', 'key-type', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bits', 'comment', 'info', 'key-type', …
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
      '/user/ssh-keys/private/print',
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

  /// Calls `POST /user/ssh-keys/private/reset` — reset.
  ///
  /// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user/ssh-keys/private/reset',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user/ssh-keys/private/import`.
///
/// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
class UserSshKeysPrivateImportEndpoint {
  final MikrotikClient _client;
  const UserSshKeysPrivateImportEndpoint(this._client);
}

/// Typed access to all `/user/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = User(client);
/// ros.user.list();
/// ros.userAaa.list();
/// ```
class User {
  final MikrotikClient _client;
  User(this._client);

  /// `/user` menu endpoints.
  late final UserEndpoint user = UserEndpoint(_client);

  /// `/user/aaa` menu endpoints.
  late final UserAaaEndpoint userAaa = UserAaaEndpoint(_client);

  /// `/user/active` menu endpoints.
  late final UserActiveEndpoint userActive = UserActiveEndpoint(_client);

  /// `/user/expire-password` menu endpoints.
  late final UserExpirePasswordEndpoint userExpirePassword =
      UserExpirePasswordEndpoint(_client);

  /// `/user/group` menu endpoints.
  late final UserGroupEndpoint userGroup = UserGroupEndpoint(_client);

  /// `/user/recursive-print` menu endpoints.
  late final UserRecursivePrintEndpoint userRecursivePrint =
      UserRecursivePrintEndpoint(_client);

  /// `/user/settings` menu endpoints.
  late final UserSettingsEndpoint userSettings = UserSettingsEndpoint(_client);

  /// `/user/ssh-keys` menu endpoints.
  late final UserSshKeysEndpoint userSshKeys = UserSshKeysEndpoint(_client);

  /// `/user/ssh-keys/import` menu endpoints.
  late final UserSshKeysImportEndpoint userSshKeysImport =
      UserSshKeysImportEndpoint(_client);

  /// `/user/ssh-keys/private` menu endpoints.
  late final UserSshKeysPrivateEndpoint userSshKeysPrivate =
      UserSshKeysPrivateEndpoint(_client);

  /// `/user/ssh-keys/private/import` menu endpoints.
  late final UserSshKeysPrivateImportEndpoint userSshKeysPrivateImport =
      UserSshKeysPrivateImportEndpoint(_client);
}
