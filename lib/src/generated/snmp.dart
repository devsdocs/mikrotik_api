/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : snmp
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/snmp`.
///
/// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
class SnmpEndpoint {
  final MikrotikClient _client;
  const SnmpEndpoint(this._client);

  /// Lists all records from `/snmp`.
  ///
  /// Equivalent to `GET /snmp`.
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
    return _client.print('/snmp', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/snmp/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/snmp', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/snmp/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Contact information (string value)
    String? contact,

    /// Used to disable/enable SNMP service
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// string value
    String? engineIdSuffix,

    /// Location information (string value)
    String? location,

    /// Force the router to always use the same IP source address for all of the SNMP messages (A.B.C.D    (IP address))
    String? srcAddress,

    /// Which communities configured in the community menu to use when sending out the trap.
    /// Allowed: 'public'
    String? trapCommunity,

    /// What action will generate traps:interfaces - interface changes;start-trap - SNMP server starting on the routertemp-exception - send trap when temperature reached 100c (or value configured for cpu-overtemp-temperature at /system health )
    /// Allowed: 'interfaces', 'start-trap', 'temp-exception'
    String? trapGenerators,

    /// List of interfaces that traps are going to be sent out.
    /// Allowed: 'ether1', 'lo', 'all'
    String? trapInterfaces,

    /// IP (IPv4 or IPv6) addresses of SNMP data collectors that have to receive the trap (see documentation)
    String? trapTarget,

    /// A version of SNMP protocol to use for trap
    /// Allowed: '1', '2', '3'
    String? trapVersion,

    /// Set VRF on which service is listening for incoming connections
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/snmp', itemId, <String, String>{
      'contact': ?contact,
      'enabled': ?enabled,
      'engine-id-suffix': ?engineIdSuffix,
      'location': ?location,
      'src-address': ?srcAddress,
      'trap-community': ?trapCommunity,
      'trap-generators': ?trapGenerators,
      'trap-interfaces': ?trapInterfaces,
      'trap-target': ?trapTarget,
      'trap-version': ?trapVersion,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Calls `POST /snmp/edit` — edit.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> edit({
    /// Allowed: 'contact', 'enabled', 'engine-id-suffix', 'location', 'src-address', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /snmp/export` — export.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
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
      '/snmp/export',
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

  /// Calls `POST /snmp/print` — print.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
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
      '/snmp/print',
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

  /// Calls `POST /snmp/reset` — reset.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> reset({
    /// Contact information (string value)
    String? contact,

    /// Used to disable/enable SNMP service
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// string value
    String? engineIdSuffix,

    /// Location information (string value)
    String? location,

    /// Force the router to always use the same IP source address for all of the SNMP messages (A.B.C.D    (IP address))
    String? srcAddress,

    /// Which communities configured in the community menu to use when sending out the trap.
    /// Allowed: 'public'
    String? trapCommunity,

    /// What action will generate traps:interfaces - interface changes;start-trap - SNMP server starting on the routertemp-exception - send trap when temperature reached 100c (or value configured for cpu-overtemp-temperature at /system health )
    /// Allowed: 'interfaces', 'start-trap', 'temp-exception'
    String? trapGenerators,

    /// List of interfaces that traps are going to be sent out.
    /// Allowed: 'ether1', 'lo', 'all'
    String? trapInterfaces,

    /// IP (IPv4 or IPv6) addresses of SNMP data collectors that have to receive the trap (see documentation)
    String? trapTarget,

    /// A version of SNMP protocol to use for trap
    /// Allowed: '1', '2', '3'
    String? trapVersion,

    /// Set VRF on which service is listening for incoming connections
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/reset',
      params: <String, String>{
        'contact': ?contact,
        'enabled': ?enabled,
        'engine-id-suffix': ?engineIdSuffix,
        'location': ?location,
        'src-address': ?srcAddress,
        'trap-community': ?trapCommunity,
        'trap-generators': ?trapGenerators,
        'trap-interfaces': ?trapInterfaces,
        'trap-target': ?trapTarget,
        'trap-version': ?trapVersion,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/snmp/community`.
///
/// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
class SnmpCommunityEndpoint {
  final MikrotikClient _client;
  const SnmpCommunityEndpoint(this._client);

  /// Lists all records from `/snmp/community`.
  ///
  /// Equivalent to `GET /snmp/community`.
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
    return _client.print('/snmp/community', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/snmp/community/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/snmp/community', itemId, proplist: proplist);
  }

  /// Creates a new record at `/snmp/community`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// IPv6/0..128    (IPv6 prefix)
    String? addresses,

    /// Password used to authenticate the connection to the server (SNMPv3). Password must be at least 8 characters in length. (string value)
    String? authenticationPassword,

    /// The protocol used for authentication (SNMPv3)
    /// Allowed: 'MD5', 'SHA1'
    String? authenticationProtocol,

    /// string value
    String? comment,

    /// Allowed: 'public'
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// the password used for encryption (SNMPv3). Password must be at least 8 characters in length. (string value)
    String? encryptionPassword,

    /// encryption protocol to be used to encrypt the communication (SNMPv3). AES (see rfc3826) available since v6.16.
    /// Allowed: 'AES', 'DES'
    String? encryptionProtocol,

    /// Name of the SNMP community. (string value)
    String? name,

    /// Whether read access is enabled for this community
    /// Allowed: 'no', 'yes'
    String? readAccess,

    /// Security levels:none - no encryption or authentication required (noAuthNoPriv)authorized - no encryption, but authentication is required (authNoPriv)private - both encryption and authentication are required (authPriv)
    /// Allowed: 'authorized', 'none', 'private'
    String? security,

    /// Whether write access is enabled for this community
    /// Allowed: 'no', 'yes'
    String? writeAccess,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/snmp/community', <String, String>{
      'addresses': ?addresses,
      'authentication-password': ?authenticationPassword,
      'authentication-protocol': ?authenticationProtocol,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'encryption-password': ?encryptionPassword,
      'encryption-protocol': ?encryptionProtocol,
      'name': ?name,
      'read-access': ?readAccess,
      'security': ?security,
      'write-access': ?writeAccess,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/snmp/community/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IPv6/0..128    (IPv6 prefix)
    String? addresses,

    /// Password used to authenticate the connection to the server (SNMPv3). Password must be at least 8 characters in length. (string value)
    String? authenticationPassword,

    /// The protocol used for authentication (SNMPv3)
    /// Allowed: 'MD5', 'SHA1'
    String? authenticationProtocol,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// the password used for encryption (SNMPv3). Password must be at least 8 characters in length. (string value)
    String? encryptionPassword,

    /// encryption protocol to be used to encrypt the communication (SNMPv3). AES (see rfc3826) available since v6.16.
    /// Allowed: 'AES', 'DES'
    String? encryptionProtocol,

    /// Name of the SNMP community. (string value)
    String? name,

    /// see documentation
    /// Allowed: 'public'
    String? numbers,

    /// Whether read access is enabled for this community
    /// Allowed: 'no', 'yes'
    String? readAccess,

    /// Security levels:none - no encryption or authentication required (noAuthNoPriv)authorized - no encryption, but authentication is required (authNoPriv)private - both encryption and authentication are required (authPriv)
    /// Allowed: 'authorized', 'none', 'private'
    String? security,

    /// Whether write access is enabled for this community
    /// Allowed: 'no', 'yes'
    String? writeAccess,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/snmp/community', itemId, <String, String>{
      'addresses': ?addresses,
      'authentication-password': ?authenticationPassword,
      'authentication-protocol': ?authenticationProtocol,
      'comment': ?comment,
      'disabled': ?disabled,
      'encryption-password': ?encryptionPassword,
      'encryption-protocol': ?encryptionProtocol,
      'name': ?name,
      'numbers': ?numbers,
      'read-access': ?readAccess,
      'security': ?security,
      'write-access': ?writeAccess,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/snmp/community`.
  Future<void> remove(String itemId) {
    return _client.remove('/snmp/community', itemId);
  }

  /// Calls `POST /snmp/community/comment` — comment.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// see documentation
    /// Allowed: 'public'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/community/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /snmp/community/disable` — disable.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> disable({
    /// see documentation
    /// Allowed: 'public'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/community/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /snmp/community/edit` — edit.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> edit({
    /// Allowed: 'public'
    String? number,

    /// Allowed: 'addresses', 'authentication-password', 'authentication-protocol', 'comment', 'encryption-password', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/community/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /snmp/community/enable` — enable.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> enable({
    /// see documentation
    /// Allowed: 'public'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/community/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /snmp/community/export` — export.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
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
      '/snmp/community/export',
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

  /// Calls `POST /snmp/community/find` — find.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/community/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /snmp/community/print` — print.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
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
    /// Allowed: 'public'
    String? from,

    /// Allowed: 'about', 'addresses', 'authentication-password', 'authentication-protocol', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'addresses', 'authentication-password', 'authentication-protocol', 'comment', …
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
      '/snmp/community/print',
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

  /// Calls `POST /snmp/community/reset` — reset.
  ///
  /// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
  Future<RosResponse> reset({
    /// IPv6/0..128    (IPv6 prefix)
    String? addresses,

    /// Password used to authenticate the connection to the server (SNMPv3). Password must be at least 8 characters in length. (string value)
    String? authenticationPassword,

    /// The protocol used for authentication (SNMPv3)
    /// Allowed: 'MD5', 'SHA1'
    String? authenticationProtocol,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// the password used for encryption (SNMPv3). Password must be at least 8 characters in length. (string value)
    String? encryptionPassword,

    /// encryption protocol to be used to encrypt the communication (SNMPv3). AES (see rfc3826) available since v6.16.
    /// Allowed: 'AES', 'DES'
    String? encryptionProtocol,

    /// Name of the SNMP community. (string value)
    String? name,

    /// see documentation
    /// Allowed: 'public'
    String? numbers,

    /// Whether read access is enabled for this community
    /// Allowed: 'no', 'yes'
    String? readAccess,

    /// Security levels:none - no encryption or authentication required (noAuthNoPriv)authorized - no encryption, but authentication is required (authNoPriv)private - both encryption and authentication are required (authPriv)
    /// Allowed: 'authorized', 'none', 'private'
    String? security,

    /// Whether write access is enabled for this community
    /// Allowed: 'no', 'yes'
    String? writeAccess,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/snmp/community/reset',
      params: <String, String>{
        'addresses': ?addresses,
        'authentication-password': ?authenticationPassword,
        'authentication-protocol': ?authenticationProtocol,
        'comment': ?comment,
        'disabled': ?disabled,
        'encryption-password': ?encryptionPassword,
        'encryption-protocol': ?encryptionProtocol,
        'name': ?name,
        'numbers': ?numbers,
        'read-access': ?readAccess,
        'security': ?security,
        'write-access': ?writeAccess,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/snmp/send-trap`.
class SnmpSendTrapEndpoint {
  final MikrotikClient _client;
  const SnmpSendTrapEndpoint(this._client);
}

/// Typed access to all `/snmp/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Snmp(client);
/// ros.snmp.list();
/// ros.snmpCommunity.list();
/// ```
class Snmp {
  final MikrotikClient _client;
  Snmp(this._client);

  /// `/snmp` menu endpoints.
  late final SnmpEndpoint snmp = SnmpEndpoint(_client);

  /// `/snmp/community` menu endpoints.
  late final SnmpCommunityEndpoint snmpCommunity = SnmpCommunityEndpoint(
    _client,
  );

  /// `/snmp/send-trap` menu endpoints.
  late final SnmpSendTrapEndpoint snmpSendTrap = SnmpSendTrapEndpoint(_client);
}
