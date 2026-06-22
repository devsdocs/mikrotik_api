/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : user-manager
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/user-manager`.
///
/// See: [RouterOS Manual — User Manager](https://help.mikrotik.com/docs/spaces/ROS/pages/2555940/User%2BManager)
class UserManagerEndpoint {
  final MikrotikClient _client;
  const UserManagerEndpoint(this._client);

  /// Lists all records from `/user-manager`.
  ///
  /// Equivalent to `GET /user-manager`.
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
    return _client.print('/user-manager', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user-manager/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/user-manager/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Port to listen for RADIUS accounting requests.
    String? accountingPort,

    /// Port to listen for RADIUS authentication requests.
    String? authenticationPort,

    /// Certificate for use in EAP TLS-type authentication methods.
    /// Allowed: 'none'
    String? certificate,

    /// Whether the User Manager functionality is enabled.
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// Certificate for use with RadSec protocol.
    /// Allowed: 'none'
    String? radsecCertificate,

    /// Allowed: 'no', 'yes-access-request'
    String? requireMessageAuth,

    /// Whether to use Profiles and Limitations. When set to no, only User configuration is required to run User Manager.
    /// Allowed: 'no', 'yes'
    String? useProfiles,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager', itemId, <String, String>{
      'accounting-port': ?accountingPort,
      'authentication-port': ?authenticationPort,
      'certificate': ?certificate,
      'enabled': ?enabled,
      'radsec-certificate': ?radsecCertificate,
      'require-message-auth': ?requireMessageAuth,
      'use-profiles': ?useProfiles,
      ...extra,
    });
  }

  /// Calls `POST /user-manager/edit` — edit.
  ///
  /// See: [RouterOS Manual — User Manager](https://help.mikrotik.com/docs/spaces/ROS/pages/2555940/User%2BManager)
  Future<RosResponse> edit({
    /// Allowed: 'accounting-port', 'authentication-port', 'certificate', 'enabled', 'radsec-certificate', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /user-manager/export` — export.
  ///
  /// See: [RouterOS Manual — User Manager](https://help.mikrotik.com/docs/spaces/ROS/pages/2555940/User%2BManager)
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
      '/user-manager/export',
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

  /// Calls `POST /user-manager/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — User Manager](https://help.mikrotik.com/docs/spaces/ROS/pages/2555940/User%2BManager)
  Future<RosResponse> monitor({
    String? append,
    String? asValue,
    String? do$,

    /// time interval
    String? duration,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? once,

    /// Allowed: 'active-sessions', ','
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/monitor',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interval': ?interval,
        'once': ?once,
        'proplist': ?proplist,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/print` — print.
  ///
  /// See: [RouterOS Manual — User Manager](https://help.mikrotik.com/docs/spaces/ROS/pages/2555940/User%2BManager)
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
      '/user-manager/print',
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

  /// Calls `POST /user-manager/reset` — reset.
  ///
  /// See: [RouterOS Manual — User Manager](https://help.mikrotik.com/docs/spaces/ROS/pages/2555940/User%2BManager)
  Future<RosResponse> reset({
    /// Port to listen for RADIUS accounting requests.
    String? accountingPort,

    /// Port to listen for RADIUS authentication requests.
    String? authenticationPort,

    /// Certificate for use in EAP TLS-type authentication methods.
    /// Allowed: 'none'
    String? certificate,

    /// Whether the User Manager functionality is enabled.
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// Certificate for use with RadSec protocol.
    /// Allowed: 'none'
    String? radsecCertificate,

    /// Allowed: 'no', 'yes-access-request'
    String? requireMessageAuth,

    /// Whether to use Profiles and Limitations. When set to no, only User configuration is required to run User Manager.
    /// Allowed: 'no', 'yes'
    String? useProfiles,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/reset',
      params: <String, String>{
        'accounting-port': ?accountingPort,
        'authentication-port': ?authenticationPort,
        'certificate': ?certificate,
        'enabled': ?enabled,
        'radsec-certificate': ?radsecCertificate,
        'require-message-auth': ?requireMessageAuth,
        'use-profiles': ?useProfiles,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/advanced`.
class UserManagerAdvancedEndpoint {
  final MikrotikClient _client;
  const UserManagerAdvancedEndpoint(this._client);

  /// Lists all records from `/user-manager/advanced`.
  ///
  /// Equivalent to `GET /user-manager/advanced`.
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
      '/user-manager/advanced',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/advanced/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/advanced', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/user-manager/advanced/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? paypalAllow,

    /// string value
    String? paypalCurrency,

    /// string value
    String? paypalPassword,

    /// string value
    String? paypalSignature,

    /// Allowed: 'no', 'yes'
    String? paypalUseSandbox,

    /// string value
    String? paypalUser,

    /// string value
    String? webPrivatePassword,

    /// string value
    String? webPrivateUsername,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/advanced', itemId, <String, String>{
      'paypal-allow': ?paypalAllow,
      'paypal-currency': ?paypalCurrency,
      'paypal-password': ?paypalPassword,
      'paypal-signature': ?paypalSignature,
      'paypal-use-sandbox': ?paypalUseSandbox,
      'paypal-user': ?paypalUser,
      'web-private-password': ?webPrivatePassword,
      'web-private-username': ?webPrivateUsername,
      ...extra,
    });
  }

  /// Calls `POST /user-manager/advanced/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'paypal-allow', 'paypal-currency', 'paypal-password', 'paypal-signature', 'paypal-use-sandbox', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/advanced/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /user-manager/advanced/export` — export.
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
      '/user-manager/advanced/export',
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

  /// Calls `POST /user-manager/advanced/print` — print.
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? showSensitive,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/advanced/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'show-sensitive': ?showSensitive,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/advanced/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? paypalAllow,

    /// string value
    String? paypalCurrency,

    /// string value
    String? paypalPassword,

    /// string value
    String? paypalSignature,

    /// Allowed: 'no', 'yes'
    String? paypalUseSandbox,

    /// string value
    String? paypalUser,

    /// string value
    String? webPrivatePassword,

    /// string value
    String? webPrivateUsername,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/advanced/reset',
      params: <String, String>{
        'paypal-allow': ?paypalAllow,
        'paypal-currency': ?paypalCurrency,
        'paypal-password': ?paypalPassword,
        'paypal-signature': ?paypalSignature,
        'paypal-use-sandbox': ?paypalUseSandbox,
        'paypal-user': ?paypalUser,
        'web-private-password': ?webPrivatePassword,
        'web-private-username': ?webPrivateUsername,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/attribute`.
class UserManagerAttributeEndpoint {
  final MikrotikClient _client;
  const UserManagerAttributeEndpoint(this._client);

  /// Lists all records from `/user-manager/attribute`.
  ///
  /// Equivalent to `GET /user-manager/attribute`.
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
      '/user-manager/attribute',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/attribute/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/attribute', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/attribute`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// string value
    String? name,

    /// access-accept|access-challenge[,PacketTypes*]
    /// Allowed: 'access-accept', 'access-challenge'
    String? packetTypes,
    String? typeId,

    /// Allowed: 'hex', 'ip-address', 'ip6-prefix', 'macro', 'string', …
    String? valueType,

    /// Allowed: 'Cisco', 'Microsoft', 'Mikrotik', 'standard'
    String? vendorId,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/attribute', <String, String>{
      'copy-from': ?copyFrom,
      'name': ?name,
      'packet-types': ?packetTypes,
      'type-id': ?typeId,
      'value-type': ?valueType,
      'vendor-id': ?vendorId,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/attribute/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? name,
    String? numbers,

    /// access-accept|access-challenge[,PacketTypes*]
    /// Allowed: 'access-accept', 'access-challenge'
    String? packetTypes,
    String? typeId,

    /// Allowed: 'hex', 'ip-address', 'ip6-prefix', 'macro', 'string', …
    String? valueType,

    /// Allowed: 'Cisco', 'Microsoft', 'Mikrotik', 'standard'
    String? vendorId,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/attribute', itemId, <String, String>{
      'name': ?name,
      'numbers': ?numbers,
      'packet-types': ?packetTypes,
      'type-id': ?typeId,
      'value-type': ?valueType,
      'vendor-id': ?vendorId,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/attribute`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/attribute', itemId);
  }

  /// Calls `POST /user-manager/attribute/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'name', 'packet-types', 'type-id', 'value-type', 'vendor-id'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/attribute/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/attribute/export` — export.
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
      '/user-manager/attribute/export',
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

  /// Calls `POST /user-manager/attribute/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/attribute/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/attribute/print` — print.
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

    /// Allowed: 'about', 'default', 'default-name', 'name', 'packet-types', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'default', 'default-name', 'name', 'packet-types', …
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
      '/user-manager/attribute/print',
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

  /// Calls `POST /user-manager/attribute/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? name,
    String? numbers,

    /// access-accept|access-challenge[,PacketTypes*]
    /// Allowed: 'access-accept', 'access-challenge'
    String? packetTypes,
    String? typeId,

    /// Allowed: 'hex', 'ip-address', 'ip6-prefix', 'macro', 'string', …
    String? valueType,

    /// Allowed: 'Cisco', 'Microsoft', 'Mikrotik', 'standard'
    String? vendorId,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/attribute/reset',
      params: <String, String>{
        'name': ?name,
        'numbers': ?numbers,
        'packet-types': ?packetTypes,
        'type-id': ?typeId,
        'value-type': ?valueType,
        'vendor-id': ?vendorId,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/database`.
class UserManagerDatabaseEndpoint {
  final MikrotikClient _client;
  const UserManagerDatabaseEndpoint(this._client);

  /// Lists all records from `/user-manager/database`.
  ///
  /// Equivalent to `GET /user-manager/database`.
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
      '/user-manager/database',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/database/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/database', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/user-manager/database/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? dbPath,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/database', itemId, <String, String>{
      'db-path': ?dbPath,
      ...extra,
    });
  }

  /// Calls `POST /user-manager/database/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'db-path'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/database/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /user-manager/database/export` — export.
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
      '/user-manager/database/export',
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

  /// Calls `POST /user-manager/database/print` — print.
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
      '/user-manager/database/print',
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

  /// Calls `POST /user-manager/database/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? dbPath,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/database/reset',
      params: <String, String>{'db-path': ?dbPath, ...extra},
    );
  }
}

/// Typed endpoints for `/user-manager/database/load`.
class UserManagerDatabaseLoadEndpoint {
  final MikrotikClient _client;
  const UserManagerDatabaseLoadEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/database/migrate-legacy-db`.
class UserManagerDatabaseMigrateLegacyDbEndpoint {
  final MikrotikClient _client;
  const UserManagerDatabaseMigrateLegacyDbEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/database/optimize-db`.
class UserManagerDatabaseOptimizeDbEndpoint {
  final MikrotikClient _client;
  const UserManagerDatabaseOptimizeDbEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/database/save`.
class UserManagerDatabaseSaveEndpoint {
  final MikrotikClient _client;
  const UserManagerDatabaseSaveEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/generate-report`.
class UserManagerGenerateReportEndpoint {
  final MikrotikClient _client;
  const UserManagerGenerateReportEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/limitation`.
class UserManagerLimitationEndpoint {
  final MikrotikClient _client;
  const UserManagerLimitationEndpoint(this._client);

  /// Lists all records from `/user-manager/limitation`.
  ///
  /// Equivalent to `GET /user-manager/limitation`.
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
      '/user-manager/limitation',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/limitation/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/limitation', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/limitation`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,
    String? downloadLimit,

    /// string value
    String? name,
    String? rateLimitBurstRx,
    String? rateLimitBurstThresholdRx,
    String? rateLimitBurstThresholdTx,

    /// time interval
    String? rateLimitBurstTimeRx,

    /// time interval
    String? rateLimitBurstTimeTx,
    String? rateLimitBurstTx,
    String? rateLimitMinRx,
    String? rateLimitMinTx,
    String? rateLimitPriority,
    String? rateLimitRx,
    String? rateLimitTx,

    /// time interval
    /// Allowed: 'daily', 'disabled', 'hourly', 'monthly', 'weekly'
    String? resetCountersInterval,
    String? resetCountersStartTime,
    String? transferLimit,
    String? uploadLimit,

    /// time interval
    String? uptimeLimit,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/limitation', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'download-limit': ?downloadLimit,
      'name': ?name,
      'rate-limit-burst-rx': ?rateLimitBurstRx,
      'rate-limit-burst-threshold-rx': ?rateLimitBurstThresholdRx,
      'rate-limit-burst-threshold-tx': ?rateLimitBurstThresholdTx,
      'rate-limit-burst-time-rx': ?rateLimitBurstTimeRx,
      'rate-limit-burst-time-tx': ?rateLimitBurstTimeTx,
      'rate-limit-burst-tx': ?rateLimitBurstTx,
      'rate-limit-min-rx': ?rateLimitMinRx,
      'rate-limit-min-tx': ?rateLimitMinTx,
      'rate-limit-priority': ?rateLimitPriority,
      'rate-limit-rx': ?rateLimitRx,
      'rate-limit-tx': ?rateLimitTx,
      'reset-counters-interval': ?resetCountersInterval,
      'reset-counters-start-time': ?resetCountersStartTime,
      'transfer-limit': ?transferLimit,
      'upload-limit': ?uploadLimit,
      'uptime-limit': ?uptimeLimit,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/limitation/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,
    String? downloadLimit,

    /// string value
    String? name,
    String? numbers,
    String? rateLimitBurstRx,
    String? rateLimitBurstThresholdRx,
    String? rateLimitBurstThresholdTx,

    /// time interval
    String? rateLimitBurstTimeRx,

    /// time interval
    String? rateLimitBurstTimeTx,
    String? rateLimitBurstTx,
    String? rateLimitMinRx,
    String? rateLimitMinTx,
    String? rateLimitPriority,
    String? rateLimitRx,
    String? rateLimitTx,

    /// time interval
    /// Allowed: 'daily', 'disabled', 'hourly', 'monthly', 'weekly'
    String? resetCountersInterval,
    String? resetCountersStartTime,
    String? transferLimit,
    String? uploadLimit,

    /// time interval
    String? uptimeLimit,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/limitation', itemId, <String, String>{
      'comment': ?comment,
      'download-limit': ?downloadLimit,
      'name': ?name,
      'numbers': ?numbers,
      'rate-limit-burst-rx': ?rateLimitBurstRx,
      'rate-limit-burst-threshold-rx': ?rateLimitBurstThresholdRx,
      'rate-limit-burst-threshold-tx': ?rateLimitBurstThresholdTx,
      'rate-limit-burst-time-rx': ?rateLimitBurstTimeRx,
      'rate-limit-burst-time-tx': ?rateLimitBurstTimeTx,
      'rate-limit-burst-tx': ?rateLimitBurstTx,
      'rate-limit-min-rx': ?rateLimitMinRx,
      'rate-limit-min-tx': ?rateLimitMinTx,
      'rate-limit-priority': ?rateLimitPriority,
      'rate-limit-rx': ?rateLimitRx,
      'rate-limit-tx': ?rateLimitTx,
      'reset-counters-interval': ?resetCountersInterval,
      'reset-counters-start-time': ?resetCountersStartTime,
      'transfer-limit': ?transferLimit,
      'upload-limit': ?uploadLimit,
      'uptime-limit': ?uptimeLimit,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/limitation`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/limitation', itemId);
  }

  /// Calls `POST /user-manager/limitation/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/limitation/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/limitation/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'download-limit', 'name', 'rate-limit-burst-rx', 'rate-limit-burst-threshold-rx', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/limitation/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/limitation/export` — export.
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
      '/user-manager/limitation/export',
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

  /// Calls `POST /user-manager/limitation/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/limitation/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/limitation/print` — print.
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

    /// Allowed: 'about', 'comment', 'download-limit', 'name', 'rate-limit-burst-rx', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'download-limit', 'name', 'rate-limit-burst-rx', …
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
      '/user-manager/limitation/print',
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

  /// Calls `POST /user-manager/limitation/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? downloadLimit,

    /// string value
    String? name,
    String? numbers,
    String? rateLimitBurstRx,
    String? rateLimitBurstThresholdRx,
    String? rateLimitBurstThresholdTx,

    /// time interval
    String? rateLimitBurstTimeRx,

    /// time interval
    String? rateLimitBurstTimeTx,
    String? rateLimitBurstTx,
    String? rateLimitMinRx,
    String? rateLimitMinTx,
    String? rateLimitPriority,
    String? rateLimitRx,
    String? rateLimitTx,

    /// time interval
    /// Allowed: 'daily', 'disabled', 'hourly', 'monthly', 'weekly'
    String? resetCountersInterval,
    String? resetCountersStartTime,
    String? transferLimit,
    String? uploadLimit,

    /// time interval
    String? uptimeLimit,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/limitation/reset',
      params: <String, String>{
        'comment': ?comment,
        'download-limit': ?downloadLimit,
        'name': ?name,
        'numbers': ?numbers,
        'rate-limit-burst-rx': ?rateLimitBurstRx,
        'rate-limit-burst-threshold-rx': ?rateLimitBurstThresholdRx,
        'rate-limit-burst-threshold-tx': ?rateLimitBurstThresholdTx,
        'rate-limit-burst-time-rx': ?rateLimitBurstTimeRx,
        'rate-limit-burst-time-tx': ?rateLimitBurstTimeTx,
        'rate-limit-burst-tx': ?rateLimitBurstTx,
        'rate-limit-min-rx': ?rateLimitMinRx,
        'rate-limit-min-tx': ?rateLimitMinTx,
        'rate-limit-priority': ?rateLimitPriority,
        'rate-limit-rx': ?rateLimitRx,
        'rate-limit-tx': ?rateLimitTx,
        'reset-counters-interval': ?resetCountersInterval,
        'reset-counters-start-time': ?resetCountersStartTime,
        'transfer-limit': ?transferLimit,
        'upload-limit': ?uploadLimit,
        'uptime-limit': ?uptimeLimit,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/payment`.
class UserManagerPaymentEndpoint {
  final MikrotikClient _client;
  const UserManagerPaymentEndpoint(this._client);

  /// Lists all records from `/user-manager/payment`.
  ///
  /// Equivalent to `GET /user-manager/payment`.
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
      '/user-manager/payment',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/payment/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/payment', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/payment`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// string value
    String? currency,

    /// Allowed: 'authorize-net', 'paypal'
    String? method,
    String? price,
    String? profile,

    /// Allowed: 'not-finished'
    String? transEnd,
    String? transStart,

    /// Allowed: 'aborted', 'approved', 'declined', 'error', 'pending', …
    String? transStatus,
    String? user,

    /// string value
    String? userMessage,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/payment', <String, String>{
      'copy-from': ?copyFrom,
      'currency': ?currency,
      'method': ?method,
      'price': ?price,
      'profile': ?profile,
      'trans-end': ?transEnd,
      'trans-start': ?transStart,
      'trans-status': ?transStatus,
      'user': ?user,
      'user-message': ?userMessage,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/payment/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? currency,

    /// Allowed: 'authorize-net', 'paypal'
    String? method,
    String? numbers,
    String? price,
    String? profile,

    /// Allowed: 'not-finished'
    String? transEnd,
    String? transStart,

    /// Allowed: 'aborted', 'approved', 'declined', 'error', 'pending', …
    String? transStatus,
    String? user,

    /// string value
    String? userMessage,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/payment', itemId, <String, String>{
      'currency': ?currency,
      'method': ?method,
      'numbers': ?numbers,
      'price': ?price,
      'profile': ?profile,
      'trans-end': ?transEnd,
      'trans-start': ?transStart,
      'trans-status': ?transStatus,
      'user': ?user,
      'user-message': ?userMessage,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/payment`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/payment', itemId);
  }

  /// Calls `POST /user-manager/payment/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'currency', 'method', 'price', 'profile', 'trans-end', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/payment/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/payment/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/payment/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/payment/print` — print.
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

    /// Allowed: 'about', 'currency', 'method', 'price', 'profile', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'currency', 'method', 'price', 'profile', …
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
      '/user-manager/payment/print',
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

  /// Calls `POST /user-manager/payment/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? currency,

    /// Allowed: 'authorize-net', 'paypal'
    String? method,
    String? numbers,
    String? price,
    String? profile,

    /// Allowed: 'not-finished'
    String? transEnd,
    String? transStart,

    /// Allowed: 'aborted', 'approved', 'declined', 'error', 'pending', …
    String? transStatus,
    String? user,

    /// string value
    String? userMessage,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/payment/reset',
      params: <String, String>{
        'currency': ?currency,
        'method': ?method,
        'numbers': ?numbers,
        'price': ?price,
        'profile': ?profile,
        'trans-end': ?transEnd,
        'trans-start': ?transStart,
        'trans-status': ?transStatus,
        'user': ?user,
        'user-message': ?userMessage,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/profile`.
class UserManagerProfileEndpoint {
  final MikrotikClient _client;
  const UserManagerProfileEndpoint(this._client);

  /// Lists all records from `/user-manager/profile`.
  ///
  /// Equivalent to `GET /user-manager/profile`.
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
      '/user-manager/profile',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/profile/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/profile', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/profile`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,

    /// string value
    String? nameForUsers,

    /// Allowed: 'off', 'unlimited'
    String? overrideSharedUsers,
    String? price,

    /// Allowed: 'assigned', 'first-auth'
    String? startsWhen,

    /// time interval
    /// Allowed: 'unlimited'
    String? validity,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/profile', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      'name-for-users': ?nameForUsers,
      'override-shared-users': ?overrideSharedUsers,
      'price': ?price,
      'starts-when': ?startsWhen,
      'validity': ?validity,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/profile/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,

    /// string value
    String? nameForUsers,
    String? numbers,

    /// Allowed: 'off', 'unlimited'
    String? overrideSharedUsers,
    String? price,

    /// Allowed: 'assigned', 'first-auth'
    String? startsWhen,

    /// time interval
    /// Allowed: 'unlimited'
    String? validity,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/profile', itemId, <String, String>{
      'comment': ?comment,
      'name': ?name,
      'name-for-users': ?nameForUsers,
      'numbers': ?numbers,
      'override-shared-users': ?overrideSharedUsers,
      'price': ?price,
      'starts-when': ?startsWhen,
      'validity': ?validity,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/profile`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/profile', itemId);
  }

  /// Calls `POST /user-manager/profile/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/profile/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name', 'name-for-users', 'override-shared-users', 'price', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/profile/export` — export.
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
      '/user-manager/profile/export',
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

  /// Calls `POST /user-manager/profile/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/profile/print` — print.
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

    /// Allowed: 'about', 'comment', 'name', 'name-for-users', 'override-shared-users', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name', 'name-for-users', 'override-shared-users', …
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
      '/user-manager/profile/print',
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

  /// Calls `POST /user-manager/profile/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,

    /// string value
    String? nameForUsers,
    String? numbers,

    /// Allowed: 'off', 'unlimited'
    String? overrideSharedUsers,
    String? price,

    /// Allowed: 'assigned', 'first-auth'
    String? startsWhen,

    /// time interval
    /// Allowed: 'unlimited'
    String? validity,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'name-for-users': ?nameForUsers,
        'numbers': ?numbers,
        'override-shared-users': ?overrideSharedUsers,
        'price': ?price,
        'starts-when': ?startsWhen,
        'validity': ?validity,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/profile-limitation`.
class UserManagerProfileLimitationEndpoint {
  final MikrotikClient _client;
  const UserManagerProfileLimitationEndpoint(this._client);

  /// Lists all records from `/user-manager/profile-limitation`.
  ///
  /// Equivalent to `GET /user-manager/profile-limitation`.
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
      '/user-manager/profile-limitation',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/profile-limitation/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/user-manager/profile-limitation',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/user-manager/profile-limitation`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// time interval
    String? fromTime,
    String? limitation,
    String? profile,

    /// time interval
    String? tillTime,

    /// sunday|monday|tuesday|wednesday|thursday|friday|saturday[,Weekdays*]
    /// Allowed: 'sunday', 'monday', 'tuesday', 'wednesday', 'thursday', …
    String? weekdays,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/profile-limitation', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'from-time': ?fromTime,
      'limitation': ?limitation,
      'profile': ?profile,
      'till-time': ?tillTime,
      'weekdays': ?weekdays,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/profile-limitation/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// time interval
    String? fromTime,
    String? limitation,
    String? numbers,
    String? profile,

    /// time interval
    String? tillTime,

    /// sunday|monday|tuesday|wednesday|thursday|friday|saturday[,Weekdays*]
    /// Allowed: 'sunday', 'monday', 'tuesday', 'wednesday', 'thursday', …
    String? weekdays,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/user-manager/profile-limitation', itemId, <String, String>{
          'comment': ?comment,
          'from-time': ?fromTime,
          'limitation': ?limitation,
          'numbers': ?numbers,
          'profile': ?profile,
          'till-time': ?tillTime,
          'weekdays': ?weekdays,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/user-manager/profile-limitation`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/profile-limitation', itemId);
  }

  /// Calls `POST /user-manager/profile-limitation/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile-limitation/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/profile-limitation/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'from-time', 'limitation', 'profile', 'till-time', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile-limitation/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/profile-limitation/export` — export.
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
      '/user-manager/profile-limitation/export',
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

  /// Calls `POST /user-manager/profile-limitation/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile-limitation/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/profile-limitation/print` — print.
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

    /// Allowed: 'about', 'comment', 'from-time', 'limitation', 'profile', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'from-time', 'limitation', 'profile', …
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
      '/user-manager/profile-limitation/print',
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

  /// Calls `POST /user-manager/profile-limitation/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// time interval
    String? fromTime,
    String? limitation,
    String? numbers,
    String? profile,

    /// time interval
    String? tillTime,

    /// sunday|monday|tuesday|wednesday|thursday|friday|saturday[,Weekdays*]
    /// Allowed: 'sunday', 'monday', 'tuesday', 'wednesday', 'thursday', …
    String? weekdays,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/profile-limitation/reset',
      params: <String, String>{
        'comment': ?comment,
        'from-time': ?fromTime,
        'limitation': ?limitation,
        'numbers': ?numbers,
        'profile': ?profile,
        'till-time': ?tillTime,
        'weekdays': ?weekdays,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/router`.
class UserManagerRouterEndpoint {
  final MikrotikClient _client;
  const UserManagerRouterEndpoint(this._client);

  /// Lists all records from `/user-manager/router`.
  ///
  /// Equivalent to `GET /user-manager/router`.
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
    return _client.print('/user-manager/router', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user-manager/router/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/router', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/router`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? address,
    String? coaPort,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? name,

    /// Allowed: 'radsec', 'udp'
    String? protocol,

    /// string value
    String? sharedSecret,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/router', <String, String>{
      'address': ?address,
      'coa-port': ?coaPort,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'name': ?name,
      'protocol': ?protocol,
      'shared-secret': ?sharedSecret,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/router/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? address,
    String? coaPort,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'radsec', 'udp'
    String? protocol,

    /// string value
    String? sharedSecret,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/router', itemId, <String, String>{
      'address': ?address,
      'coa-port': ?coaPort,
      'comment': ?comment,
      'disabled': ?disabled,
      'name': ?name,
      'numbers': ?numbers,
      'protocol': ?protocol,
      'shared-secret': ?sharedSecret,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/router`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/router', itemId);
  }

  /// Calls `POST /user-manager/router/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/router/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/router/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/router/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /user-manager/router/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'coa-port', 'comment', 'name', 'protocol', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/router/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/router/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/router/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /user-manager/router/export` — export.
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
      '/user-manager/router/export',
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

  /// Calls `POST /user-manager/router/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/router/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/router/monitor` — monitor.
  Future<RosResponse> monitor({
    String? append,
    String? asValue,
    String? do$,

    /// time interval
    String? duration,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? numbers,
    String? once,

    /// Allowed: 'access-failures', 'access-requests', 'accounting-failures', 'accounting-requests', 'broken-requests', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/router/monitor',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interval': ?interval,
        'numbers': ?numbers,
        'once': ?once,
        'proplist': ?proplist,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/router/print` — print.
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

    /// Allowed: 'about', 'address', 'coa-port', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'coa-port', 'comment', 'disabled', …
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
      '/user-manager/router/print',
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

  /// Calls `POST /user-manager/router/reset` — reset.
  Future<RosResponse> reset({
    String? address,
    String? coaPort,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'radsec', 'udp'
    String? protocol,

    /// string value
    String? sharedSecret,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/router/reset',
      params: <String, String>{
        'address': ?address,
        'coa-port': ?coaPort,
        'comment': ?comment,
        'disabled': ?disabled,
        'name': ?name,
        'numbers': ?numbers,
        'protocol': ?protocol,
        'shared-secret': ?sharedSecret,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/router/reset-counters`.
class UserManagerRouterResetCountersEndpoint {
  final MikrotikClient _client;
  const UserManagerRouterResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/session`.
class UserManagerSessionEndpoint {
  final MikrotikClient _client;
  const UserManagerSessionEndpoint(this._client);

  /// Lists all records from `/user-manager/session`.
  ///
  /// Equivalent to `GET /user-manager/session`.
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
      '/user-manager/session',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/session/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/session', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/session`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/session', <String, String>{
      'copy-from': ?copyFrom,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/session`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/session', itemId);
  }

  /// Calls `POST /user-manager/session/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/session/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/session/print` — print.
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

    /// Allowed: 'about', 'acct-multi-session-id', 'acct-session-id', 'active', 'calling-station-id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'acct-multi-session-id', 'acct-session-id', 'active', 'calling-station-id', …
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
      '/user-manager/session/print',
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

/// Typed endpoints for `/user-manager/session/close-session`.
class UserManagerSessionCloseSessionEndpoint {
  final MikrotikClient _client;
  const UserManagerSessionCloseSessionEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/user`.
///
/// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
class UserManagerUserEndpoint {
  final MikrotikClient _client;
  const UserManagerUserEndpoint(this._client);

  /// Lists all records from `/user-manager/user`.
  ///
  /// Equivalent to `GET /user-manager/user`.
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
    return _client.print('/user-manager/user', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/user-manager/user/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/user', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/user`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'Acct-Interim-Interval', 'Delegated-IPv6-Prefix', 'Framed-IP-Address', 'Framed-IP-Netmask', 'Framed-IPv6-Address', …
    String? attributes,

    /// Allowed: 'bind'
    String? callerId,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the group the user belongs to
    /// Allowed: 'default', 'default-anonymous'
    String? group,

    /// The name of the user group (string value)
    String? name,

    /// string value
    String? otpSecret,

    /// User password. If not specified, it is left blank (hit [Enter] when logging in). It conforms to standard Unix characteristics of passwords and may contain letters, digits, "*" and "_" symbols. (string value)
    String? password,

    /// Allowed: 'unlimited'
    String? sharedUsers,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/user', <String, String>{
      'attributes': ?attributes,
      'caller-id': ?callerId,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'group': ?group,
      'name': ?name,
      'otp-secret': ?otpSecret,
      'password': ?password,
      'shared-users': ?sharedUsers,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/user/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'Acct-Interim-Interval', 'Delegated-IPv6-Prefix', 'Framed-IP-Address', 'Framed-IP-Netmask', 'Framed-IPv6-Address', …
    String? attributes,

    /// Allowed: 'bind'
    String? callerId,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the group the user belongs to
    /// Allowed: 'default', 'default-anonymous'
    String? group,

    /// The name of the user group (string value)
    String? name,
    String? numbers,

    /// string value
    String? otpSecret,

    /// User password. If not specified, it is left blank (hit [Enter] when logging in). It conforms to standard Unix characteristics of passwords and may contain letters, digits, "*" and "_" symbols. (string value)
    String? password,

    /// Allowed: 'unlimited'
    String? sharedUsers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/user', itemId, <String, String>{
      'attributes': ?attributes,
      'caller-id': ?callerId,
      'comment': ?comment,
      'disabled': ?disabled,
      'group': ?group,
      'name': ?name,
      'numbers': ?numbers,
      'otp-secret': ?otpSecret,
      'password': ?password,
      'shared-users': ?sharedUsers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/user`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/user', itemId);
  }

  /// Calls `POST /user-manager/user/comment` — comment.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/user/disable` — disable.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /user-manager/user/edit` — edit.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'attributes', 'caller-id', 'comment', 'group', 'name', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/user/enable` — enable.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /user-manager/user/export` — export.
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
      '/user-manager/user/export',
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

  /// Calls `POST /user-manager/user/find` — find.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/user/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> monitor({
    String? append,
    String? asValue,
    String? do$,

    /// time interval
    String? duration,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? numbers,
    String? once,

    /// Allowed: 'active-sessions', 'active-sub-sessions', 'actual-profile', 'attributes-details', 'total-download', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/monitor',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interval': ?interval,
        'numbers': ?numbers,
        'once': ?once,
        'proplist': ?proplist,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/user/print` — print.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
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

    /// Allowed: 'about', 'attributes', 'caller-id', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'attributes', 'caller-id', 'comment', 'disabled', …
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
      '/user-manager/user/print',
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

  /// Calls `POST /user-manager/user/reset` — reset.
  ///
  /// See: [RouterOS Manual — User](https://help.mikrotik.com/docs/spaces/ROS/pages/8978504/User)
  Future<RosResponse> reset({
    /// Allowed: 'Acct-Interim-Interval', 'Delegated-IPv6-Prefix', 'Framed-IP-Address', 'Framed-IP-Netmask', 'Framed-IPv6-Address', …
    String? attributes,

    /// Allowed: 'bind'
    String? callerId,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the group the user belongs to
    /// Allowed: 'default', 'default-anonymous'
    String? group,

    /// The name of the user group (string value)
    String? name,
    String? numbers,

    /// string value
    String? otpSecret,

    /// User password. If not specified, it is left blank (hit [Enter] when logging in). It conforms to standard Unix characteristics of passwords and may contain letters, digits, "*" and "_" symbols. (string value)
    String? password,

    /// Allowed: 'unlimited'
    String? sharedUsers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/reset',
      params: <String, String>{
        'attributes': ?attributes,
        'caller-id': ?callerId,
        'comment': ?comment,
        'disabled': ?disabled,
        'group': ?group,
        'name': ?name,
        'numbers': ?numbers,
        'otp-secret': ?otpSecret,
        'password': ?password,
        'shared-users': ?sharedUsers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/user-profile`.
class UserManagerUserProfileEndpoint {
  final MikrotikClient _client;
  const UserManagerUserProfileEndpoint(this._client);

  /// Lists all records from `/user-manager/user-profile`.
  ///
  /// Equivalent to `GET /user-manager/user-profile`.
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
      '/user-manager/user-profile',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/user-profile/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/user-manager/user-profile',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/user-manager/user-profile`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,
    String? profile,
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/user-profile', <String, String>{
      'copy-from': ?copyFrom,
      'profile': ?profile,
      'user': ?user,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/user-profile`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/user-profile', itemId);
  }

  /// Calls `POST /user-manager/user-profile/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'profile', 'user'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user-profile/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/user-profile/export` — export.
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
      '/user-manager/user-profile/export',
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

  /// Calls `POST /user-manager/user-profile/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user-profile/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/user-profile/print` — print.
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

    /// Allowed: 'about', 'end-time', 'profile', 'state', 'user'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'end-time', 'profile', 'state', 'user'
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
      '/user-manager/user-profile/print',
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

  /// Calls `POST /user-manager/user-profile/reset` — reset.
  Future<RosResponse> reset({
    String? numbers,
    String? profile,
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user-profile/reset',
      params: <String, String>{
        'numbers': ?numbers,
        'profile': ?profile,
        'user': ?user,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/user-manager/user-profile/activate-user-profile`.
class UserManagerUserProfileActivateUserProfileEndpoint {
  final MikrotikClient _client;
  const UserManagerUserProfileActivateUserProfileEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/user/add-batch-users`.
class UserManagerUserAddBatchUsersEndpoint {
  final MikrotikClient _client;
  const UserManagerUserAddBatchUsersEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/user/generate-voucher`.
class UserManagerUserGenerateVoucherEndpoint {
  final MikrotikClient _client;
  const UserManagerUserGenerateVoucherEndpoint(this._client);
}

/// Typed endpoints for `/user-manager/user/group`.
class UserManagerUserGroupEndpoint {
  final MikrotikClient _client;
  const UserManagerUserGroupEndpoint(this._client);

  /// Lists all records from `/user-manager/user/group`.
  ///
  /// Equivalent to `GET /user-manager/user/group`.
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
      '/user-manager/user/group',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/user-manager/user/group/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/user-manager/user/group', itemId, proplist: proplist);
  }

  /// Creates a new record at `/user-manager/user/group`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'Acct-Interim-Interval', 'Delegated-IPv6-Prefix', 'Framed-IP-Address', 'Framed-IP-Netmask', 'Framed-IPv6-Address', …
    String? attributes,

    /// string value
    String? comment,
    String? copyFrom,

    /// ttls-pap|ttls-chap|ttls-mschap1|ttls-mschap2|peap-mschap2[,InnerAuths*]
    /// Allowed: 'ttls-pap', 'ttls-chap', 'ttls-mschap1', 'ttls-mschap2', 'peap-mschap2'
    String? innerAuths,

    /// string value
    String? name,

    /// pap|chap|mschap1|mschap2|eap-tls|eap-ttls|eap-peap|eap-mschap2[,OuterAuths*]
    /// Allowed: 'pap', 'chap', 'mschap1', 'mschap2', 'eap-tls', …
    String? outerAuths,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/user-manager/user/group', <String, String>{
      'attributes': ?attributes,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'inner-auths': ?innerAuths,
      'name': ?name,
      'outer-auths': ?outerAuths,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/user-manager/user/group/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'Acct-Interim-Interval', 'Delegated-IPv6-Prefix', 'Framed-IP-Address', 'Framed-IP-Netmask', 'Framed-IPv6-Address', …
    String? attributes,

    /// string value
    String? comment,

    /// ttls-pap|ttls-chap|ttls-mschap1|ttls-mschap2|peap-mschap2[,InnerAuths*]
    /// Allowed: 'ttls-pap', 'ttls-chap', 'ttls-mschap1', 'ttls-mschap2', 'peap-mschap2'
    String? innerAuths,

    /// string value
    String? name,
    String? numbers,

    /// pap|chap|mschap1|mschap2|eap-tls|eap-ttls|eap-peap|eap-mschap2[,OuterAuths*]
    /// Allowed: 'pap', 'chap', 'mschap1', 'mschap2', 'eap-tls', …
    String? outerAuths,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/user-manager/user/group', itemId, <String, String>{
      'attributes': ?attributes,
      'comment': ?comment,
      'inner-auths': ?innerAuths,
      'name': ?name,
      'numbers': ?numbers,
      'outer-auths': ?outerAuths,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/user-manager/user/group`.
  Future<void> remove(String itemId) {
    return _client.remove('/user-manager/user/group', itemId);
  }

  /// Calls `POST /user-manager/user/group/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/group/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/user/group/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'attributes', 'comment', 'inner-auths', 'name', 'outer-auths'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/group/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /user-manager/user/group/export` — export.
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
      '/user-manager/user/group/export',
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

  /// Calls `POST /user-manager/user/group/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/group/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /user-manager/user/group/print` — print.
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

    /// Allowed: 'about', 'attributes', 'comment', 'default', 'default-name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'attributes', 'comment', 'default', 'default-name', …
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
      '/user-manager/user/group/print',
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

  /// Calls `POST /user-manager/user/group/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'Acct-Interim-Interval', 'Delegated-IPv6-Prefix', 'Framed-IP-Address', 'Framed-IP-Netmask', 'Framed-IPv6-Address', …
    String? attributes,

    /// string value
    String? comment,

    /// ttls-pap|ttls-chap|ttls-mschap1|ttls-mschap2|peap-mschap2[,InnerAuths*]
    /// Allowed: 'ttls-pap', 'ttls-chap', 'ttls-mschap1', 'ttls-mschap2', 'peap-mschap2'
    String? innerAuths,

    /// string value
    String? name,
    String? numbers,

    /// pap|chap|mschap1|mschap2|eap-tls|eap-ttls|eap-peap|eap-mschap2[,OuterAuths*]
    /// Allowed: 'pap', 'chap', 'mschap1', 'mschap2', 'eap-tls', …
    String? outerAuths,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/user-manager/user/group/reset',
      params: <String, String>{
        'attributes': ?attributes,
        'comment': ?comment,
        'inner-auths': ?innerAuths,
        'name': ?name,
        'numbers': ?numbers,
        'outer-auths': ?outerAuths,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/user-manager/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = UserManager(client);
/// ros.userManager.list();
/// ros.userManagerAdvanced.list();
/// ```
class UserManager {
  final MikrotikClient _client;
  UserManager(this._client);

  /// `/user-manager` menu endpoints.
  late final UserManagerEndpoint userManager = UserManagerEndpoint(_client);

  /// `/user-manager/advanced` menu endpoints.
  late final UserManagerAdvancedEndpoint userManagerAdvanced =
      UserManagerAdvancedEndpoint(_client);

  /// `/user-manager/attribute` menu endpoints.
  late final UserManagerAttributeEndpoint userManagerAttribute =
      UserManagerAttributeEndpoint(_client);

  /// `/user-manager/database` menu endpoints.
  late final UserManagerDatabaseEndpoint userManagerDatabase =
      UserManagerDatabaseEndpoint(_client);

  /// `/user-manager/database/load` menu endpoints.
  late final UserManagerDatabaseLoadEndpoint userManagerDatabaseLoad =
      UserManagerDatabaseLoadEndpoint(_client);

  /// `/user-manager/database/migrate-legacy-db` menu endpoints.
  late final UserManagerDatabaseMigrateLegacyDbEndpoint
  userManagerDatabaseMigrateLegacyDb =
      UserManagerDatabaseMigrateLegacyDbEndpoint(_client);

  /// `/user-manager/database/optimize-db` menu endpoints.
  late final UserManagerDatabaseOptimizeDbEndpoint
  userManagerDatabaseOptimizeDb = UserManagerDatabaseOptimizeDbEndpoint(
    _client,
  );

  /// `/user-manager/database/save` menu endpoints.
  late final UserManagerDatabaseSaveEndpoint userManagerDatabaseSave =
      UserManagerDatabaseSaveEndpoint(_client);

  /// `/user-manager/generate-report` menu endpoints.
  late final UserManagerGenerateReportEndpoint userManagerGenerateReport =
      UserManagerGenerateReportEndpoint(_client);

  /// `/user-manager/limitation` menu endpoints.
  late final UserManagerLimitationEndpoint userManagerLimitation =
      UserManagerLimitationEndpoint(_client);

  /// `/user-manager/payment` menu endpoints.
  late final UserManagerPaymentEndpoint userManagerPayment =
      UserManagerPaymentEndpoint(_client);

  /// `/user-manager/profile` menu endpoints.
  late final UserManagerProfileEndpoint userManagerProfile =
      UserManagerProfileEndpoint(_client);

  /// `/user-manager/profile-limitation` menu endpoints.
  late final UserManagerProfileLimitationEndpoint userManagerProfileLimitation =
      UserManagerProfileLimitationEndpoint(_client);

  /// `/user-manager/router` menu endpoints.
  late final UserManagerRouterEndpoint userManagerRouter =
      UserManagerRouterEndpoint(_client);

  /// `/user-manager/router/reset-counters` menu endpoints.
  late final UserManagerRouterResetCountersEndpoint
  userManagerRouterResetCounters = UserManagerRouterResetCountersEndpoint(
    _client,
  );

  /// `/user-manager/session` menu endpoints.
  late final UserManagerSessionEndpoint userManagerSession =
      UserManagerSessionEndpoint(_client);

  /// `/user-manager/session/close-session` menu endpoints.
  late final UserManagerSessionCloseSessionEndpoint
  userManagerSessionCloseSession = UserManagerSessionCloseSessionEndpoint(
    _client,
  );

  /// `/user-manager/user` menu endpoints.
  late final UserManagerUserEndpoint userManagerUser = UserManagerUserEndpoint(
    _client,
  );

  /// `/user-manager/user-profile` menu endpoints.
  late final UserManagerUserProfileEndpoint userManagerUserProfile =
      UserManagerUserProfileEndpoint(_client);

  /// `/user-manager/user-profile/activate-user-profile` menu endpoints.
  late final UserManagerUserProfileActivateUserProfileEndpoint
  userManagerUserProfileActivateUserProfile =
      UserManagerUserProfileActivateUserProfileEndpoint(_client);

  /// `/user-manager/user/add-batch-users` menu endpoints.
  late final UserManagerUserAddBatchUsersEndpoint userManagerUserAddBatchUsers =
      UserManagerUserAddBatchUsersEndpoint(_client);

  /// `/user-manager/user/generate-voucher` menu endpoints.
  late final UserManagerUserGenerateVoucherEndpoint
  userManagerUserGenerateVoucher = UserManagerUserGenerateVoucherEndpoint(
    _client,
  );

  /// `/user-manager/user/group` menu endpoints.
  late final UserManagerUserGroupEndpoint userManagerUserGroup =
      UserManagerUserGroupEndpoint(_client);
}
