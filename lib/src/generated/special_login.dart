/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : special-login
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/special-login`.
class SpecialLoginEndpoint {
  final MikrotikClient _client;
  const SpecialLoginEndpoint(this._client);

  /// Lists all records from `/special-login`.
  ///
  /// Equivalent to `GET /special-login`.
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
    return _client.print('/special-login', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/special-login/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/special-login', itemId, proplist: proplist);
  }

  /// Creates a new record at `/special-login`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? channel,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'serial0'
    String? port,

    /// Allowed: 'admin'
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/special-login', <String, String>{
      'channel': ?channel,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'port': ?port,
      'user': ?user,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/special-login/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? channel,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'serial0'
    String? port,

    /// Allowed: 'admin'
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/special-login', itemId, <String, String>{
      'channel': ?channel,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'port': ?port,
      'user': ?user,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/special-login`.
  Future<void> remove(String itemId) {
    return _client.remove('/special-login', itemId);
  }

  /// Calls `POST /special-login/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/special-login/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /special-login/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'channel', 'port', 'user'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/special-login/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /special-login/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/special-login/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /special-login/export` — export.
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
      '/special-login/export',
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

  /// Calls `POST /special-login/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/special-login/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /special-login/print` — print.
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

    /// Allowed: 'about', 'channel', 'disabled', 'port', 'user'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'channel', 'disabled', 'port', 'user'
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
      '/special-login/print',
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

  /// Calls `POST /special-login/reset` — reset.
  Future<RosResponse> reset({
    String? channel,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'serial0'
    String? port,

    /// Allowed: 'admin'
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/special-login/reset',
      params: <String, String>{
        'channel': ?channel,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'port': ?port,
        'user': ?user,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/special-login/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = SpecialLogin(client);
/// ros.specialLogin.list();
/// ```
class SpecialLogin {
  final MikrotikClient _client;
  SpecialLogin(this._client);

  /// `/special-login` menu endpoints.
  late final SpecialLoginEndpoint specialLogin = SpecialLoginEndpoint(_client);
}
