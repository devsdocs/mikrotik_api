/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : radius
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/radius`.
///
/// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
class RadiusEndpoint {
  final MikrotikClient _client;
  const RadiusEndpoint(this._client);

  /// Lists all records from `/radius`.
  ///
  /// Equivalent to `GET /radius`.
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
    return _client.print('/radius', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/radius/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/radius', itemId, proplist: proplist);
  }

  /// Creates a new record at `/radius`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Whether the configuration is for the backup RADIUS server
    /// Allowed: 'no', 'yes'
    String? accountingBackup,

    /// RADIUS server port used for accounting
    String? accountingPort,

    /// IPv4 or IPv6 address of RADIUS server.The following formats are accepted:- ipv4- ipv4@vrf- ipv6- ipv6@vrf
    String? address,

    /// RADIUS server port used for authentication.
    String? authenticationPort,

    /// Value depends on Point-to-Point protocol: PPPoE - service name, PPTP - server's IP address, L2TP - server's IP address. (string value)
    String? calledId,

    /// Certificate file to use for communicating with RADIUS Server with RadSec enabled.
    /// Allowed: 'none'
    String? certificate,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Microsoft Windows domain of client passed to RADIUS servers that require domain validation. (string value)
    String? domain,
    String? placeBefore,

    /// Specifies the protocol to use when communicating with the RADIUS Server.
    /// Allowed: 'radsec', 'udp'
    String? protocol,

    /// Timeout after which the request should be resent over RadSec protocol. (10ms..1m    (time interval))
    String? radsecTimeout,

    /// Explicitly stated realm (user domain), so the users do not have to provide proper ISP domain name in the user name. (string value)
    String? realm,

    /// Specifies if Message-Authenticator attributes are required.
    /// Allowed: 'no', 'yes-for-request-resp'
    String? requireMessageAuth,

    /// The shared secret used to access the RADIUS server. (string value)
    String? secret,

    /// Router services that will use this RADIUS server:hotspot - HotSpot authentication servicelogin - router's local user authenticationppp - Point-to-Point clients authenticationwireless - wireless client authenticationdhcp - DHCP protocol client authentication (client's MAC address is sent as User-Name)ipsec - ipsec client authentificationdot1x - dot1x authentification (ppp|login|hotspot|wireless|dhcp|ipsec|dot1x[,Service*])
    /// Allowed: 'ppp', 'login', 'hotspot', 'wireless', 'dhcp', …
    String? service,

    /// Source IP/IPv6 address of the packets sent to the RADIUS server (A.B.C.D    (IP address))
    String? srcAddress,

    /// Timeout after which the request should be resent. (10ms..1m    (time interval))
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/radius', <String, String>{
      'accounting-backup': ?accountingBackup,
      'accounting-port': ?accountingPort,
      'address': ?address,
      'authentication-port': ?authenticationPort,
      'called-id': ?calledId,
      'certificate': ?certificate,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'domain': ?domain,
      'place-before': ?placeBefore,
      'protocol': ?protocol,
      'radsec-timeout': ?radsecTimeout,
      'realm': ?realm,
      'require-message-auth': ?requireMessageAuth,
      'secret': ?secret,
      'service': ?service,
      'src-address': ?srcAddress,
      'timeout': ?timeout,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/radius/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Whether the configuration is for the backup RADIUS server
    /// Allowed: 'no', 'yes'
    String? accountingBackup,

    /// RADIUS server port used for accounting
    String? accountingPort,

    /// IPv4 or IPv6 address of RADIUS server.The following formats are accepted:- ipv4- ipv4@vrf- ipv6- ipv6@vrf
    String? address,

    /// RADIUS server port used for authentication.
    String? authenticationPort,

    /// Value depends on Point-to-Point protocol: PPPoE - service name, PPTP - server's IP address, L2TP - server's IP address. (string value)
    String? calledId,

    /// Certificate file to use for communicating with RADIUS Server with RadSec enabled.
    /// Allowed: 'none'
    String? certificate,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Microsoft Windows domain of client passed to RADIUS servers that require domain validation. (string value)
    String? domain,
    String? numbers,

    /// Specifies the protocol to use when communicating with the RADIUS Server.
    /// Allowed: 'radsec', 'udp'
    String? protocol,

    /// Timeout after which the request should be resent over RadSec protocol. (10ms..1m    (time interval))
    String? radsecTimeout,

    /// Explicitly stated realm (user domain), so the users do not have to provide proper ISP domain name in the user name. (string value)
    String? realm,

    /// Specifies if Message-Authenticator attributes are required.
    /// Allowed: 'no', 'yes-for-request-resp'
    String? requireMessageAuth,

    /// The shared secret used to access the RADIUS server. (string value)
    String? secret,

    /// Router services that will use this RADIUS server:hotspot - HotSpot authentication servicelogin - router's local user authenticationppp - Point-to-Point clients authenticationwireless - wireless client authenticationdhcp - DHCP protocol client authentication (client's MAC address is sent as User-Name)ipsec - ipsec client authentificationdot1x - dot1x authentification (ppp|login|hotspot|wireless|dhcp|ipsec|dot1x[,Service*])
    /// Allowed: 'ppp', 'login', 'hotspot', 'wireless', 'dhcp', …
    String? service,

    /// Source IP/IPv6 address of the packets sent to the RADIUS server (A.B.C.D    (IP address))
    String? srcAddress,

    /// Timeout after which the request should be resent. (10ms..1m    (time interval))
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/radius', itemId, <String, String>{
      'accounting-backup': ?accountingBackup,
      'accounting-port': ?accountingPort,
      'address': ?address,
      'authentication-port': ?authenticationPort,
      'called-id': ?calledId,
      'certificate': ?certificate,
      'comment': ?comment,
      'disabled': ?disabled,
      'domain': ?domain,
      'numbers': ?numbers,
      'protocol': ?protocol,
      'radsec-timeout': ?radsecTimeout,
      'realm': ?realm,
      'require-message-auth': ?requireMessageAuth,
      'secret': ?secret,
      'service': ?service,
      'src-address': ?srcAddress,
      'timeout': ?timeout,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/radius`.
  Future<void> remove(String itemId) {
    return _client.remove('/radius', itemId);
  }

  /// Calls `POST /radius/comment` — comment.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /radius/disable` — disable.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /radius/edit` — edit.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'accounting-backup', 'accounting-port', 'address', 'authentication-port', 'called-id', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /radius/enable` — enable.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /radius/export` — export.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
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
      '/radius/export',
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

  /// Calls `POST /radius/find` — find.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /radius/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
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

    /// Allowed: 'accepts', 'bad-replies', 'last-request-rtt', 'pending', 'rejects', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/monitor',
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

  /// Calls `POST /radius/move` — move.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /radius/print` — print.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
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

    /// Allowed: 'about', 'accounting-backup', 'accounting-port', 'address', 'authentication-port', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'accounting-backup', 'accounting-port', 'address', 'authentication-port', …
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
      '/radius/print',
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

  /// Calls `POST /radius/reset` — reset.
  ///
  /// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
  Future<RosResponse> reset({
    /// Whether the configuration is for the backup RADIUS server
    /// Allowed: 'no', 'yes'
    String? accountingBackup,

    /// RADIUS server port used for accounting
    String? accountingPort,

    /// IPv4 or IPv6 address of RADIUS server.The following formats are accepted:- ipv4- ipv4@vrf- ipv6- ipv6@vrf
    String? address,

    /// RADIUS server port used for authentication.
    String? authenticationPort,

    /// Value depends on Point-to-Point protocol: PPPoE - service name, PPTP - server's IP address, L2TP - server's IP address. (string value)
    String? calledId,

    /// Certificate file to use for communicating with RADIUS Server with RadSec enabled.
    /// Allowed: 'none'
    String? certificate,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Microsoft Windows domain of client passed to RADIUS servers that require domain validation. (string value)
    String? domain,
    String? numbers,

    /// Specifies the protocol to use when communicating with the RADIUS Server.
    /// Allowed: 'radsec', 'udp'
    String? protocol,

    /// Timeout after which the request should be resent over RadSec protocol. (10ms..1m    (time interval))
    String? radsecTimeout,

    /// Explicitly stated realm (user domain), so the users do not have to provide proper ISP domain name in the user name. (string value)
    String? realm,

    /// Specifies if Message-Authenticator attributes are required.
    /// Allowed: 'no', 'yes-for-request-resp'
    String? requireMessageAuth,

    /// The shared secret used to access the RADIUS server. (string value)
    String? secret,

    /// Router services that will use this RADIUS server:hotspot - HotSpot authentication servicelogin - router's local user authenticationppp - Point-to-Point clients authenticationwireless - wireless client authenticationdhcp - DHCP protocol client authentication (client's MAC address is sent as User-Name)ipsec - ipsec client authentificationdot1x - dot1x authentification (ppp|login|hotspot|wireless|dhcp|ipsec|dot1x[,Service*])
    /// Allowed: 'ppp', 'login', 'hotspot', 'wireless', 'dhcp', …
    String? service,

    /// Source IP/IPv6 address of the packets sent to the RADIUS server (A.B.C.D    (IP address))
    String? srcAddress,

    /// Timeout after which the request should be resent. (10ms..1m    (time interval))
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/reset',
      params: <String, String>{
        'accounting-backup': ?accountingBackup,
        'accounting-port': ?accountingPort,
        'address': ?address,
        'authentication-port': ?authenticationPort,
        'called-id': ?calledId,
        'certificate': ?certificate,
        'comment': ?comment,
        'disabled': ?disabled,
        'domain': ?domain,
        'numbers': ?numbers,
        'protocol': ?protocol,
        'radsec-timeout': ?radsecTimeout,
        'realm': ?realm,
        'require-message-auth': ?requireMessageAuth,
        'secret': ?secret,
        'service': ?service,
        'src-address': ?srcAddress,
        'timeout': ?timeout,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/radius/incoming`.
class RadiusIncomingEndpoint {
  final MikrotikClient _client;
  const RadiusIncomingEndpoint(this._client);

  /// Lists all records from `/radius/incoming`.
  ///
  /// Equivalent to `GET /radius/incoming`.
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
    return _client.print('/radius/incoming', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/radius/incoming/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/radius/incoming', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/radius/incoming/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? accept,
    String? port,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/radius/incoming', itemId, <String, String>{
      'accept': ?accept,
      'port': ?port,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Calls `POST /radius/incoming/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'accept', 'port', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/incoming/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /radius/incoming/export` — export.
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
      '/radius/incoming/export',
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

  /// Calls `POST /radius/incoming/monitor` — monitor.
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

    /// Allowed: 'acks', 'bad-requests', 'naks', 'requests'
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/incoming/monitor',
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

  /// Calls `POST /radius/incoming/print` — print.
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
      '/radius/incoming/print',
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

  /// Calls `POST /radius/incoming/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? accept,
    String? port,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/radius/incoming/reset',
      params: <String, String>{
        'accept': ?accept,
        'port': ?port,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/radius/incoming/reset-counters`.
class RadiusIncomingResetCountersEndpoint {
  final MikrotikClient _client;
  const RadiusIncomingResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/radius/reset-counters`.
///
/// See: [RouterOS Manual — RADIUS](https://help.mikrotik.com/docs/spaces/ROS/pages/328097/RADIUS)
class RadiusResetCountersEndpoint {
  final MikrotikClient _client;
  const RadiusResetCountersEndpoint(this._client);
}

/// Typed access to all `/radius/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Radius(client);
/// ros.radius.list();
/// ros.radiusIncoming.list();
/// ```
class Radius {
  final MikrotikClient _client;
  Radius(this._client);

  /// `/radius` menu endpoints.
  late final RadiusEndpoint radius = RadiusEndpoint(_client);

  /// `/radius/incoming` menu endpoints.
  late final RadiusIncomingEndpoint radiusIncoming = RadiusIncomingEndpoint(
    _client,
  );

  /// `/radius/incoming/reset-counters` menu endpoints.
  late final RadiusIncomingResetCountersEndpoint radiusIncomingResetCounters =
      RadiusIncomingResetCountersEndpoint(_client);

  /// `/radius/reset-counters` menu endpoints.
  late final RadiusResetCountersEndpoint radiusResetCounters =
      RadiusResetCountersEndpoint(_client);
}
