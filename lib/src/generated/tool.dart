/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : tool
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/tool`.
class ToolEndpoint {
  final MikrotikClient _client;
  const ToolEndpoint(this._client);

  /// Calls `POST /tool/export` — export.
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
      '/tool/export',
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

/// Typed endpoints for `/tool/bandwidth-server`.
class ToolBandwidthServerEndpoint {
  final MikrotikClient _client;
  const ToolBandwidthServerEndpoint(this._client);

  /// Lists all records from `/tool/bandwidth-server`.
  ///
  /// Equivalent to `GET /tool/bandwidth-server`.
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
      '/tool/bandwidth-server',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/bandwidth-server/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/bandwidth-server', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/bandwidth-server/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? allocateUdpPortsFrom,

    /// A.B.C.D/M    (IP prefix)
    String? allowedAddresses4,

    /// IPv6/0..128    (IPv6 prefix)
    String? allowedAddresses6,

    /// Allowed: 'no', 'yes'
    String? authenticate,

    /// Allowed: 'no', 'yes'
    String? enabled,
    String? maxSessions,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/bandwidth-server', itemId, <String, String>{
      'allocate-udp-ports-from': ?allocateUdpPortsFrom,
      'allowed-addresses4': ?allowedAddresses4,
      'allowed-addresses6': ?allowedAddresses6,
      'authenticate': ?authenticate,
      'enabled': ?enabled,
      'max-sessions': ?maxSessions,
      ...extra,
    });
  }

  /// Calls `POST /tool/bandwidth-server/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'allocate-udp-ports-from', 'allowed-addresses4', 'allowed-addresses6', 'authenticate', 'enabled', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/bandwidth-server/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/bandwidth-server/export` — export.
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
      '/tool/bandwidth-server/export',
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

  /// Calls `POST /tool/bandwidth-server/print` — print.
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
      '/tool/bandwidth-server/print',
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

  /// Calls `POST /tool/bandwidth-server/reset` — reset.
  Future<RosResponse> reset({
    String? allocateUdpPortsFrom,

    /// A.B.C.D/M    (IP prefix)
    String? allowedAddresses4,

    /// IPv6/0..128    (IPv6 prefix)
    String? allowedAddresses6,

    /// Allowed: 'no', 'yes'
    String? authenticate,

    /// Allowed: 'no', 'yes'
    String? enabled,
    String? maxSessions,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/bandwidth-server/reset',
      params: <String, String>{
        'allocate-udp-ports-from': ?allocateUdpPortsFrom,
        'allowed-addresses4': ?allowedAddresses4,
        'allowed-addresses6': ?allowedAddresses6,
        'authenticate': ?authenticate,
        'enabled': ?enabled,
        'max-sessions': ?maxSessions,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/bandwidth-server/session`.
///
/// See: [RouterOS Manual — Bandwidth Test](https://help.mikrotik.com/docs/spaces/ROS/pages/7962644/Bandwidth%2BTest)
class ToolBandwidthServerSessionEndpoint {
  final MikrotikClient _client;
  const ToolBandwidthServerSessionEndpoint(this._client);

  /// Lists all records from `/tool/bandwidth-server/session`.
  ///
  /// Equivalent to `GET /tool/bandwidth-server/session`.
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
      '/tool/bandwidth-server/session',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/bandwidth-server/session/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/bandwidth-server/session',
      itemId,
      proplist: proplist,
    );
  }

  /// Removes the record with [itemId] from `/tool/bandwidth-server/session`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/bandwidth-server/session', itemId);
  }

  /// Calls `POST /tool/bandwidth-server/session/find` — find.
  ///
  /// See: [RouterOS Manual — Bandwidth Test](https://help.mikrotik.com/docs/spaces/ROS/pages/7962644/Bandwidth%2BTest)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/bandwidth-server/session/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/bandwidth-server/session/print` — print.
  ///
  /// See: [RouterOS Manual — Bandwidth Test](https://help.mikrotik.com/docs/spaces/ROS/pages/7962644/Bandwidth%2BTest)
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

    /// Allowed: 'about', 'client', 'direction', 'local-tx-speed', 'lost-packets', …
    String? groupBy,

    /// Delay between reports (in seconds) (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'client', 'direction', 'local-tx-speed', 'lost-packets', …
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
      '/tool/bandwidth-server/session/print',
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

/// Typed endpoints for `/tool/bandwidth-test`.
///
/// See: [RouterOS Manual — Bandwidth Test](https://help.mikrotik.com/docs/spaces/ROS/pages/7962644/Bandwidth%2BTest)
class ToolBandwidthTestEndpoint {
  final MikrotikClient _client;
  const ToolBandwidthTestEndpoint(this._client);
}

/// Typed endpoints for `/tool/calea`.
class ToolCaleaEndpoint {
  final MikrotikClient _client;
  const ToolCaleaEndpoint(this._client);

  /// Lists all records from `/tool/calea`.
  ///
  /// Equivalent to `GET /tool/calea`.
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
    return _client.print('/tool/calea', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/calea/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/calea', itemId, proplist: proplist);
  }

  /// Creates a new record at `/tool/calea`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'limited', 'pcap'
    String? action,
    String? caseId,

    /// string value
    String? caseName,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? fileRoot,

    /// A.B.C.D    (IP address)
    String? interceptIp,
    String? interceptPort,

    /// Allowed: 'md5', 'none', 'sha1', 'sha256'
    String? limitedFileHashMethod,

    /// time interval
    String? limitedFileStopInterval,

    /// Allowed: 'md5', 'none', 'sha1', 'sha256'
    String? pcapFileHashMethod,
    String? pcapFileStopCount,

    /// time interval
    String? pcapFileStopInterval,
    String? pcapFileStopSize,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/calea', <String, String>{
      'action': ?action,
      'case-id': ?caseId,
      'case-name': ?caseName,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'file-root': ?fileRoot,
      'intercept-ip': ?interceptIp,
      'intercept-port': ?interceptPort,
      'limited-file-hash-method': ?limitedFileHashMethod,
      'limited-file-stop-interval': ?limitedFileStopInterval,
      'pcap-file-hash-method': ?pcapFileHashMethod,
      'pcap-file-stop-count': ?pcapFileStopCount,
      'pcap-file-stop-interval': ?pcapFileStopInterval,
      'pcap-file-stop-size': ?pcapFileStopSize,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/calea/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'limited', 'pcap'
    String? action,
    String? caseId,

    /// string value
    String? caseName,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? fileRoot,

    /// A.B.C.D    (IP address)
    String? interceptIp,
    String? interceptPort,

    /// Allowed: 'md5', 'none', 'sha1', 'sha256'
    String? limitedFileHashMethod,

    /// time interval
    String? limitedFileStopInterval,
    String? numbers,

    /// Allowed: 'md5', 'none', 'sha1', 'sha256'
    String? pcapFileHashMethod,
    String? pcapFileStopCount,

    /// time interval
    String? pcapFileStopInterval,
    String? pcapFileStopSize,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/calea', itemId, <String, String>{
      'action': ?action,
      'case-id': ?caseId,
      'case-name': ?caseName,
      'comment': ?comment,
      'disabled': ?disabled,
      'file-root': ?fileRoot,
      'intercept-ip': ?interceptIp,
      'intercept-port': ?interceptPort,
      'limited-file-hash-method': ?limitedFileHashMethod,
      'limited-file-stop-interval': ?limitedFileStopInterval,
      'numbers': ?numbers,
      'pcap-file-hash-method': ?pcapFileHashMethod,
      'pcap-file-stop-count': ?pcapFileStopCount,
      'pcap-file-stop-interval': ?pcapFileStopInterval,
      'pcap-file-stop-size': ?pcapFileStopSize,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/calea`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/calea', itemId);
  }

  /// Calls `POST /tool/calea/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/calea/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/calea/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/calea/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/calea/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'case-id', 'case-name', 'comment', 'file-root', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/calea/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/calea/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/calea/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/calea/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/calea/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/calea/print` — print.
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

    /// Allowed: 'about', 'access-session-id', 'action', 'bytes', 'case-id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'access-session-id', 'action', 'bytes', 'case-id', …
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
      '/tool/calea/print',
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

  /// Calls `POST /tool/calea/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'limited', 'pcap'
    String? action,
    String? caseId,

    /// string value
    String? caseName,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? fileRoot,

    /// A.B.C.D    (IP address)
    String? interceptIp,
    String? interceptPort,

    /// Allowed: 'md5', 'none', 'sha1', 'sha256'
    String? limitedFileHashMethod,

    /// time interval
    String? limitedFileStopInterval,
    String? numbers,

    /// Allowed: 'md5', 'none', 'sha1', 'sha256'
    String? pcapFileHashMethod,
    String? pcapFileStopCount,

    /// time interval
    String? pcapFileStopInterval,
    String? pcapFileStopSize,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/calea/reset',
      params: <String, String>{
        'action': ?action,
        'case-id': ?caseId,
        'case-name': ?caseName,
        'comment': ?comment,
        'disabled': ?disabled,
        'file-root': ?fileRoot,
        'intercept-ip': ?interceptIp,
        'intercept-port': ?interceptPort,
        'limited-file-hash-method': ?limitedFileHashMethod,
        'limited-file-stop-interval': ?limitedFileStopInterval,
        'numbers': ?numbers,
        'pcap-file-hash-method': ?pcapFileHashMethod,
        'pcap-file-stop-count': ?pcapFileStopCount,
        'pcap-file-stop-interval': ?pcapFileStopInterval,
        'pcap-file-stop-size': ?pcapFileStopSize,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/dns-update`.
///
/// See: [RouterOS Manual — DNS](https://help.mikrotik.com/docs/spaces/ROS/pages/37748767/DNS)
class ToolDnsUpdateEndpoint {
  final MikrotikClient _client;
  const ToolDnsUpdateEndpoint(this._client);
}

/// Typed endpoints for `/tool/e-mail`.
///
/// See: [RouterOS Manual — E-mail](https://help.mikrotik.com/docs/spaces/ROS/pages/24805377/E-mail)
class ToolEMailEndpoint {
  final MikrotikClient _client;
  const ToolEMailEndpoint(this._client);

  /// Lists all records from `/tool/e-mail`.
  ///
  /// Equivalent to `GET /tool/e-mail`.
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
    return _client.print('/tool/e-mail', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/e-mail/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/e-mail', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/e-mail/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Enables trust chain validation from local certificate store. yes-without-crl, validates a certificate, not performing CRL check (certificate revocation list).
    /// Allowed: 'no', 'yes', 'yes-without-crl'
    String? certificateVerification,

    /// Name or email address that will be shown as a receiver. (string value)
    String? from,

    /// Password used for authenticating to an SMTP server. (string value, max length 255)
    String? password,

    /// SMTP server's port.
    String? port,

    /// Ip or IPv6 address of SMTP server. If not specified, a value from the server's configuration is used. (see documentation)
    String? server,

    /// Whether to use TLS encryption:yes - sends STARTTLS and drops the session if TLS is not available on the serverno - do not send STARTTLSstarttls - sends STARTTLS and continue without TLS if a server responds that TLS is not available
    /// Allowed: 'no', 'starttls', 'yes'
    String? tls,

    /// The username used for authenticating to an SMTP server. (string value, max length 255)
    String? user,

    /// Set VRF on which service is creating outgoing connections.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/e-mail', itemId, <String, String>{
      'certificate-verification': ?certificateVerification,
      'from': ?from,
      'password': ?password,
      'port': ?port,
      'server': ?server,
      'tls': ?tls,
      'user': ?user,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Calls `POST /tool/e-mail/edit` — edit.
  ///
  /// See: [RouterOS Manual — E-mail](https://help.mikrotik.com/docs/spaces/ROS/pages/24805377/E-mail)
  Future<RosResponse> edit({
    /// Allowed: 'certificate-verification', 'from', 'password', 'port', 'server', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/e-mail/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/e-mail/export` — export.
  ///
  /// See: [RouterOS Manual — E-mail](https://help.mikrotik.com/docs/spaces/ROS/pages/24805377/E-mail)
  Future<RosResponse> export$({
    String? compact,

    /// List of the file names that will be attached to the mail separated by a comma.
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
      '/tool/e-mail/export',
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

  /// Calls `POST /tool/e-mail/print` — print.
  ///
  /// See: [RouterOS Manual — E-mail](https://help.mikrotik.com/docs/spaces/ROS/pages/24805377/E-mail)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// List of the file names that will be attached to the mail separated by a comma.
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? showSensitive,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/e-mail/print',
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

  /// Calls `POST /tool/e-mail/reset` — reset.
  ///
  /// See: [RouterOS Manual — E-mail](https://help.mikrotik.com/docs/spaces/ROS/pages/24805377/E-mail)
  Future<RosResponse> reset({
    /// Enables trust chain validation from local certificate store. yes-without-crl, validates a certificate, not performing CRL check (certificate revocation list).
    /// Allowed: 'no', 'yes', 'yes-without-crl'
    String? certificateVerification,

    /// Name or email address that will be shown as a receiver. (string value)
    String? from,

    /// Password used for authenticating to an SMTP server. (string value, max length 255)
    String? password,

    /// SMTP server's port.
    String? port,

    /// Ip or IPv6 address of SMTP server. If not specified, a value from the server's configuration is used. (see documentation)
    String? server,

    /// Whether to use TLS encryption:yes - sends STARTTLS and drops the session if TLS is not available on the serverno - do not send STARTTLSstarttls - sends STARTTLS and continue without TLS if a server responds that TLS is not available
    /// Allowed: 'no', 'starttls', 'yes'
    String? tls,

    /// The username used for authenticating to an SMTP server. (string value, max length 255)
    String? user,

    /// Set VRF on which service is creating outgoing connections.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/e-mail/reset',
      params: <String, String>{
        'certificate-verification': ?certificateVerification,
        'from': ?from,
        'password': ?password,
        'port': ?port,
        'server': ?server,
        'tls': ?tls,
        'user': ?user,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/e-mail/send`.
class ToolEMailSendEndpoint {
  final MikrotikClient _client;
  const ToolEMailSendEndpoint(this._client);
}

/// Typed endpoints for `/tool/fetch`.
class ToolFetchEndpoint {
  final MikrotikClient _client;
  const ToolFetchEndpoint(this._client);
}

/// Typed endpoints for `/tool/flood-ping`.
///
/// See: [RouterOS Manual — Flood Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/361168915/Flood%2BPing)
class ToolFloodPingEndpoint {
  final MikrotikClient _client;
  const ToolFloodPingEndpoint(this._client);
}

/// Typed endpoints for `/tool/graphing`.
///
/// See: [RouterOS Manual — Graphing](https://help.mikrotik.com/docs/spaces/ROS/pages/22773810/Graphing)
class ToolGraphingEndpoint {
  final MikrotikClient _client;
  const ToolGraphingEndpoint(this._client);

  /// Lists all records from `/tool/graphing`.
  ///
  /// Equivalent to `GET /tool/graphing`.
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
    return _client.print('/tool/graphing', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/graphing/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/graphing', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/graphing/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// How often graph page is refreshed
    /// Allowed: 'never'
    String? pageRefresh,

    /// How often to write collected data to system drive.
    /// Allowed: '24hours', '5min', 'hour'
    String? storeEvery,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/graphing', itemId, <String, String>{
      'page-refresh': ?pageRefresh,
      'store-every': ?storeEvery,
      ...extra,
    });
  }

  /// Calls `POST /tool/graphing/edit` — edit.
  ///
  /// See: [RouterOS Manual — Graphing](https://help.mikrotik.com/docs/spaces/ROS/pages/22773810/Graphing)
  Future<RosResponse> edit({
    /// Allowed: 'page-refresh', 'store-every'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/export` — export.
  ///
  /// See: [RouterOS Manual — Graphing](https://help.mikrotik.com/docs/spaces/ROS/pages/22773810/Graphing)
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
      '/tool/graphing/export',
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

  /// Calls `POST /tool/graphing/print` — print.
  ///
  /// See: [RouterOS Manual — Graphing](https://help.mikrotik.com/docs/spaces/ROS/pages/22773810/Graphing)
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
      '/tool/graphing/print',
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

  /// Calls `POST /tool/graphing/reset` — reset.
  ///
  /// See: [RouterOS Manual — Graphing](https://help.mikrotik.com/docs/spaces/ROS/pages/22773810/Graphing)
  Future<RosResponse> reset({
    /// How often graph page is refreshed
    /// Allowed: 'never'
    String? pageRefresh,

    /// How often to write collected data to system drive.
    /// Allowed: '24hours', '5min', 'hour'
    String? storeEvery,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/reset',
      params: <String, String>{
        'page-refresh': ?pageRefresh,
        'store-every': ?storeEvery,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/graphing/interface`.
class ToolGraphingInterfaceEndpoint {
  final MikrotikClient _client;
  const ToolGraphingInterfaceEndpoint(this._client);

  /// Lists all records from `/tool/graphing/interface`.
  ///
  /// Equivalent to `GET /tool/graphing/interface`.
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
      '/tool/graphing/interface',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/graphing/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/graphing/interface', itemId, proplist: proplist);
  }

  /// Creates a new record at `/tool/graphing/interface`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/graphing/interface', <String, String>{
      'allow-address': ?allowAddress,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'store-on-disk': ?storeOnDisk,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/graphing/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/graphing/interface', itemId, <String, String>{
      'allow-address': ?allowAddress,
      'comment': ?comment,
      'disabled': ?disabled,
      'interface': ?interface$,
      'numbers': ?numbers,
      'store-on-disk': ?storeOnDisk,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/graphing/interface`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/graphing/interface', itemId);
  }

  /// Calls `POST /tool/graphing/interface/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/interface/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/graphing/interface/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/interface/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/interface/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'allow-address', 'comment', 'interface', 'store-on-disk'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/graphing/interface/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/interface/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/interface/export` — export.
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
      '/tool/graphing/interface/export',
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

  /// Calls `POST /tool/graphing/interface/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/interface/print` — print.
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

    /// Allowed: 'about', 'allow-address', 'comment', 'disabled', 'interface', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'allow-address', 'comment', 'disabled', 'interface', …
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
      '/tool/graphing/interface/print',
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

  /// Calls `POST /tool/graphing/interface/reset` — reset.
  Future<RosResponse> reset({
    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/interface/reset',
      params: <String, String>{
        'allow-address': ?allowAddress,
        'comment': ?comment,
        'disabled': ?disabled,
        'interface': ?interface$,
        'numbers': ?numbers,
        'store-on-disk': ?storeOnDisk,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/graphing/queue`.
class ToolGraphingQueueEndpoint {
  final MikrotikClient _client;
  const ToolGraphingQueueEndpoint(this._client);

  /// Lists all records from `/tool/graphing/queue`.
  ///
  /// Equivalent to `GET /tool/graphing/queue`.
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
    return _client.print('/tool/graphing/queue', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/graphing/queue/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/graphing/queue', itemId, proplist: proplist);
  }

  /// Creates a new record at `/tool/graphing/queue`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// Allowed: 'no', 'yes'
    String? allowTarget,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'all'
    String? simpleQueue,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/graphing/queue', <String, String>{
      'allow-address': ?allowAddress,
      'allow-target': ?allowTarget,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'simple-queue': ?simpleQueue,
      'store-on-disk': ?storeOnDisk,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/graphing/queue/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// Allowed: 'no', 'yes'
    String? allowTarget,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'all'
    String? simpleQueue,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/graphing/queue', itemId, <String, String>{
      'allow-address': ?allowAddress,
      'allow-target': ?allowTarget,
      'comment': ?comment,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'simple-queue': ?simpleQueue,
      'store-on-disk': ?storeOnDisk,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/graphing/queue`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/graphing/queue', itemId);
  }

  /// Calls `POST /tool/graphing/queue/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/queue/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/graphing/queue/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/queue/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/queue/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'allow-address', 'allow-target', 'comment', 'simple-queue', 'store-on-disk'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/queue/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/graphing/queue/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/queue/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/queue/export` — export.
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
      '/tool/graphing/queue/export',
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

  /// Calls `POST /tool/graphing/queue/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/queue/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/queue/print` — print.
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

    /// Allowed: 'about', 'allow-address', 'allow-target', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'allow-address', 'allow-target', 'comment', 'disabled', …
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
      '/tool/graphing/queue/print',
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

  /// Calls `POST /tool/graphing/queue/reset` — reset.
  Future<RosResponse> reset({
    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// Allowed: 'no', 'yes'
    String? allowTarget,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'all'
    String? simpleQueue,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/queue/reset',
      params: <String, String>{
        'allow-address': ?allowAddress,
        'allow-target': ?allowTarget,
        'comment': ?comment,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'simple-queue': ?simpleQueue,
        'store-on-disk': ?storeOnDisk,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/graphing/resource`.
///
/// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
class ToolGraphingResourceEndpoint {
  final MikrotikClient _client;
  const ToolGraphingResourceEndpoint(this._client);

  /// Lists all records from `/tool/graphing/resource`.
  ///
  /// Equivalent to `GET /tool/graphing/resource`.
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
      '/tool/graphing/resource',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/graphing/resource/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/graphing/resource', itemId, proplist: proplist);
  }

  /// Creates a new record at `/tool/graphing/resource`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/graphing/resource', <String, String>{
      'allow-address': ?allowAddress,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'store-on-disk': ?storeOnDisk,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/graphing/resource/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/graphing/resource', itemId, <String, String>{
      'allow-address': ?allowAddress,
      'comment': ?comment,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'store-on-disk': ?storeOnDisk,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/graphing/resource`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/graphing/resource', itemId);
  }

  /// Calls `POST /tool/graphing/resource/comment` — comment.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/resource/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/graphing/resource/disable` — disable.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/resource/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/resource/edit` — edit.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'allow-address', 'comment', 'store-on-disk'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/resource/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/graphing/resource/enable` — enable.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/resource/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/resource/export` — export.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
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
      '/tool/graphing/resource/export',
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

  /// Calls `POST /tool/graphing/resource/find` — find.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/resource/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/graphing/resource/print` — print.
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

    /// Allowed: 'about', 'allow-address', 'comment', 'disabled', 'store-on-disk'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'allow-address', 'comment', 'disabled', 'store-on-disk'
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
      '/tool/graphing/resource/print',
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

  /// Calls `POST /tool/graphing/resource/reset` — reset.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> reset({
    /// A.B.C.D/M    (IP prefix)
    String? allowAddress,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? storeOnDisk,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/graphing/resource/reset',
      params: <String, String>{
        'allow-address': ?allowAddress,
        'comment': ?comment,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'store-on-disk': ?storeOnDisk,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/ip-scan`.
///
/// See: [RouterOS Manual — IP Scan](https://help.mikrotik.com/docs/spaces/ROS/pages/8323205/IP%2BScan)
class ToolIpScanEndpoint {
  final MikrotikClient _client;
  const ToolIpScanEndpoint(this._client);
}

/// Typed endpoints for `/tool/mac-scan`.
class ToolMacScanEndpoint {
  final MikrotikClient _client;
  const ToolMacScanEndpoint(this._client);
}

/// Typed endpoints for `/tool/mac-server`.
///
/// See: [RouterOS Manual — MAC server](https://help.mikrotik.com/docs/spaces/ROS/pages/98795539/MAC%2Bserver)
class ToolMacServerEndpoint {
  final MikrotikClient _client;
  const ToolMacServerEndpoint(this._client);

  /// Lists all records from `/tool/mac-server`.
  ///
  /// Equivalent to `GET /tool/mac-server`.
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
    return _client.print('/tool/mac-server', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/mac-server/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/mac-server', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/mac-server/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? allowedInterfaceList,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/mac-server', itemId, <String, String>{
      'allowed-interface-list': ?allowedInterfaceList,
      ...extra,
    });
  }

  /// Calls `POST /tool/mac-server/edit` — edit.
  ///
  /// See: [RouterOS Manual — MAC server](https://help.mikrotik.com/docs/spaces/ROS/pages/98795539/MAC%2Bserver)
  Future<RosResponse> edit({
    /// Allowed: 'allowed-interface-list'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/mac-server/export` — export.
  ///
  /// See: [RouterOS Manual — MAC server](https://help.mikrotik.com/docs/spaces/ROS/pages/98795539/MAC%2Bserver)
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
      '/tool/mac-server/export',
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

  /// Calls `POST /tool/mac-server/print` — print.
  ///
  /// See: [RouterOS Manual — MAC server](https://help.mikrotik.com/docs/spaces/ROS/pages/98795539/MAC%2Bserver)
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
      '/tool/mac-server/print',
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

  /// Calls `POST /tool/mac-server/reset` — reset.
  ///
  /// See: [RouterOS Manual — MAC server](https://help.mikrotik.com/docs/spaces/ROS/pages/98795539/MAC%2Bserver)
  Future<RosResponse> reset({
    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? allowedInterfaceList,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/reset',
      params: <String, String>{
        'allowed-interface-list': ?allowedInterfaceList,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/mac-server/mac-winbox`.
class ToolMacServerMacWinboxEndpoint {
  final MikrotikClient _client;
  const ToolMacServerMacWinboxEndpoint(this._client);

  /// Lists all records from `/tool/mac-server/mac-winbox`.
  ///
  /// Equivalent to `GET /tool/mac-server/mac-winbox`.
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
      '/tool/mac-server/mac-winbox',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/mac-server/mac-winbox/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/mac-server/mac-winbox',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/tool/mac-server/mac-winbox/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? allowedInterfaceList,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/mac-server/mac-winbox', itemId, <String, String>{
      'allowed-interface-list': ?allowedInterfaceList,
      ...extra,
    });
  }

  /// Calls `POST /tool/mac-server/mac-winbox/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'allowed-interface-list'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/mac-winbox/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/mac-server/mac-winbox/export` — export.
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
      '/tool/mac-server/mac-winbox/export',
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

  /// Calls `POST /tool/mac-server/mac-winbox/print` — print.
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
      '/tool/mac-server/mac-winbox/print',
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

  /// Calls `POST /tool/mac-server/mac-winbox/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? allowedInterfaceList,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/mac-winbox/reset',
      params: <String, String>{
        'allowed-interface-list': ?allowedInterfaceList,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/mac-server/ping`.
///
/// See: [RouterOS Manual — Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/8323183/Ping)
class ToolMacServerPingEndpoint {
  final MikrotikClient _client;
  const ToolMacServerPingEndpoint(this._client);

  /// Lists all records from `/tool/mac-server/ping`.
  ///
  /// Equivalent to `GET /tool/mac-server/ping`.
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
      '/tool/mac-server/ping',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/mac-server/ping/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/mac-server/ping', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/mac-server/ping/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? enabled,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/mac-server/ping', itemId, <String, String>{
      'enabled': ?enabled,
      ...extra,
    });
  }

  /// Calls `POST /tool/mac-server/ping/edit` — edit.
  ///
  /// See: [RouterOS Manual — Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/8323183/Ping)
  Future<RosResponse> edit({
    /// Allowed: 'enabled'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/ping/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/mac-server/ping/export` — export.
  ///
  /// See: [RouterOS Manual — Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/8323183/Ping)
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
      '/tool/mac-server/ping/export',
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

  /// Calls `POST /tool/mac-server/ping/print` — print.
  ///
  /// See: [RouterOS Manual — Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/8323183/Ping)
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
      '/tool/mac-server/ping/print',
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

  /// Calls `POST /tool/mac-server/ping/reset` — reset.
  ///
  /// See: [RouterOS Manual — Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/8323183/Ping)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? enabled,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/ping/reset',
      params: <String, String>{'enabled': ?enabled, ...extra},
    );
  }
}

/// Typed endpoints for `/tool/mac-server/sessions`.
class ToolMacServerSessionsEndpoint {
  final MikrotikClient _client;
  const ToolMacServerSessionsEndpoint(this._client);

  /// Lists all records from `/tool/mac-server/sessions`.
  ///
  /// Equivalent to `GET /tool/mac-server/sessions`.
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
      '/tool/mac-server/sessions',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/mac-server/sessions/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/mac-server/sessions', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/mac-server/sessions/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? srcAddress,

    /// time interval
    String? uptime,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/mac-server/sessions', itemId, <String, String>{
      'interface': ?interface$,
      'numbers': ?numbers,
      'src-address': ?srcAddress,
      'uptime': ?uptime,
      ...extra,
    });
  }

  /// Calls `POST /tool/mac-server/sessions/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'interface', 'src-address', 'uptime'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/sessions/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/mac-server/sessions/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/sessions/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/mac-server/sessions/print` — print.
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

    /// Allowed: 'about', 'interface', 'src-address', 'uptime'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'interface', 'src-address', 'uptime'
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
      '/tool/mac-server/sessions/print',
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

  /// Calls `POST /tool/mac-server/sessions/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? srcAddress,

    /// time interval
    String? uptime,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/mac-server/sessions/reset',
      params: <String, String>{
        'interface': ?interface$,
        'numbers': ?numbers,
        'src-address': ?srcAddress,
        'uptime': ?uptime,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/mac-telnet`.
class ToolMacTelnetEndpoint {
  final MikrotikClient _client;
  const ToolMacTelnetEndpoint(this._client);
}

/// Typed endpoints for `/tool/netwatch`.
///
/// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
class ToolNetwatchEndpoint {
  final MikrotikClient _client;
  const ToolNetwatchEndpoint(this._client);

  /// Lists all records from `/tool/netwatch`.
  ///
  /// Equivalent to `GET /tool/netwatch`.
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
    return _client.print('/tool/netwatch', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/netwatch/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/netwatch', itemId, proplist: proplist);
  }

  /// Creates a new record at `/tool/netwatch`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// If the ICMP "time exceeded" message should be considered a valid response
    /// Allowed: 'no', 'yes'
    String? acceptIcmpTimeExceeded,

    /// Certificate from local store that should be used for host verification.
    /// Allowed: 'none'
    String? certificate,

    /// Enables trust chain validation from local certificate store.
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// user added comment (string value)
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The DNS server that the probe should send its requests to, if not specified it will use the value from "/ip dns".
    String? dnsServer,

    /// Script to execute on the event of probe state change 'OK' --&gt; 'fail' (string value)
    String? downScript,

    /// Netwatch will not wait to finish all the packets to be processed to change probe status if it is already known that host will be considered as "down".
    /// Allowed: 'no', 'yes'
    String? earlyFailureDetection,

    /// Netwatch will not wait to finish all the packets to be processed to change probe status if it is already known that host will be considered as "up".
    /// Allowed: 'no', 'yes'
    String? earlySuccessDetection,

    /// The IP address of the server to be probed. Formats:- ipv4- ipv4@vrf- ipv6- ipv6@vrf- ipv6-linklocal%interface- domain name (for type=dns)
    /// Allowed: 'ether1', 'lo'
    String? host,
    String? httpCodes,

    /// Specifies if "Down" script should be ran if probe state change goes from `Unknown` to 'Down'. "no" means that change from 'Unknown' to 'Down' will not be ignored.Should be used with care, as first "Down" status won't be executed, and Down script will only be ran if probe goes through "Up" &gt; "Down" state.
    /// Allowed: 'no', 'yes'
    String? ignoreInitialDown,

    /// Specifies if "Up" script should be ran if probe state change goes from `Unknown` to 'Up', used to help against false positives after enabling the probe, or after a reboot. "no" means that change from Unknown to Up will not be ignored.
    /// Allowed: 'no', 'yes'
    String? ignoreInitialUp,

    /// The time interval between probe tests (1s..71w2h27m52s950ms    (time interval))
    String? interval,

    /// user added name for the Netwatch entry (string value)
    String? name,

    /// Total count of ICMP packets to send out within a single test
    String? packetCount,

    /// The time between ICMP-request packet send (20ms..71w2h27m52s950ms    (time interval))
    String? packetInterval,

    /// The total size of the IP ICMP packet
    String? packetSize,

    /// TCP port (for both tcp-conn and http-get probes)
    String? port,

    /// Record type that will be used for DNS probe.
    /// Allowed: 'A', 'AAAA', 'MX', 'NS'
    String? recordType,

    /// Source IP address which the Netwatch will try to use in order to reach the host. If address is not present, then the host will be considered as "down".
    String? srcAddress,

    /// Time to wait before starting probe (on add, enable, or system start) (0s..1h    (time interval))
    String? startDelay,

    /// Time to wait until starting Netwatch probe after system startup (0s..1h    (time interval))
    String? startupDelay,

    /// Script to execute at the end of every probe test (string value)
    String? testScript,

    /// Fail threshold for rtt-avg (round trip time-avg) (time interval)
    String? thrAvg,

    /// Fail threshold for http-resp-time (time interval)
    String? thrHttpTime,

    /// Fail threshold for rtt-jitter (time interval)
    String? thrJitter,

    /// Fail threshold for loss-count
    String? thrLossCount,

    /// Fail threshold for loss-percent
    String? thrLossPercent,

    /// Fail threshold for rtt-max (a value above thr-max is a probe fail) (time interval)
    String? thrMax,

    /// Fail threshold for rtt-stdev (time interval)
    String? thrStdev,

    /// Fail threshold for tcp-connect-time, the configuration uses microseconds, if the time unit is not specified (s/m/h), log and status pages display the same value in milliseconds. (0s..30s    (time interval))
    String? thrTcpConnTime,

    /// Max time limit to wait for a response (10ms..4w    (time interval))
    String? timeout,

    /// Manually set time to live value for ICMP packet
    String? ttl,

    /// Type of the probe:- icmp - (ping-style) series of ICMP request-response with statistics- tcp-conn - test TCP connection (3-way handshake) to a server specified by IP and port- http-get - do an HTTP Get request and test for a range of correct replies- https-get - do an HTTP Get request and test for a range of correct replies- dns - do a specified DNS query for domain name- simple - simplified ICMP probe, with fewer options than "ICMP" type, used for backward compatibility with the older Netwatch version
    /// Allowed: 'dns', 'http-get', 'https-get', 'icmp', 'simple', …
    String? type,

    /// Script to execute on the event of probe state change 'fail' --&gt; 'OK' (string value)
    String? upScript,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/netwatch', <String, String>{
      'accept-icmp-time-exceeded': ?acceptIcmpTimeExceeded,
      'certificate': ?certificate,
      'check-certificate': ?checkCertificate,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dns-server': ?dnsServer,
      'down-script': ?downScript,
      'early-failure-detection': ?earlyFailureDetection,
      'early-success-detection': ?earlySuccessDetection,
      'host': ?host,
      'http-codes': ?httpCodes,
      'ignore-initial-down': ?ignoreInitialDown,
      'ignore-initial-up': ?ignoreInitialUp,
      'interval': ?interval,
      'name': ?name,
      'packet-count': ?packetCount,
      'packet-interval': ?packetInterval,
      'packet-size': ?packetSize,
      'port': ?port,
      'record-type': ?recordType,
      'src-address': ?srcAddress,
      'start-delay': ?startDelay,
      'startup-delay': ?startupDelay,
      'test-script': ?testScript,
      'thr-avg': ?thrAvg,
      'thr-http-time': ?thrHttpTime,
      'thr-jitter': ?thrJitter,
      'thr-loss-count': ?thrLossCount,
      'thr-loss-percent': ?thrLossPercent,
      'thr-max': ?thrMax,
      'thr-stdev': ?thrStdev,
      'thr-tcp-conn-time': ?thrTcpConnTime,
      'timeout': ?timeout,
      'ttl': ?ttl,
      'type': ?type,
      'up-script': ?upScript,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/netwatch/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// If the ICMP "time exceeded" message should be considered a valid response
    /// Allowed: 'no', 'yes'
    String? acceptIcmpTimeExceeded,

    /// Certificate from local store that should be used for host verification.
    /// Allowed: 'none'
    String? certificate,

    /// Enables trust chain validation from local certificate store.
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// user added comment (string value)
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The DNS server that the probe should send its requests to, if not specified it will use the value from "/ip dns".
    String? dnsServer,

    /// Script to execute on the event of probe state change 'OK' --&gt; 'fail' (string value)
    String? downScript,

    /// Netwatch will not wait to finish all the packets to be processed to change probe status if it is already known that host will be considered as "down".
    /// Allowed: 'no', 'yes'
    String? earlyFailureDetection,

    /// Netwatch will not wait to finish all the packets to be processed to change probe status if it is already known that host will be considered as "up".
    /// Allowed: 'no', 'yes'
    String? earlySuccessDetection,

    /// The IP address of the server to be probed. Formats:- ipv4- ipv4@vrf- ipv6- ipv6@vrf- ipv6-linklocal%interface- domain name (for type=dns)
    /// Allowed: 'ether1', 'lo'
    String? host,
    String? httpCodes,

    /// Specifies if "Down" script should be ran if probe state change goes from `Unknown` to 'Down'. "no" means that change from 'Unknown' to 'Down' will not be ignored.Should be used with care, as first "Down" status won't be executed, and Down script will only be ran if probe goes through "Up" &gt; "Down" state.
    /// Allowed: 'no', 'yes'
    String? ignoreInitialDown,

    /// Specifies if "Up" script should be ran if probe state change goes from `Unknown` to 'Up', used to help against false positives after enabling the probe, or after a reboot. "no" means that change from Unknown to Up will not be ignored.
    /// Allowed: 'no', 'yes'
    String? ignoreInitialUp,

    /// The time interval between probe tests (1s..71w2h27m52s950ms    (time interval))
    String? interval,

    /// user added name for the Netwatch entry (string value)
    String? name,
    String? numbers,

    /// Total count of ICMP packets to send out within a single test
    String? packetCount,

    /// The time between ICMP-request packet send (20ms..71w2h27m52s950ms    (time interval))
    String? packetInterval,

    /// The total size of the IP ICMP packet
    String? packetSize,

    /// TCP port (for both tcp-conn and http-get probes)
    String? port,

    /// Record type that will be used for DNS probe.
    /// Allowed: 'A', 'AAAA', 'MX', 'NS'
    String? recordType,

    /// Source IP address which the Netwatch will try to use in order to reach the host. If address is not present, then the host will be considered as "down".
    String? srcAddress,

    /// Time to wait before starting probe (on add, enable, or system start) (0s..1h    (time interval))
    String? startDelay,

    /// Time to wait until starting Netwatch probe after system startup (0s..1h    (time interval))
    String? startupDelay,

    /// Script to execute at the end of every probe test (string value)
    String? testScript,

    /// Fail threshold for rtt-avg (round trip time-avg) (time interval)
    String? thrAvg,

    /// Fail threshold for http-resp-time (time interval)
    String? thrHttpTime,

    /// Fail threshold for rtt-jitter (time interval)
    String? thrJitter,

    /// Fail threshold for loss-count
    String? thrLossCount,

    /// Fail threshold for loss-percent
    String? thrLossPercent,

    /// Fail threshold for rtt-max (a value above thr-max is a probe fail) (time interval)
    String? thrMax,

    /// Fail threshold for rtt-stdev (time interval)
    String? thrStdev,

    /// Fail threshold for tcp-connect-time, the configuration uses microseconds, if the time unit is not specified (s/m/h), log and status pages display the same value in milliseconds. (0s..30s    (time interval))
    String? thrTcpConnTime,

    /// Max time limit to wait for a response (10ms..4w    (time interval))
    String? timeout,

    /// Manually set time to live value for ICMP packet
    String? ttl,

    /// Type of the probe:- icmp - (ping-style) series of ICMP request-response with statistics- tcp-conn - test TCP connection (3-way handshake) to a server specified by IP and port- http-get - do an HTTP Get request and test for a range of correct replies- https-get - do an HTTP Get request and test for a range of correct replies- dns - do a specified DNS query for domain name- simple - simplified ICMP probe, with fewer options than "ICMP" type, used for backward compatibility with the older Netwatch version
    /// Allowed: 'dns', 'http-get', 'https-get', 'icmp', 'simple', …
    String? type,

    /// Script to execute on the event of probe state change 'fail' --&gt; 'OK' (string value)
    String? upScript,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/netwatch', itemId, <String, String>{
      'accept-icmp-time-exceeded': ?acceptIcmpTimeExceeded,
      'certificate': ?certificate,
      'check-certificate': ?checkCertificate,
      'comment': ?comment,
      'disabled': ?disabled,
      'dns-server': ?dnsServer,
      'down-script': ?downScript,
      'early-failure-detection': ?earlyFailureDetection,
      'early-success-detection': ?earlySuccessDetection,
      'host': ?host,
      'http-codes': ?httpCodes,
      'ignore-initial-down': ?ignoreInitialDown,
      'ignore-initial-up': ?ignoreInitialUp,
      'interval': ?interval,
      'name': ?name,
      'numbers': ?numbers,
      'packet-count': ?packetCount,
      'packet-interval': ?packetInterval,
      'packet-size': ?packetSize,
      'port': ?port,
      'record-type': ?recordType,
      'src-address': ?srcAddress,
      'start-delay': ?startDelay,
      'startup-delay': ?startupDelay,
      'test-script': ?testScript,
      'thr-avg': ?thrAvg,
      'thr-http-time': ?thrHttpTime,
      'thr-jitter': ?thrJitter,
      'thr-loss-count': ?thrLossCount,
      'thr-loss-percent': ?thrLossPercent,
      'thr-max': ?thrMax,
      'thr-stdev': ?thrStdev,
      'thr-tcp-conn-time': ?thrTcpConnTime,
      'timeout': ?timeout,
      'ttl': ?ttl,
      'type': ?type,
      'up-script': ?upScript,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/netwatch`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/netwatch', itemId);
  }

  /// Calls `POST /tool/netwatch/comment` — comment.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
  Future<RosResponse> comment({
    /// user added comment (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/netwatch/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/netwatch/disable` — disable.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/netwatch/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/netwatch/edit` — edit.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'accept-icmp-time-exceeded', 'certificate', 'check-certificate', 'comment', 'dns-server', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/netwatch/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/netwatch/enable` — enable.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/netwatch/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/netwatch/export` — export.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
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
      '/tool/netwatch/export',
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

  /// Calls `POST /tool/netwatch/find` — find.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/netwatch/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/netwatch/print` — print.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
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

    /// Allowed: 'about', 'accept-icmp-time-exceeded', 'certificate', 'check-certificate', 'comment', …
    String? groupBy,

    /// The time interval between probe tests (00:00:00.200..    (time interval))
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'accept-icmp-time-exceeded', 'certificate', 'check-certificate', 'comment', …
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
      '/tool/netwatch/print',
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

  /// Calls `POST /tool/netwatch/reset` — reset.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
  Future<RosResponse> reset({
    /// If the ICMP "time exceeded" message should be considered a valid response
    /// Allowed: 'no', 'yes'
    String? acceptIcmpTimeExceeded,

    /// Certificate from local store that should be used for host verification.
    /// Allowed: 'none'
    String? certificate,

    /// Enables trust chain validation from local certificate store.
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// user added comment (string value)
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The DNS server that the probe should send its requests to, if not specified it will use the value from "/ip dns".
    String? dnsServer,

    /// Script to execute on the event of probe state change 'OK' --&gt; 'fail' (string value)
    String? downScript,

    /// Netwatch will not wait to finish all the packets to be processed to change probe status if it is already known that host will be considered as "down".
    /// Allowed: 'no', 'yes'
    String? earlyFailureDetection,

    /// Netwatch will not wait to finish all the packets to be processed to change probe status if it is already known that host will be considered as "up".
    /// Allowed: 'no', 'yes'
    String? earlySuccessDetection,

    /// The IP address of the server to be probed. Formats:- ipv4- ipv4@vrf- ipv6- ipv6@vrf- ipv6-linklocal%interface- domain name (for type=dns)
    /// Allowed: 'ether1', 'lo'
    String? host,
    String? httpCodes,

    /// Specifies if "Down" script should be ran if probe state change goes from `Unknown` to 'Down'. "no" means that change from 'Unknown' to 'Down' will not be ignored.Should be used with care, as first "Down" status won't be executed, and Down script will only be ran if probe goes through "Up" &gt; "Down" state.
    /// Allowed: 'no', 'yes'
    String? ignoreInitialDown,

    /// Specifies if "Up" script should be ran if probe state change goes from `Unknown` to 'Up', used to help against false positives after enabling the probe, or after a reboot. "no" means that change from Unknown to Up will not be ignored.
    /// Allowed: 'no', 'yes'
    String? ignoreInitialUp,

    /// The time interval between probe tests (1s..71w2h27m52s950ms    (time interval))
    String? interval,

    /// user added name for the Netwatch entry (string value)
    String? name,
    String? numbers,

    /// Total count of ICMP packets to send out within a single test
    String? packetCount,

    /// The time between ICMP-request packet send (20ms..71w2h27m52s950ms    (time interval))
    String? packetInterval,

    /// The total size of the IP ICMP packet
    String? packetSize,

    /// TCP port (for both tcp-conn and http-get probes)
    String? port,

    /// Record type that will be used for DNS probe.
    /// Allowed: 'A', 'AAAA', 'MX', 'NS'
    String? recordType,

    /// Source IP address which the Netwatch will try to use in order to reach the host. If address is not present, then the host will be considered as "down".
    String? srcAddress,

    /// Time to wait before starting probe (on add, enable, or system start) (0s..1h    (time interval))
    String? startDelay,

    /// Time to wait until starting Netwatch probe after system startup (0s..1h    (time interval))
    String? startupDelay,

    /// Script to execute at the end of every probe test (string value)
    String? testScript,

    /// Fail threshold for rtt-avg (round trip time-avg) (time interval)
    String? thrAvg,

    /// Fail threshold for http-resp-time (time interval)
    String? thrHttpTime,

    /// Fail threshold for rtt-jitter (time interval)
    String? thrJitter,

    /// Fail threshold for loss-count
    String? thrLossCount,

    /// Fail threshold for loss-percent
    String? thrLossPercent,

    /// Fail threshold for rtt-max (a value above thr-max is a probe fail) (time interval)
    String? thrMax,

    /// Fail threshold for rtt-stdev (time interval)
    String? thrStdev,

    /// Fail threshold for tcp-connect-time, the configuration uses microseconds, if the time unit is not specified (s/m/h), log and status pages display the same value in milliseconds. (0s..30s    (time interval))
    String? thrTcpConnTime,

    /// Max time limit to wait for a response (10ms..4w    (time interval))
    String? timeout,

    /// Manually set time to live value for ICMP packet
    String? ttl,

    /// Type of the probe:- icmp - (ping-style) series of ICMP request-response with statistics- tcp-conn - test TCP connection (3-way handshake) to a server specified by IP and port- http-get - do an HTTP Get request and test for a range of correct replies- https-get - do an HTTP Get request and test for a range of correct replies- dns - do a specified DNS query for domain name- simple - simplified ICMP probe, with fewer options than "ICMP" type, used for backward compatibility with the older Netwatch version
    /// Allowed: 'dns', 'http-get', 'https-get', 'icmp', 'simple', …
    String? type,

    /// Script to execute on the event of probe state change 'fail' --&gt; 'OK' (string value)
    String? upScript,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/netwatch/reset',
      params: <String, String>{
        'accept-icmp-time-exceeded': ?acceptIcmpTimeExceeded,
        'certificate': ?certificate,
        'check-certificate': ?checkCertificate,
        'comment': ?comment,
        'disabled': ?disabled,
        'dns-server': ?dnsServer,
        'down-script': ?downScript,
        'early-failure-detection': ?earlyFailureDetection,
        'early-success-detection': ?earlySuccessDetection,
        'host': ?host,
        'http-codes': ?httpCodes,
        'ignore-initial-down': ?ignoreInitialDown,
        'ignore-initial-up': ?ignoreInitialUp,
        'interval': ?interval,
        'name': ?name,
        'numbers': ?numbers,
        'packet-count': ?packetCount,
        'packet-interval': ?packetInterval,
        'packet-size': ?packetSize,
        'port': ?port,
        'record-type': ?recordType,
        'src-address': ?srcAddress,
        'start-delay': ?startDelay,
        'startup-delay': ?startupDelay,
        'test-script': ?testScript,
        'thr-avg': ?thrAvg,
        'thr-http-time': ?thrHttpTime,
        'thr-jitter': ?thrJitter,
        'thr-loss-count': ?thrLossCount,
        'thr-loss-percent': ?thrLossPercent,
        'thr-max': ?thrMax,
        'thr-stdev': ?thrStdev,
        'thr-tcp-conn-time': ?thrTcpConnTime,
        'timeout': ?timeout,
        'ttl': ?ttl,
        'type': ?type,
        'up-script': ?upScript,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/netwatch/unset` — unset.
  ///
  /// See: [RouterOS Manual — Netwatch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323208/Netwatch)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'accept-icmp-time-exceeded', 'certificate', 'check-certificate', 'dns-server', 'down-script', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/netwatch/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/ping`.
///
/// See: [RouterOS Manual — Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/8323183/Ping)
class ToolPingEndpoint {
  final MikrotikClient _client;
  const ToolPingEndpoint(this._client);
}

/// Typed endpoints for `/tool/ping-speed`.
class ToolPingSpeedEndpoint {
  final MikrotikClient _client;
  const ToolPingSpeedEndpoint(this._client);
}

/// Typed endpoints for `/tool/profile`.
class ToolProfileEndpoint {
  final MikrotikClient _client;
  const ToolProfileEndpoint(this._client);
}

/// Typed endpoints for `/tool/recursive-print`.
class ToolRecursivePrintEndpoint {
  final MikrotikClient _client;
  const ToolRecursivePrintEndpoint(this._client);
}

/// Typed endpoints for `/tool/romon`.
///
/// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
class ToolRomonEndpoint {
  final MikrotikClient _client;
  const ToolRomonEndpoint(this._client);

  /// Lists all records from `/tool/romon`.
  ///
  /// Equivalent to `GET /tool/romon`.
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
    return _client.print('/tool/romon', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/romon/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/romon', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/romon/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Disable or enable RoMON feature.
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// MAC address to use as ID of this router. (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? id,

    /// List of global secrets used for RoMON message hashing. (string value)
    String? secrets,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/romon', itemId, <String, String>{
      'enabled': ?enabled,
      'id': ?id,
      'secrets': ?secrets,
      ...extra,
    });
  }

  /// Calls `POST /tool/romon/edit` — edit.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> edit({
    /// Allowed: 'enabled', 'id', 'secrets'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/romon/export` — export.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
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
      '/tool/romon/export',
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

  /// Calls `POST /tool/romon/print` — print.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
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
      '/tool/romon/print',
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

  /// Calls `POST /tool/romon/reset` — reset.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> reset({
    /// Disable or enable RoMON feature.
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// MAC address to use as ID of this router. (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? id,

    /// List of global secrets used for RoMON message hashing. (string value)
    String? secrets,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/reset',
      params: <String, String>{
        'enabled': ?enabled,
        'id': ?id,
        'secrets': ?secrets,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/romon/discover`.
class ToolRomonDiscoverEndpoint {
  final MikrotikClient _client;
  const ToolRomonDiscoverEndpoint(this._client);
}

/// Typed endpoints for `/tool/romon/ping`.
///
/// See: [RouterOS Manual — Ping](https://help.mikrotik.com/docs/spaces/ROS/pages/8323183/Ping)
class ToolRomonPingEndpoint {
  final MikrotikClient _client;
  const ToolRomonPingEndpoint(this._client);
}

/// Typed endpoints for `/tool/romon/port`.
///
/// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
class ToolRomonPortEndpoint {
  final MikrotikClient _client;
  const ToolRomonPortEndpoint(this._client);

  /// Lists all records from `/tool/romon/port`.
  ///
  /// Equivalent to `GET /tool/romon/port`.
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
    return _client.print('/tool/romon/port', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/romon/port/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/romon/port', itemId, proplist: proplist);
  }

  /// Creates a new record at `/tool/romon/port`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Short description of the entry. (string value)
    String? comment,
    String? copyFrom,

    /// Changes the port's cost.
    String? cost,

    /// Changes whether the entry is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbid,

    /// Interface name or interface-list used for RoMON.
    /// Allowed: 'ether1', 'all', 'dynamic', 'none', 'static'
    String? interface$,

    /// List of global secrets used for RoMON message hashing. (string value)
    String? secrets,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/romon/port', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'cost': ?cost,
      'disabled': ?disabled,
      'forbid': ?forbid,
      'interface': ?interface$,
      'secrets': ?secrets,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/romon/port/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Short description of the entry. (string value)
    String? comment,

    /// Changes the port's cost.
    String? cost,

    /// Changes whether the entry is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbid,

    /// Interface name or interface-list used for RoMON.
    /// Allowed: 'ether1', 'all', 'dynamic', 'none', 'static'
    String? interface$,
    String? numbers,

    /// List of global secrets used for RoMON message hashing. (string value)
    String? secrets,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/romon/port', itemId, <String, String>{
      'comment': ?comment,
      'cost': ?cost,
      'disabled': ?disabled,
      'forbid': ?forbid,
      'interface': ?interface$,
      'numbers': ?numbers,
      'secrets': ?secrets,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/romon/port`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/romon/port', itemId);
  }

  /// Calls `POST /tool/romon/port/comment` — comment.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> comment({
    /// Short description of the entry. (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/port/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/romon/port/disable` — disable.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/port/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/romon/port/edit` — edit.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'cost', 'forbid', 'interface', 'secrets'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/port/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/romon/port/enable` — enable.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/port/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/romon/port/export` — export.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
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
      '/tool/romon/port/export',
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

  /// Calls `POST /tool/romon/port/find` — find.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/port/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/romon/port/print` — print.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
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

    /// Allowed: 'about', 'comment', 'cost', 'default', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'cost', 'default', 'disabled', …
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
      '/tool/romon/port/print',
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

  /// Calls `POST /tool/romon/port/reset` — reset.
  ///
  /// See: [RouterOS Manual — RoMON](https://help.mikrotik.com/docs/spaces/ROS/pages/8978569/RoMON)
  Future<RosResponse> reset({
    /// Short description of the entry. (string value)
    String? comment,

    /// Changes the port's cost.
    String? cost,

    /// Changes whether the entry is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? forbid,

    /// Interface name or interface-list used for RoMON.
    /// Allowed: 'ether1', 'all', 'dynamic', 'none', 'static'
    String? interface$,
    String? numbers,

    /// List of global secrets used for RoMON message hashing. (string value)
    String? secrets,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/romon/port/reset',
      params: <String, String>{
        'comment': ?comment,
        'cost': ?cost,
        'disabled': ?disabled,
        'forbid': ?forbid,
        'interface': ?interface$,
        'numbers': ?numbers,
        'secrets': ?secrets,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/romon/ssh`.
///
/// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
class ToolRomonSshEndpoint {
  final MikrotikClient _client;
  const ToolRomonSshEndpoint(this._client);
}

/// Typed endpoints for `/tool/sms`.
///
/// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
class ToolSmsEndpoint {
  final MikrotikClient _client;
  const ToolSmsEndpoint(this._client);

  /// Lists all records from `/tool/sms`.
  ///
  /// Equivalent to `GET /tool/sms`.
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
    return _client.print('/tool/sms', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/sms/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/sms', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/sms/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? allowedNumber,
    String? channel,

    /// Allowed: 'no', 'yes'
    String? polling,

    /// Allowed: 'serial0', 'none'
    String? port,

    /// Allowed: 'no', 'yes'
    String? receiveEnabled,

    /// Allowed: 'no', 'yes'
    String? removeSentSmsAfterSend,

    /// string value
    String? secret,

    /// string value
    String? simPin,

    /// Allowed: 'modem', 'sim'
    String? smsStorage,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/sms', itemId, <String, String>{
      'allowed-number': ?allowedNumber,
      'channel': ?channel,
      'polling': ?polling,
      'port': ?port,
      'receive-enabled': ?receiveEnabled,
      'remove-sent-sms-after-send': ?removeSentSmsAfterSend,
      'secret': ?secret,
      'sim-pin': ?simPin,
      'sms-storage': ?smsStorage,
      ...extra,
    });
  }

  /// Calls `POST /tool/sms/edit` — edit.
  ///
  /// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
  Future<RosResponse> edit({
    /// Allowed: 'allowed-number', 'channel', 'polling', 'port', 'receive-enabled', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sms/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/sms/export` — export.
  ///
  /// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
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
      '/tool/sms/export',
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

  /// Calls `POST /tool/sms/print` — print.
  ///
  /// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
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
      '/tool/sms/print',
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

  /// Calls `POST /tool/sms/reset` — reset.
  ///
  /// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
  Future<RosResponse> reset({
    /// string value
    String? allowedNumber,
    String? channel,

    /// Allowed: 'no', 'yes'
    String? polling,

    /// Allowed: 'serial0', 'none'
    String? port,

    /// Allowed: 'no', 'yes'
    String? receiveEnabled,

    /// Allowed: 'no', 'yes'
    String? removeSentSmsAfterSend,

    /// string value
    String? secret,

    /// string value
    String? simPin,

    /// Allowed: 'modem', 'sim'
    String? smsStorage,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sms/reset',
      params: <String, String>{
        'allowed-number': ?allowedNumber,
        'channel': ?channel,
        'polling': ?polling,
        'port': ?port,
        'receive-enabled': ?receiveEnabled,
        'remove-sent-sms-after-send': ?removeSentSmsAfterSend,
        'secret': ?secret,
        'sim-pin': ?simPin,
        'sms-storage': ?smsStorage,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/sms/inbox`.
///
/// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
class ToolSmsInboxEndpoint {
  final MikrotikClient _client;
  const ToolSmsInboxEndpoint(this._client);

  /// Lists all records from `/tool/sms/inbox`.
  ///
  /// Equivalent to `GET /tool/sms/inbox`.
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
    return _client.print('/tool/sms/inbox', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/sms/inbox/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/sms/inbox', itemId, proplist: proplist);
  }

  /// Removes the record with [itemId] from `/tool/sms/inbox`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/sms/inbox', itemId);
  }

  /// Calls `POST /tool/sms/inbox/find` — find.
  ///
  /// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sms/inbox/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/sms/inbox/print` — print.
  ///
  /// See: [RouterOS Manual — SMS](https://help.mikrotik.com/docs/spaces/ROS/pages/62390313/SMS)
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

    /// Allowed: 'about', 'message', 'pdu', 'phone', 'source', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'message', 'pdu', 'phone', 'source', …
    String? proplist,
    String? showIds,
    String? terse,

    /// The time when the message was received. It is the time sent by the operator, not the router's local time.
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sms/inbox/print',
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

/// Typed endpoints for `/tool/sms/send`.
class ToolSmsSendEndpoint {
  final MikrotikClient _client;
  const ToolSmsSendEndpoint(this._client);
}

/// Typed endpoints for `/tool/sniffer`.
///
/// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
class ToolSnifferEndpoint {
  final MikrotikClient _client;
  const ToolSnifferEndpoint(this._client);

  /// Lists all records from `/tool/sniffer`.
  ///
  /// Equivalent to `GET /tool/sniffer`.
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
    return _client.print('/tool/sniffer', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/sniffer/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/sniffer', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/sniffer/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// File size limit. Sniffer will stop when a limit is reached.
    String? fileLimit,

    /// Name of the file where sniffed packets will be saved.
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? fileName,

    /// CPU core used as a filter.
    /// Allowed: '!'
    String? filterCpu,

    /// Specifies which direction filtering will be applied.
    /// Allowed: 'any', 'rx', 'tx'
    String? filterDirection,

    /// Up to 16 IP destination addresses used as a filter.
    /// Allowed: '!'
    String? filterDstIpAddress,

    /// Up to 16 IPv6 destination addresses used as a filter.
    /// Allowed: '!'
    String? filterDstIpv6Address,

    /// Up to 16 MAC destination addresses and MAC address masks used as a filter.
    /// Allowed: '!'
    String? filterDstMacAddress,

    /// Up to 16 comma-separated destination ports used as a filter. A list of predefined port names is also available, like ssh and telnet.
    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? filterDstPort,

    /// Interface name on which sniffer will be running. all indicates that the sniffer will sniff packets on all interfaces.
    /// Allowed: 'ether1', 'lo', 'all'
    String? filterInterface,

    /// Up to 16 IP addresses used as a filter.
    /// Allowed: '!'
    String? filterIpAddress,

    /// Up to 16 comma-separated IP/IPv6 protocols used as a filter. IP protocols (instead of protocol names, protocol numbers can be used):ipsec-ah - IPsec AH protocolipsec-esp - IPsec ESP protocolddp - datagram delivery protocolegp - exterior gateway protocolggp - gateway-gateway protocolgre - general routing encapsulationhmp - host monitoring protocolidpr-cmtp - idpr control message transporticmp - internet control message protocolicmpv6 - internet control message protocol v6igmp - internet group management protocolipencap - ip encapsulated in ipipip - ip encapsulationencap - ip encapsulationiso-tp4 - iso transport protocol class 4ospf - open shortest path firstpup - parc universal packet protocolpim - protocol independent multicastrspf - radio shortest path firstrdp - reliable datagram protocolst - st datagram modetcp - transmission control protocoludp - user datagram protocolvmtp - versatile message transportvrrp - virtual router redundancy protocolxns-idp - xerox xns idpxtp - xpress transfer protocol
    /// Allowed: '!', 'dccp', 'ddp', 'egp', 'encap', …
    String? filterIpProtocol,

    /// Up to 16 IPv6 addresses used as a filter.
    /// Allowed: '!'
    String? filterIpv6Address,

    /// Up to 16 MAC addresses and MAC address masks used as a filter.
    /// Allowed: '!'
    String? filterMacAddress,

    /// Up to 16 comma separated entries used as a filter. Mac protocols (instead of protocol names, protocol number can be used):802.2 - 802.2 Frames (0x0004)arp - Address Resolution Protocol (0x0806)capsman - CAPsMAN to CAP MAC layer connection (0x88BB)dot1x - EAPoL IEEE 802.1X (0x888E)homeplug-av - HomePlug AV MME (0x88E1)ip - Internet Protocol version 4 (0x0800)ipv6 - Internet Protocol Version 6 (0x86DD)ipx - Internetwork Packet Exchange (0x8137)lacp - Link Aggregation Control Protocol (0x8809)lldp - Link Layer Discovery Protocol (0x88CC)loop-protect - Loop Protect Protocol (0x9003)macsec - MAC security IEEE 802.1AE (0x88E5)mpls-multicast - MPLS multicast (0x8848)mpls-unicast - MPLS unicast (0x8847)mvrp - Multiple VLAN Registration protocol (0x88F5)packing-compr - Encapsulated packets with compressed IP packing (0x9001)packing-simple - Encapsulated packets with simple IP packing (0x9000)pppoe - PPPoE Session Stage (0x8864)pppoe-discovery - PPPoE Discovery Stage (0x8863)rarp - Reverse Address Resolution Protocol (0x8035)romon - Router Management Overlay Network RoMON (0x88BF)service-vlan - Provider Bridging (IEEE 802.1ad) & Shortest Path Bridging IEEE 802.1aq (0x88A8)vlan - VLAN-tagged frame (IEEE 802.1Q) and Shortest Path Bridging IEEE 802.1aq with NNI compatibility (0x8100)
    /// Allowed: '!', '802.2', 'arp', 'capsman', 'dot1x', …
    String? filterMacProtocol,

    /// Changes the logic for filters with multiple entries.
    /// Allowed: 'and', 'or'
    String? filterOperatorBetweenEntries,

    /// Up to 16 comma-separated ports used as a filter. A list of predefined port names is also available, like ssh and telnet.
    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? filterPort,

    /// Filters packets of specified size or size range in bytes.
    /// Allowed: '!'
    String? filterSize,

    /// Up to 16 IP source addresses used as a filter.
    /// Allowed: '!'
    String? filterSrcIpAddress,

    /// Up to 16 IPv6 source addresses used as a filter.
    /// Allowed: '!'
    String? filterSrcIpv6Address,

    /// Up to 16 MAC source addresses and MAC address masks used as a filter.
    /// Allowed: '!'
    String? filterSrcMacAddress,

    /// Up to 16 comma-separated source ports used as a filter. A list of predefined port names is also available, like ssh and telnet.
    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? filterSrcPort,

    /// Sniffed packets that are devised for the sniffer server are ignored.
    /// Allowed: 'no', 'yes'
    String? filterStream,

    /// Up to 16 VLAN IDs used as a filter.
    /// Allowed: '!'
    String? filterVlan,
    String? maxPacketSize,

    /// Memory amount used to store sniffed data.
    String? memoryLimit,

    /// Whether to rewrite older sniffed data when the memory limit is reached.
    /// Allowed: 'no', 'yes'
    String? memoryScroll,

    /// Save in the memory only the packet's headers, not the whole packet.
    /// Allowed: 'no', 'yes'
    String? onlyHeaders,
    String? quickRows,

    /// Allowed: 'no', 'yes'
    String? quickShowFrame,

    /// Defines whether to send sniffed packets to the streaming server.
    /// Allowed: 'no', 'yes'
    String? streamingEnabled,

    /// Tazmen Sniffer Protocol (TZSP) stream receiver. (A.B.C.D    (IP address))
    String? streamingServer,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/sniffer', itemId, <String, String>{
      'file-limit': ?fileLimit,
      'file-name': ?fileName,
      'filter-cpu': ?filterCpu,
      'filter-direction': ?filterDirection,
      'filter-dst-ip-address': ?filterDstIpAddress,
      'filter-dst-ipv6-address': ?filterDstIpv6Address,
      'filter-dst-mac-address': ?filterDstMacAddress,
      'filter-dst-port': ?filterDstPort,
      'filter-interface': ?filterInterface,
      'filter-ip-address': ?filterIpAddress,
      'filter-ip-protocol': ?filterIpProtocol,
      'filter-ipv6-address': ?filterIpv6Address,
      'filter-mac-address': ?filterMacAddress,
      'filter-mac-protocol': ?filterMacProtocol,
      'filter-operator-between-entries': ?filterOperatorBetweenEntries,
      'filter-port': ?filterPort,
      'filter-size': ?filterSize,
      'filter-src-ip-address': ?filterSrcIpAddress,
      'filter-src-ipv6-address': ?filterSrcIpv6Address,
      'filter-src-mac-address': ?filterSrcMacAddress,
      'filter-src-port': ?filterSrcPort,
      'filter-stream': ?filterStream,
      'filter-vlan': ?filterVlan,
      'max-packet-size': ?maxPacketSize,
      'memory-limit': ?memoryLimit,
      'memory-scroll': ?memoryScroll,
      'only-headers': ?onlyHeaders,
      'quick-rows': ?quickRows,
      'quick-show-frame': ?quickShowFrame,
      'streaming-enabled': ?streamingEnabled,
      'streaming-server': ?streamingServer,
      ...extra,
    });
  }

  /// Calls `POST /tool/sniffer/edit` — edit.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
  Future<RosResponse> edit({
    /// Allowed: 'file-limit', 'file-name', 'filter-cpu', 'filter-direction', 'filter-dst-ip-address', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/sniffer/export` — export.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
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
      '/tool/sniffer/export',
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

  /// Calls `POST /tool/sniffer/print` — print.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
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
      '/tool/sniffer/print',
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

  /// Calls `POST /tool/sniffer/reset` — reset.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
  Future<RosResponse> reset({
    /// File size limit. Sniffer will stop when a limit is reached.
    String? fileLimit,

    /// Name of the file where sniffed packets will be saved.
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? fileName,

    /// CPU core used as a filter.
    /// Allowed: '!'
    String? filterCpu,

    /// Specifies which direction filtering will be applied.
    /// Allowed: 'any', 'rx', 'tx'
    String? filterDirection,

    /// Up to 16 IP destination addresses used as a filter.
    /// Allowed: '!'
    String? filterDstIpAddress,

    /// Up to 16 IPv6 destination addresses used as a filter.
    /// Allowed: '!'
    String? filterDstIpv6Address,

    /// Up to 16 MAC destination addresses and MAC address masks used as a filter.
    /// Allowed: '!'
    String? filterDstMacAddress,

    /// Up to 16 comma-separated destination ports used as a filter. A list of predefined port names is also available, like ssh and telnet.
    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? filterDstPort,

    /// Interface name on which sniffer will be running. all indicates that the sniffer will sniff packets on all interfaces.
    /// Allowed: 'ether1', 'lo', 'all'
    String? filterInterface,

    /// Up to 16 IP addresses used as a filter.
    /// Allowed: '!'
    String? filterIpAddress,

    /// Up to 16 comma-separated IP/IPv6 protocols used as a filter. IP protocols (instead of protocol names, protocol numbers can be used):ipsec-ah - IPsec AH protocolipsec-esp - IPsec ESP protocolddp - datagram delivery protocolegp - exterior gateway protocolggp - gateway-gateway protocolgre - general routing encapsulationhmp - host monitoring protocolidpr-cmtp - idpr control message transporticmp - internet control message protocolicmpv6 - internet control message protocol v6igmp - internet group management protocolipencap - ip encapsulated in ipipip - ip encapsulationencap - ip encapsulationiso-tp4 - iso transport protocol class 4ospf - open shortest path firstpup - parc universal packet protocolpim - protocol independent multicastrspf - radio shortest path firstrdp - reliable datagram protocolst - st datagram modetcp - transmission control protocoludp - user datagram protocolvmtp - versatile message transportvrrp - virtual router redundancy protocolxns-idp - xerox xns idpxtp - xpress transfer protocol
    /// Allowed: '!', 'dccp', 'ddp', 'egp', 'encap', …
    String? filterIpProtocol,

    /// Up to 16 IPv6 addresses used as a filter.
    /// Allowed: '!'
    String? filterIpv6Address,

    /// Up to 16 MAC addresses and MAC address masks used as a filter.
    /// Allowed: '!'
    String? filterMacAddress,

    /// Up to 16 comma separated entries used as a filter. Mac protocols (instead of protocol names, protocol number can be used):802.2 - 802.2 Frames (0x0004)arp - Address Resolution Protocol (0x0806)capsman - CAPsMAN to CAP MAC layer connection (0x88BB)dot1x - EAPoL IEEE 802.1X (0x888E)homeplug-av - HomePlug AV MME (0x88E1)ip - Internet Protocol version 4 (0x0800)ipv6 - Internet Protocol Version 6 (0x86DD)ipx - Internetwork Packet Exchange (0x8137)lacp - Link Aggregation Control Protocol (0x8809)lldp - Link Layer Discovery Protocol (0x88CC)loop-protect - Loop Protect Protocol (0x9003)macsec - MAC security IEEE 802.1AE (0x88E5)mpls-multicast - MPLS multicast (0x8848)mpls-unicast - MPLS unicast (0x8847)mvrp - Multiple VLAN Registration protocol (0x88F5)packing-compr - Encapsulated packets with compressed IP packing (0x9001)packing-simple - Encapsulated packets with simple IP packing (0x9000)pppoe - PPPoE Session Stage (0x8864)pppoe-discovery - PPPoE Discovery Stage (0x8863)rarp - Reverse Address Resolution Protocol (0x8035)romon - Router Management Overlay Network RoMON (0x88BF)service-vlan - Provider Bridging (IEEE 802.1ad) & Shortest Path Bridging IEEE 802.1aq (0x88A8)vlan - VLAN-tagged frame (IEEE 802.1Q) and Shortest Path Bridging IEEE 802.1aq with NNI compatibility (0x8100)
    /// Allowed: '!', '802.2', 'arp', 'capsman', 'dot1x', …
    String? filterMacProtocol,

    /// Changes the logic for filters with multiple entries.
    /// Allowed: 'and', 'or'
    String? filterOperatorBetweenEntries,

    /// Up to 16 comma-separated ports used as a filter. A list of predefined port names is also available, like ssh and telnet.
    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? filterPort,

    /// Filters packets of specified size or size range in bytes.
    /// Allowed: '!'
    String? filterSize,

    /// Up to 16 IP source addresses used as a filter.
    /// Allowed: '!'
    String? filterSrcIpAddress,

    /// Up to 16 IPv6 source addresses used as a filter.
    /// Allowed: '!'
    String? filterSrcIpv6Address,

    /// Up to 16 MAC source addresses and MAC address masks used as a filter.
    /// Allowed: '!'
    String? filterSrcMacAddress,

    /// Up to 16 comma-separated source ports used as a filter. A list of predefined port names is also available, like ssh and telnet.
    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? filterSrcPort,

    /// Sniffed packets that are devised for the sniffer server are ignored.
    /// Allowed: 'no', 'yes'
    String? filterStream,

    /// Up to 16 VLAN IDs used as a filter.
    /// Allowed: '!'
    String? filterVlan,
    String? maxPacketSize,

    /// Memory amount used to store sniffed data.
    String? memoryLimit,

    /// Whether to rewrite older sniffed data when the memory limit is reached.
    /// Allowed: 'no', 'yes'
    String? memoryScroll,

    /// Save in the memory only the packet's headers, not the whole packet.
    /// Allowed: 'no', 'yes'
    String? onlyHeaders,
    String? quickRows,

    /// Allowed: 'no', 'yes'
    String? quickShowFrame,

    /// Defines whether to send sniffed packets to the streaming server.
    /// Allowed: 'no', 'yes'
    String? streamingEnabled,

    /// Tazmen Sniffer Protocol (TZSP) stream receiver. (A.B.C.D    (IP address))
    String? streamingServer,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/reset',
      params: <String, String>{
        'file-limit': ?fileLimit,
        'file-name': ?fileName,
        'filter-cpu': ?filterCpu,
        'filter-direction': ?filterDirection,
        'filter-dst-ip-address': ?filterDstIpAddress,
        'filter-dst-ipv6-address': ?filterDstIpv6Address,
        'filter-dst-mac-address': ?filterDstMacAddress,
        'filter-dst-port': ?filterDstPort,
        'filter-interface': ?filterInterface,
        'filter-ip-address': ?filterIpAddress,
        'filter-ip-protocol': ?filterIpProtocol,
        'filter-ipv6-address': ?filterIpv6Address,
        'filter-mac-address': ?filterMacAddress,
        'filter-mac-protocol': ?filterMacProtocol,
        'filter-operator-between-entries': ?filterOperatorBetweenEntries,
        'filter-port': ?filterPort,
        'filter-size': ?filterSize,
        'filter-src-ip-address': ?filterSrcIpAddress,
        'filter-src-ipv6-address': ?filterSrcIpv6Address,
        'filter-src-mac-address': ?filterSrcMacAddress,
        'filter-src-port': ?filterSrcPort,
        'filter-stream': ?filterStream,
        'filter-vlan': ?filterVlan,
        'max-packet-size': ?maxPacketSize,
        'memory-limit': ?memoryLimit,
        'memory-scroll': ?memoryScroll,
        'only-headers': ?onlyHeaders,
        'quick-rows': ?quickRows,
        'quick-show-frame': ?quickShowFrame,
        'streaming-enabled': ?streamingEnabled,
        'streaming-server': ?streamingServer,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/sniffer/start` — start.
  Future<RosResponse> start({
    /// Allowed: '!'
    String? cpu,

    /// Allowed: 'any', 'rx', 'tx'
    String? direction,

    /// Allowed: '!'
    String? dstIpAddress,

    /// Allowed: '!'
    String? dstIpv6Address,

    /// Allowed: '!'
    String? dstMacAddress,

    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? dstPort,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,

    /// Allowed: '!'
    String? ipAddress,

    /// Allowed: '!', 'dccp', 'ddp', 'egp', 'encap', …
    String? ipProtocol,

    /// Allowed: '!'
    String? ipv6Address,

    /// Allowed: '!'
    String? macAddress,

    /// Allowed: '!', '802.2', 'arp', 'capsman', 'dot1x', …
    String? macProtocol,

    /// Allowed: 'and', 'or'
    String? operatorBetweenEntries,

    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? port,

    /// Allowed: '!'
    String? size,

    /// Allowed: '!'
    String? srcIpAddress,

    /// Allowed: '!'
    String? srcIpv6Address,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!', 'acap', 'activision', 'afpovertcp', 'agentx', …
    String? srcPort,

    /// Allowed: '!'
    String? vlanId,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/start',
      params: <String, String>{
        'cpu': ?cpu,
        'direction': ?direction,
        'dst-ip-address': ?dstIpAddress,
        'dst-ipv6-address': ?dstIpv6Address,
        'dst-mac-address': ?dstMacAddress,
        'dst-port': ?dstPort,
        'interface': ?interface$,
        'ip-address': ?ipAddress,
        'ip-protocol': ?ipProtocol,
        'ipv6-address': ?ipv6Address,
        'mac-address': ?macAddress,
        'mac-protocol': ?macProtocol,
        'operator-between-entries': ?operatorBetweenEntries,
        'port': ?port,
        'size': ?size,
        'src-ip-address': ?srcIpAddress,
        'src-ipv6-address': ?srcIpv6Address,
        'src-mac-address': ?srcMacAddress,
        'src-port': ?srcPort,
        'vlan-id': ?vlanId,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/sniffer/stop` — stop.
  Future<RosResponse> stop([Map<String, String> params = const {}]) {
    return _client.command('/tool/sniffer/stop', params: params);
  }
}

/// Typed endpoints for `/tool/sniffer/connection`.
///
/// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
class ToolSnifferConnectionEndpoint {
  final MikrotikClient _client;
  const ToolSnifferConnectionEndpoint(this._client);

  /// Lists all records from `/tool/sniffer/connection`.
  ///
  /// Equivalent to `GET /tool/sniffer/connection`.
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
      '/tool/sniffer/connection',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/sniffer/connection/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/sniffer/connection', itemId, proplist: proplist);
  }

  /// Calls `POST /tool/sniffer/connection/find` — find.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/connection/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/sniffer/connection/print` — print.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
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

    /// Allowed: 'about', 'active', 'bytes', 'dst-address', 'mss', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active', 'bytes', 'dst-address', 'mss', …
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
      '/tool/sniffer/connection/print',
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

/// Typed endpoints for `/tool/sniffer/host`.
///
/// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
class ToolSnifferHostEndpoint {
  final MikrotikClient _client;
  const ToolSnifferHostEndpoint(this._client);

  /// Lists all records from `/tool/sniffer/host`.
  ///
  /// Equivalent to `GET /tool/sniffer/host`.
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
    return _client.print('/tool/sniffer/host', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/sniffer/host/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/sniffer/host', itemId, proplist: proplist);
  }

  /// Calls `POST /tool/sniffer/host/find` — find.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/host/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/sniffer/host/print` — print.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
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

    /// Allowed: 'about', 'address', 'peak-rate', 'rate', 'total'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'peak-rate', 'rate', 'total'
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
      '/tool/sniffer/host/print',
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

/// Typed endpoints for `/tool/sniffer/packet`.
///
/// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
class ToolSnifferPacketEndpoint {
  final MikrotikClient _client;
  const ToolSnifferPacketEndpoint(this._client);

  /// Lists all records from `/tool/sniffer/packet`.
  ///
  /// Equivalent to `GET /tool/sniffer/packet`.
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
    return _client.print('/tool/sniffer/packet', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tool/sniffer/packet/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/sniffer/packet', itemId, proplist: proplist);
  }

  /// Calls `POST /tool/sniffer/packet/find` — find.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/packet/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/sniffer/packet/print` — print.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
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

    /// Allowed: 'about', 'cpu', 'data', 'direction', 'dscp', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'cpu', 'data', 'direction', 'dscp', …
    String? proplist,
    String? raw,
    String? showIds,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/packet/print',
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
        'raw': ?raw,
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

/// Typed endpoints for `/tool/sniffer/protocol`.
///
/// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
class ToolSnifferProtocolEndpoint {
  final MikrotikClient _client;
  const ToolSnifferProtocolEndpoint(this._client);

  /// Lists all records from `/tool/sniffer/protocol`.
  ///
  /// Equivalent to `GET /tool/sniffer/protocol`.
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
      '/tool/sniffer/protocol',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/sniffer/protocol/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/sniffer/protocol', itemId, proplist: proplist);
  }

  /// Calls `POST /tool/sniffer/protocol/find` — find.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/sniffer/protocol/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/sniffer/protocol/print` — print.
  ///
  /// See: [RouterOS Manual — Packet Sniffer](https://help.mikrotik.com/docs/spaces/ROS/pages/8323088/Packet%2BSniffer)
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

    /// Allowed: 'about', 'bytes', 'ip-protocol', 'packets', 'port', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bytes', 'ip-protocol', 'packets', 'port', …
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
      '/tool/sniffer/protocol/print',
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

/// Typed endpoints for `/tool/sniffer/quick`.
class ToolSnifferQuickEndpoint {
  final MikrotikClient _client;
  const ToolSnifferQuickEndpoint(this._client);
}

/// Typed endpoints for `/tool/sniffer/save`.
class ToolSnifferSaveEndpoint {
  final MikrotikClient _client;
  const ToolSnifferSaveEndpoint(this._client);
}

/// Typed endpoints for `/tool/snmp-get`.
///
/// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
class ToolSnmpGetEndpoint {
  final MikrotikClient _client;
  const ToolSnmpGetEndpoint(this._client);
}

/// Typed endpoints for `/tool/snmp-walk`.
///
/// See: [RouterOS Manual — SNMP](https://help.mikrotik.com/docs/spaces/ROS/pages/8978519/SNMP)
class ToolSnmpWalkEndpoint {
  final MikrotikClient _client;
  const ToolSnmpWalkEndpoint(this._client);
}

/// Typed endpoints for `/tool/speed-test`.
///
/// See: [RouterOS Manual — Speed Test](https://help.mikrotik.com/docs/spaces/ROS/pages/8978571/Speed%2BTest)
class ToolSpeedTestEndpoint {
  final MikrotikClient _client;
  const ToolSpeedTestEndpoint(this._client);
}

/// Typed endpoints for `/tool/torch`.
///
/// See: [RouterOS Manual — Torch](https://help.mikrotik.com/docs/spaces/ROS/pages/8323150/Torch)
class ToolTorchEndpoint {
  final MikrotikClient _client;
  const ToolTorchEndpoint(this._client);
}

/// Typed endpoints for `/tool/traceroute`.
///
/// See: [RouterOS Manual — Traceroute](https://help.mikrotik.com/docs/spaces/ROS/pages/130220138/Traceroute)
class ToolTracerouteEndpoint {
  final MikrotikClient _client;
  const ToolTracerouteEndpoint(this._client);
}

/// Typed endpoints for `/tool/traffic-generator`.
///
/// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
class ToolTrafficGeneratorEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator`.
  ///
  /// Equivalent to `GET /tool/traffic-generator`.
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
      '/tool/traffic-generator',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/traffic-generator', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tool/traffic-generator/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Maximal latency range for latency distribution measurements. Based on this value, RouterOS will decide what latency range to use as the latency-distribution-measure-interval property (time interval)
    String? latencyDistributionMax,

    /// Whether to measure Out-of-Order packets. The default value is based on CPU type (multi-core CPU default no; single-core CPU default yes). When the property is enabled on the multi-core device, a single stream will utilize only a single CPU core
    /// Allowed: 'no', 'yes'
    String? measureOutOfOrder,

    /// How many data examples to collect
    String? statsSamplesToKeep,
    String? testId,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/traffic-generator', itemId, <String, String>{
      'latency-distribution-max': ?latencyDistributionMax,
      'measure-out-of-order': ?measureOutOfOrder,
      'stats-samples-to-keep': ?statsSamplesToKeep,
      'test-id': ?testId,
      ...extra,
    });
  }

  /// Calls `POST /tool/traffic-generator/edit` — edit.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> edit({
    /// Allowed: 'latency-distribution-max', 'measure-out-of-order', 'stats-samples-to-keep', 'test-id'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/export` — export.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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
      '/tool/traffic-generator/export',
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

  /// Calls `POST /tool/traffic-generator/print` — print.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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
      '/tool/traffic-generator/print',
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

  /// Calls `POST /tool/traffic-generator/reset` — reset.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> reset({
    /// Maximal latency range for latency distribution measurements. Based on this value, RouterOS will decide what latency range to use as the latency-distribution-measure-interval property (time interval)
    String? latencyDistributionMax,

    /// Whether to measure Out-of-Order packets. The default value is based on CPU type (multi-core CPU default no; single-core CPU default yes). When the property is enabled on the multi-core device, a single stream will utilize only a single CPU core
    /// Allowed: 'no', 'yes'
    String? measureOutOfOrder,

    /// How many data examples to collect
    String? statsSamplesToKeep,
    String? testId,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/reset',
      params: <String, String>{
        'latency-distribution-max': ?latencyDistributionMax,
        'measure-out-of-order': ?measureOutOfOrder,
        'stats-samples-to-keep': ?statsSamplesToKeep,
        'test-id': ?testId,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/start` — start.
  Future<RosResponse> start({
    String? cpuCore,
    String? id,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? mbps,

    /// Allowed: 'no', 'yes'
    String? measureOutOfOrder,

    /// Allowed: 'unlimited', ','
    String? packetCount,
    String? packetSize,
    String? port,
    String? pps,
    String? stream,
    String? testId,
    String? txTemplate,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/start',
      params: <String, String>{
        'cpu-core': ?cpuCore,
        'id': ?id,
        'interface': ?interface$,
        'mbps': ?mbps,
        'measure-out-of-order': ?measureOutOfOrder,
        'packet-count': ?packetCount,
        'packet-size': ?packetSize,
        'port': ?port,
        'pps': ?pps,
        'stream': ?stream,
        'test-id': ?testId,
        'tx-template': ?txTemplate,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/stop` — stop.
  Future<RosResponse> stop([Map<String, String> params = const {}]) {
    return _client.command('/tool/traffic-generator/stop', params: params);
  }
}

/// Typed endpoints for `/tool/traffic-generator/inject`.
class ToolTrafficGeneratorInjectEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorInjectEndpoint(this._client);
}

/// Typed endpoints for `/tool/traffic-generator/inject-pcap`.
class ToolTrafficGeneratorInjectPcapEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorInjectPcapEndpoint(this._client);
}

/// Typed endpoints for `/tool/traffic-generator/packet-template`.
class ToolTrafficGeneratorPacketTemplateEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorPacketTemplateEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/packet-template`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/packet-template`.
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
      '/tool/traffic-generator/packet-template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/packet-template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/packet-template',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/tool/traffic-generator/packet-template`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'no-checksum'
    String? computeChecksumFromOffset,
    String? copyFrom,

    /// Allowed: 'incrementing', 'random', 'specific-byte', 'uninitialized'
    String? data,
    String? dataByte,

    /// Allowed: 'ip', 'ipv6', 'mac', 'raw', 'tcp', …
    String? headerStack,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? ipDscp,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipDst,
    String? ipFragOff,

    /// A.B.C.D    (IP address)
    String? ipGateway,
    String? ipId,

    /// Allowed: 'dccp', 'ddp', 'egp', 'encap', 'etherip', …
    String? ipProtocol,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipSrc,
    String? ipTtl,

    /// IPv6/0..128    (IPv6 prefix)
    String? ipv6Dst,
    String? ipv6FlowLabel,

    /// see documentation
    String? ipv6Gateway,
    String? ipv6HopLimit,

    /// Allowed: 'dccp', 'ddp', 'egp', 'encap', 'etherip', …
    String? ipv6NextHeader,

    /// IPv6/0..128    (IPv6 prefix)
    String? ipv6Src,
    String? ipv6TrafficClass,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macDst,

    /// Allowed: '802.2', 'arp', 'capsman', 'dot1x', 'homeplug-av', …
    String? macProtocol,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macSrc,

    /// string value
    String? name,
    String? port,
    String? randomByteOffsetsAndMasks,
    String? randomRanges,

    /// string value
    String? rawHeader,

    /// Allowed: 'no', 'yes'
    String? specialFooter,
    String? tcpAck,
    String? tcpDataOffset,
    String? tcpDstPort,

    /// fin|syn|rst|psh|ack|urg|ece|cwr|ns|res0|res1|res2[,Flags*]
    /// Allowed: 'fin', 'syn', 'rst', 'psh', 'ack', …
    String? tcpFlags,
    String? tcpSrcPort,
    String? tcpSyn,
    String? tcpUrgentPointer,
    String? tcpWindowSize,

    /// Allowed: 'compute', ','
    String? udpChecksum,
    String? udpDstPort,
    String? udpSrcPort,
    String? vlanId,
    String? vlanPriority,

    /// Allowed: '802.2', 'arp', 'capsman', 'dot1x', 'homeplug-av', …
    String? vlanProtocol,
    Map<String, String> extra = const {},
  }) {
    return _client
        .add('/tool/traffic-generator/packet-template', <String, String>{
          'comment': ?comment,
          'compute-checksum-from-offset': ?computeChecksumFromOffset,
          'copy-from': ?copyFrom,
          'data': ?data,
          'data-byte': ?dataByte,
          'header-stack': ?headerStack,
          'interface': ?interface$,
          'ip-dscp': ?ipDscp,
          'ip-dst': ?ipDst,
          'ip-frag-off': ?ipFragOff,
          'ip-gateway': ?ipGateway,
          'ip-id': ?ipId,
          'ip-protocol': ?ipProtocol,
          'ip-src': ?ipSrc,
          'ip-ttl': ?ipTtl,
          'ipv6-dst': ?ipv6Dst,
          'ipv6-flow-label': ?ipv6FlowLabel,
          'ipv6-gateway': ?ipv6Gateway,
          'ipv6-hop-limit': ?ipv6HopLimit,
          'ipv6-next-header': ?ipv6NextHeader,
          'ipv6-src': ?ipv6Src,
          'ipv6-traffic-class': ?ipv6TrafficClass,
          'mac-dst': ?macDst,
          'mac-protocol': ?macProtocol,
          'mac-src': ?macSrc,
          'name': ?name,
          'port': ?port,
          'random-byte-offsets-and-masks': ?randomByteOffsetsAndMasks,
          'random-ranges': ?randomRanges,
          'raw-header': ?rawHeader,
          'special-footer': ?specialFooter,
          'tcp-ack': ?tcpAck,
          'tcp-data-offset': ?tcpDataOffset,
          'tcp-dst-port': ?tcpDstPort,
          'tcp-flags': ?tcpFlags,
          'tcp-src-port': ?tcpSrcPort,
          'tcp-syn': ?tcpSyn,
          'tcp-urgent-pointer': ?tcpUrgentPointer,
          'tcp-window-size': ?tcpWindowSize,
          'udp-checksum': ?udpChecksum,
          'udp-dst-port': ?udpDstPort,
          'udp-src-port': ?udpSrcPort,
          'vlan-id': ?vlanId,
          'vlan-priority': ?vlanPriority,
          'vlan-protocol': ?vlanProtocol,
          ...extra,
        });
  }

  /// Updates the record with [itemId] at `/tool/traffic-generator/packet-template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no-checksum'
    String? computeChecksumFromOffset,

    /// Allowed: 'incrementing', 'random', 'specific-byte', 'uninitialized'
    String? data,
    String? dataByte,

    /// Allowed: 'ip', 'ipv6', 'mac', 'raw', 'tcp', …
    String? headerStack,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? ipDscp,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipDst,
    String? ipFragOff,

    /// A.B.C.D    (IP address)
    String? ipGateway,
    String? ipId,

    /// Allowed: 'dccp', 'ddp', 'egp', 'encap', 'etherip', …
    String? ipProtocol,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipSrc,
    String? ipTtl,

    /// IPv6/0..128    (IPv6 prefix)
    String? ipv6Dst,
    String? ipv6FlowLabel,

    /// see documentation
    String? ipv6Gateway,
    String? ipv6HopLimit,

    /// Allowed: 'dccp', 'ddp', 'egp', 'encap', 'etherip', …
    String? ipv6NextHeader,

    /// IPv6/0..128    (IPv6 prefix)
    String? ipv6Src,
    String? ipv6TrafficClass,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macDst,

    /// Allowed: '802.2', 'arp', 'capsman', 'dot1x', 'homeplug-av', …
    String? macProtocol,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macSrc,

    /// string value
    String? name,
    String? numbers,
    String? port,
    String? randomByteOffsetsAndMasks,
    String? randomRanges,

    /// string value
    String? rawHeader,

    /// Allowed: 'no', 'yes'
    String? specialFooter,
    String? tcpAck,
    String? tcpDataOffset,
    String? tcpDstPort,

    /// fin|syn|rst|psh|ack|urg|ece|cwr|ns|res0|res1|res2[,Flags*]
    /// Allowed: 'fin', 'syn', 'rst', 'psh', 'ack', …
    String? tcpFlags,
    String? tcpSrcPort,
    String? tcpSyn,
    String? tcpUrgentPointer,
    String? tcpWindowSize,

    /// Allowed: 'compute', ','
    String? udpChecksum,
    String? udpDstPort,
    String? udpSrcPort,
    String? vlanId,
    String? vlanPriority,

    /// Allowed: '802.2', 'arp', 'capsman', 'dot1x', 'homeplug-av', …
    String? vlanProtocol,
    Map<String, String> extra = const {},
  }) {
    return _client.set(
      '/tool/traffic-generator/packet-template',
      itemId,
      <String, String>{
        'comment': ?comment,
        'compute-checksum-from-offset': ?computeChecksumFromOffset,
        'data': ?data,
        'data-byte': ?dataByte,
        'header-stack': ?headerStack,
        'interface': ?interface$,
        'ip-dscp': ?ipDscp,
        'ip-dst': ?ipDst,
        'ip-frag-off': ?ipFragOff,
        'ip-gateway': ?ipGateway,
        'ip-id': ?ipId,
        'ip-protocol': ?ipProtocol,
        'ip-src': ?ipSrc,
        'ip-ttl': ?ipTtl,
        'ipv6-dst': ?ipv6Dst,
        'ipv6-flow-label': ?ipv6FlowLabel,
        'ipv6-gateway': ?ipv6Gateway,
        'ipv6-hop-limit': ?ipv6HopLimit,
        'ipv6-next-header': ?ipv6NextHeader,
        'ipv6-src': ?ipv6Src,
        'ipv6-traffic-class': ?ipv6TrafficClass,
        'mac-dst': ?macDst,
        'mac-protocol': ?macProtocol,
        'mac-src': ?macSrc,
        'name': ?name,
        'numbers': ?numbers,
        'port': ?port,
        'random-byte-offsets-and-masks': ?randomByteOffsetsAndMasks,
        'random-ranges': ?randomRanges,
        'raw-header': ?rawHeader,
        'special-footer': ?specialFooter,
        'tcp-ack': ?tcpAck,
        'tcp-data-offset': ?tcpDataOffset,
        'tcp-dst-port': ?tcpDstPort,
        'tcp-flags': ?tcpFlags,
        'tcp-src-port': ?tcpSrcPort,
        'tcp-syn': ?tcpSyn,
        'tcp-urgent-pointer': ?tcpUrgentPointer,
        'tcp-window-size': ?tcpWindowSize,
        'udp-checksum': ?udpChecksum,
        'udp-dst-port': ?udpDstPort,
        'udp-src-port': ?udpSrcPort,
        'vlan-id': ?vlanId,
        'vlan-priority': ?vlanPriority,
        'vlan-protocol': ?vlanProtocol,
        ...extra,
      },
    );
  }

  /// Removes the record with [itemId] from `/tool/traffic-generator/packet-template`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/traffic-generator/packet-template', itemId);
  }

  /// Calls `POST /tool/traffic-generator/packet-template/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/packet-template/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/packet-template/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'compute-checksum-from-offset', 'data', 'data-byte', 'header-stack', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/packet-template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/packet-template/export` — export.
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
      '/tool/traffic-generator/packet-template/export',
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

  /// Calls `POST /tool/traffic-generator/packet-template/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/packet-template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/packet-template/print` — print.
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

    /// Allowed: 'about', 'assumed-interface', 'assumed-ip-dscp', 'assumed-ip-dst', 'assumed-ip-frag-off', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'assumed-interface', 'assumed-ip-dscp', 'assumed-ip-dst', 'assumed-ip-frag-off', …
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
      '/tool/traffic-generator/packet-template/print',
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

  /// Calls `POST /tool/traffic-generator/packet-template/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no-checksum'
    String? computeChecksumFromOffset,

    /// Allowed: 'incrementing', 'random', 'specific-byte', 'uninitialized'
    String? data,
    String? dataByte,

    /// Allowed: 'ip', 'ipv6', 'mac', 'raw', 'tcp', …
    String? headerStack,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? ipDscp,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipDst,
    String? ipFragOff,

    /// A.B.C.D    (IP address)
    String? ipGateway,
    String? ipId,

    /// Allowed: 'dccp', 'ddp', 'egp', 'encap', 'etherip', …
    String? ipProtocol,

    /// A.B.C.D[-A.B.C.D |0..32 |/A.B.C.D ]    (IP address range)
    String? ipSrc,
    String? ipTtl,

    /// IPv6/0..128    (IPv6 prefix)
    String? ipv6Dst,
    String? ipv6FlowLabel,

    /// see documentation
    String? ipv6Gateway,
    String? ipv6HopLimit,

    /// Allowed: 'dccp', 'ddp', 'egp', 'encap', 'etherip', …
    String? ipv6NextHeader,

    /// IPv6/0..128    (IPv6 prefix)
    String? ipv6Src,
    String? ipv6TrafficClass,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macDst,

    /// Allowed: '802.2', 'arp', 'capsman', 'dot1x', 'homeplug-av', …
    String? macProtocol,

    /// AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address)
    String? macSrc,

    /// string value
    String? name,
    String? numbers,
    String? port,
    String? randomByteOffsetsAndMasks,
    String? randomRanges,

    /// string value
    String? rawHeader,

    /// Allowed: 'no', 'yes'
    String? specialFooter,
    String? tcpAck,
    String? tcpDataOffset,
    String? tcpDstPort,

    /// fin|syn|rst|psh|ack|urg|ece|cwr|ns|res0|res1|res2[,Flags*]
    /// Allowed: 'fin', 'syn', 'rst', 'psh', 'ack', …
    String? tcpFlags,
    String? tcpSrcPort,
    String? tcpSyn,
    String? tcpUrgentPointer,
    String? tcpWindowSize,

    /// Allowed: 'compute', ','
    String? udpChecksum,
    String? udpDstPort,
    String? udpSrcPort,
    String? vlanId,
    String? vlanPriority,

    /// Allowed: '802.2', 'arp', 'capsman', 'dot1x', 'homeplug-av', …
    String? vlanProtocol,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/packet-template/reset',
      params: <String, String>{
        'comment': ?comment,
        'compute-checksum-from-offset': ?computeChecksumFromOffset,
        'data': ?data,
        'data-byte': ?dataByte,
        'header-stack': ?headerStack,
        'interface': ?interface$,
        'ip-dscp': ?ipDscp,
        'ip-dst': ?ipDst,
        'ip-frag-off': ?ipFragOff,
        'ip-gateway': ?ipGateway,
        'ip-id': ?ipId,
        'ip-protocol': ?ipProtocol,
        'ip-src': ?ipSrc,
        'ip-ttl': ?ipTtl,
        'ipv6-dst': ?ipv6Dst,
        'ipv6-flow-label': ?ipv6FlowLabel,
        'ipv6-gateway': ?ipv6Gateway,
        'ipv6-hop-limit': ?ipv6HopLimit,
        'ipv6-next-header': ?ipv6NextHeader,
        'ipv6-src': ?ipv6Src,
        'ipv6-traffic-class': ?ipv6TrafficClass,
        'mac-dst': ?macDst,
        'mac-protocol': ?macProtocol,
        'mac-src': ?macSrc,
        'name': ?name,
        'numbers': ?numbers,
        'port': ?port,
        'random-byte-offsets-and-masks': ?randomByteOffsetsAndMasks,
        'random-ranges': ?randomRanges,
        'raw-header': ?rawHeader,
        'special-footer': ?specialFooter,
        'tcp-ack': ?tcpAck,
        'tcp-data-offset': ?tcpDataOffset,
        'tcp-dst-port': ?tcpDstPort,
        'tcp-flags': ?tcpFlags,
        'tcp-src-port': ?tcpSrcPort,
        'tcp-syn': ?tcpSyn,
        'tcp-urgent-pointer': ?tcpUrgentPointer,
        'tcp-window-size': ?tcpWindowSize,
        'udp-checksum': ?udpChecksum,
        'udp-dst-port': ?udpDstPort,
        'udp-src-port': ?udpSrcPort,
        'vlan-id': ?vlanId,
        'vlan-priority': ?vlanPriority,
        'vlan-protocol': ?vlanProtocol,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/packet-template/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'interface', 'ip-dscp', 'ip-dst', 'ip-frag-off', 'ip-gateway', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/packet-template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/traffic-generator/port`.
///
/// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
class ToolTrafficGeneratorPortEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorPortEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/port`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/port`.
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
      '/tool/traffic-generator/port',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/port/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/port',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/tool/traffic-generator/port`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// Whether the port is disabled and does not participate in receiving/sending the packets
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Optional parameter of packet template. This is mutually exclusive with the "port" setting. Specifying "interface" allows users not to create a port entry for interface in the port menu. In fact, a port entry is created dynamically. This is useful for running quick tests.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Descriptive name of the template. (string value)
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/traffic-generator/port', <String, String>{
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'name': ?name,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/traffic-generator/port/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Whether the port is disabled and does not participate in receiving/sending the packets
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Optional parameter of packet template. This is mutually exclusive with the "port" setting. Specifying "interface" allows users not to create a port entry for interface in the port menu. In fact, a port entry is created dynamically. This is useful for running quick tests.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Descriptive name of the template. (string value)
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/traffic-generator/port', itemId, <String, String>{
      'disabled': ?disabled,
      'interface': ?interface$,
      'name': ?name,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/traffic-generator/port`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/traffic-generator/port', itemId);
  }

  /// Calls `POST /tool/traffic-generator/port/disable` — disable.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/port/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/port/edit` — edit.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'interface', 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/port/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/port/enable` — enable.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/port/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/port/export` — export.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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
      '/tool/traffic-generator/port/export',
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

  /// Calls `POST /tool/traffic-generator/port/find` — find.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/port/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/port/print` — print.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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

    /// Allowed: 'about', 'disabled', 'dynamic', 'first-header', 'interface', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'disabled', 'dynamic', 'first-header', 'interface', …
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
      '/tool/traffic-generator/port/print',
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

  /// Calls `POST /tool/traffic-generator/port/reset` — reset.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> reset({
    /// Whether the port is disabled and does not participate in receiving/sending the packets
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Optional parameter of packet template. This is mutually exclusive with the "port" setting. Specifying "interface" allows users not to create a port entry for interface in the port menu. In fact, a port entry is created dynamically. This is useful for running quick tests.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Descriptive name of the template. (string value)
    String? name,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/port/reset',
      params: <String, String>{
        'disabled': ?disabled,
        'interface': ?interface$,
        'name': ?name,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/traffic-generator/quick`.
class ToolTrafficGeneratorQuickEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorQuickEndpoint(this._client);
}

/// Typed endpoints for `/tool/traffic-generator/raw-packet-template`.
class ToolTrafficGeneratorRawPacketTemplateEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorRawPacketTemplateEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/raw-packet-template`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/raw-packet-template`.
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
      '/tool/traffic-generator/raw-packet-template',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/raw-packet-template/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/raw-packet-template',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/tool/traffic-generator/raw-packet-template`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'no-checksum'
    String? computeChecksumFromOffset,
    String? copyFrom,

    /// Allowed: 'incrementing', 'random', 'specific-byte', 'uninitialized'
    String? data,
    String? dataByte,

    /// string value
    String? header,
    String? ipHeaderOffset,
    String? ipv6HeaderOffset,

    /// string value
    String? name,
    String? port,
    String? randomByteOffsetsAndMasks,
    String? randomRanges,

    /// Allowed: 'no', 'yes'
    String? specialFooter,
    String? tcpHeaderOffset,

    /// Allowed: 'no', 'yes'
    String? udpComputeChecksum,
    String? udpHeaderOffset,
    Map<String, String> extra = const {},
  }) {
    return _client
        .add('/tool/traffic-generator/raw-packet-template', <String, String>{
          'comment': ?comment,
          'compute-checksum-from-offset': ?computeChecksumFromOffset,
          'copy-from': ?copyFrom,
          'data': ?data,
          'data-byte': ?dataByte,
          'header': ?header,
          'ip-header-offset': ?ipHeaderOffset,
          'ipv6-header-offset': ?ipv6HeaderOffset,
          'name': ?name,
          'port': ?port,
          'random-byte-offsets-and-masks': ?randomByteOffsetsAndMasks,
          'random-ranges': ?randomRanges,
          'special-footer': ?specialFooter,
          'tcp-header-offset': ?tcpHeaderOffset,
          'udp-compute-checksum': ?udpComputeChecksum,
          'udp-header-offset': ?udpHeaderOffset,
          ...extra,
        });
  }

  /// Updates the record with [itemId] at `/tool/traffic-generator/raw-packet-template/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no-checksum'
    String? computeChecksumFromOffset,

    /// Allowed: 'incrementing', 'random', 'specific-byte', 'uninitialized'
    String? data,
    String? dataByte,

    /// string value
    String? header,
    String? ipHeaderOffset,
    String? ipv6HeaderOffset,

    /// string value
    String? name,
    String? numbers,
    String? port,
    String? randomByteOffsetsAndMasks,
    String? randomRanges,

    /// Allowed: 'no', 'yes'
    String? specialFooter,
    String? tcpHeaderOffset,

    /// Allowed: 'no', 'yes'
    String? udpComputeChecksum,
    String? udpHeaderOffset,
    Map<String, String> extra = const {},
  }) {
    return _client.set(
      '/tool/traffic-generator/raw-packet-template',
      itemId,
      <String, String>{
        'comment': ?comment,
        'compute-checksum-from-offset': ?computeChecksumFromOffset,
        'data': ?data,
        'data-byte': ?dataByte,
        'header': ?header,
        'ip-header-offset': ?ipHeaderOffset,
        'ipv6-header-offset': ?ipv6HeaderOffset,
        'name': ?name,
        'numbers': ?numbers,
        'port': ?port,
        'random-byte-offsets-and-masks': ?randomByteOffsetsAndMasks,
        'random-ranges': ?randomRanges,
        'special-footer': ?specialFooter,
        'tcp-header-offset': ?tcpHeaderOffset,
        'udp-compute-checksum': ?udpComputeChecksum,
        'udp-header-offset': ?udpHeaderOffset,
        ...extra,
      },
    );
  }

  /// Removes the record with [itemId] from `/tool/traffic-generator/raw-packet-template`.
  Future<void> remove(String itemId) {
    return _client.remove(
      '/tool/traffic-generator/raw-packet-template',
      itemId,
    );
  }

  /// Calls `POST /tool/traffic-generator/raw-packet-template/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/raw-packet-template/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/raw-packet-template/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'compute-checksum-from-offset', 'data', 'data-byte', 'header', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/raw-packet-template/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/raw-packet-template/export` — export.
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
      '/tool/traffic-generator/raw-packet-template/export',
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

  /// Calls `POST /tool/traffic-generator/raw-packet-template/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/raw-packet-template/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/raw-packet-template/print` — print.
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

    /// Allowed: 'about', 'comment', 'compute-checksum-from-offset', 'data', 'data-byte', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'compute-checksum-from-offset', 'data', 'data-byte', …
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
      '/tool/traffic-generator/raw-packet-template/print',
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

  /// Calls `POST /tool/traffic-generator/raw-packet-template/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no-checksum'
    String? computeChecksumFromOffset,

    /// Allowed: 'incrementing', 'random', 'specific-byte', 'uninitialized'
    String? data,
    String? dataByte,

    /// string value
    String? header,
    String? ipHeaderOffset,
    String? ipv6HeaderOffset,

    /// string value
    String? name,
    String? numbers,
    String? port,
    String? randomByteOffsetsAndMasks,
    String? randomRanges,

    /// Allowed: 'no', 'yes'
    String? specialFooter,
    String? tcpHeaderOffset,

    /// Allowed: 'no', 'yes'
    String? udpComputeChecksum,
    String? udpHeaderOffset,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/raw-packet-template/reset',
      params: <String, String>{
        'comment': ?comment,
        'compute-checksum-from-offset': ?computeChecksumFromOffset,
        'data': ?data,
        'data-byte': ?dataByte,
        'header': ?header,
        'ip-header-offset': ?ipHeaderOffset,
        'ipv6-header-offset': ?ipv6HeaderOffset,
        'name': ?name,
        'numbers': ?numbers,
        'port': ?port,
        'random-byte-offsets-and-masks': ?randomByteOffsetsAndMasks,
        'random-ranges': ?randomRanges,
        'special-footer': ?specialFooter,
        'tcp-header-offset': ?tcpHeaderOffset,
        'udp-compute-checksum': ?udpComputeChecksum,
        'udp-header-offset': ?udpHeaderOffset,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/raw-packet-template/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'port'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/raw-packet-template/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/traffic-generator/stats/latency-distribution`.
///
/// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
class ToolTrafficGeneratorStatsLatencyDistributionEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorStatsLatencyDistributionEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/stats/latency-distribution`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/stats/latency-distribution`.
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
      '/tool/traffic-generator/stats/latency-distribution',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/stats/latency-distribution/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/stats/latency-distribution',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/latency-distribution/find` — find.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stats/latency-distribution/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/latency-distribution/print` — print.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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

    /// Allowed: 'about', 'count', 'graph', 'latency', 'share'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Optional parameter of packet template. This suggests a port through which packets generated using this template should be sent out. Port can also be specified in other places such as in stream settings. This is mutually exclusive with interface setting.
    String? port,

    /// Allowed: 'about', 'count', 'graph', 'latency', 'share'
    String? proplist,
    String? seq,
    String? showIds,
    String? streamId,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stats/latency-distribution/print',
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
        'port': ?port,
        'proplist': ?proplist,
        'seq': ?seq,
        'show-ids': ?showIds,
        'stream-id': ?streamId,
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

/// Typed endpoints for `/tool/traffic-generator/stats/port`.
///
/// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
class ToolTrafficGeneratorStatsPortEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorStatsPortEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/stats/port`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/stats/port`.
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
      '/tool/traffic-generator/stats/port',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/stats/port/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/stats/port',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/port/find` — find.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stats/port/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/port/print` — print.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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

    /// Allowed: 'about', 'jitter', 'lat-avg', 'lat-max', 'lat-min', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'jitter', 'lat-avg', 'lat-max', 'lat-min', …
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
      '/tool/traffic-generator/stats/port/print',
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

/// Typed endpoints for `/tool/traffic-generator/stats/raw`.
///
/// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
class ToolTrafficGeneratorStatsRawEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorStatsRawEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/stats/raw`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/stats/raw`.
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
      '/tool/traffic-generator/stats/raw',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/stats/raw/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/stats/raw',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/raw/find` — find.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stats/raw/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/raw/print` — print.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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

    /// Allowed: 'about', 'id', 'jitter', 'lat-avg', 'lat-max', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'id', 'jitter', 'lat-avg', 'lat-max', …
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
      '/tool/traffic-generator/stats/raw/print',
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

/// Typed endpoints for `/tool/traffic-generator/stats/stream`.
///
/// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
class ToolTrafficGeneratorStatsStreamEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorStatsStreamEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/stats/stream`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/stats/stream`.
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
      '/tool/traffic-generator/stats/stream',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/stats/stream/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/stats/stream',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/stream/find` — find.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stats/stream/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/stats/stream/print` — print.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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

    /// Allowed: 'about', 'id', 'jitter', 'lat-avg', 'lat-max', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'id', 'jitter', 'lat-avg', 'lat-max', …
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
      '/tool/traffic-generator/stats/stream/print',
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

/// Typed endpoints for `/tool/traffic-generator/stream`.
///
/// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
class ToolTrafficGeneratorStreamEndpoint {
  final MikrotikClient _client;
  const ToolTrafficGeneratorStreamEndpoint(this._client);

  /// Lists all records from `/tool/traffic-generator/stream`.
  ///
  /// Equivalent to `GET /tool/traffic-generator/stream`.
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
      '/tool/traffic-generator/stream',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-generator/stream/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/tool/traffic-generator/stream',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/tool/traffic-generator/stream`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,
    String? cpuCore,

    /// Whether the port is disabled and does not participate in receiving/sending the packets
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? id,

    /// Value in Megabits per second that stream will try to generate.
    String? mbps,

    /// Descriptive name of the template. (string value)
    String? name,

    /// Allowed: 'unlimited'
    String? packetCount,

    /// Generated the size of the packets in bytes. Can be set as the range for random packet size generation.
    String? packetSize,

    /// Optional parameter of packet template. This suggests a port through which packets generated using this template should be sent out. Port can also be specified in other places such as in stream settings. This is mutually exclusive with interface setting.
    String? port,

    /// Packets per second that stream will try to generate.
    String? pps,

    /// Name of the packet template from packet-template or raw-packet-template menus used as the packet content source.
    String? txTemplate,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/traffic-generator/stream', <String, String>{
      'copy-from': ?copyFrom,
      'cpu-core': ?cpuCore,
      'disabled': ?disabled,
      'id': ?id,
      'mbps': ?mbps,
      'name': ?name,
      'packet-count': ?packetCount,
      'packet-size': ?packetSize,
      'port': ?port,
      'pps': ?pps,
      'tx-template': ?txTemplate,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/traffic-generator/stream/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? cpuCore,

    /// Whether the port is disabled and does not participate in receiving/sending the packets
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? id,

    /// Value in Megabits per second that stream will try to generate.
    String? mbps,

    /// Descriptive name of the template. (string value)
    String? name,
    String? numbers,

    /// Allowed: 'unlimited'
    String? packetCount,

    /// Generated the size of the packets in bytes. Can be set as the range for random packet size generation.
    String? packetSize,

    /// Optional parameter of packet template. This suggests a port through which packets generated using this template should be sent out. Port can also be specified in other places such as in stream settings. This is mutually exclusive with interface setting.
    String? port,

    /// Packets per second that stream will try to generate.
    String? pps,

    /// Name of the packet template from packet-template or raw-packet-template menus used as the packet content source.
    String? txTemplate,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/tool/traffic-generator/stream', itemId, <String, String>{
          'cpu-core': ?cpuCore,
          'disabled': ?disabled,
          'id': ?id,
          'mbps': ?mbps,
          'name': ?name,
          'numbers': ?numbers,
          'packet-count': ?packetCount,
          'packet-size': ?packetSize,
          'port': ?port,
          'pps': ?pps,
          'tx-template': ?txTemplate,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/tool/traffic-generator/stream`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/traffic-generator/stream', itemId);
  }

  /// Calls `POST /tool/traffic-generator/stream/disable` — disable.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stream/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/stream/edit` — edit.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'cpu-core', 'id', 'mbps', 'name', 'packet-count', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stream/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/stream/enable` — enable.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stream/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/stream/export` — export.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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
      '/tool/traffic-generator/stream/export',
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

  /// Calls `POST /tool/traffic-generator/stream/find` — find.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stream/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-generator/stream/print` — print.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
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

    /// Allowed: 'about', 'cpu-core', 'default-port', 'disabled', 'id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'cpu-core', 'default-port', 'disabled', 'id', …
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
      '/tool/traffic-generator/stream/print',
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

  /// Calls `POST /tool/traffic-generator/stream/reset` — reset.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> reset({
    String? cpuCore,

    /// Whether the port is disabled and does not participate in receiving/sending the packets
    /// Allowed: 'no', 'yes'
    String? disabled,
    String? id,

    /// Value in Megabits per second that stream will try to generate.
    String? mbps,

    /// Descriptive name of the template. (string value)
    String? name,
    String? numbers,

    /// Allowed: 'unlimited'
    String? packetCount,

    /// Generated the size of the packets in bytes. Can be set as the range for random packet size generation.
    String? packetSize,

    /// Optional parameter of packet template. This suggests a port through which packets generated using this template should be sent out. Port can also be specified in other places such as in stream settings. This is mutually exclusive with interface setting.
    String? port,

    /// Packets per second that stream will try to generate.
    String? pps,

    /// Name of the packet template from packet-template or raw-packet-template menus used as the packet content source.
    String? txTemplate,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stream/reset',
      params: <String, String>{
        'cpu-core': ?cpuCore,
        'disabled': ?disabled,
        'id': ?id,
        'mbps': ?mbps,
        'name': ?name,
        'numbers': ?numbers,
        'packet-count': ?packetCount,
        'packet-size': ?packetSize,
        'port': ?port,
        'pps': ?pps,
        'tx-template': ?txTemplate,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-generator/stream/unset` — unset.
  ///
  /// See: [RouterOS Manual — Traffic Generator](https://help.mikrotik.com/docs/spaces/ROS/pages/128221376/Traffic%2BGenerator)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'port'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-generator/stream/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/traffic-monitor`.
class ToolTrafficMonitorEndpoint {
  final MikrotikClient _client;
  const ToolTrafficMonitorEndpoint(this._client);

  /// Lists all records from `/tool/traffic-monitor`.
  ///
  /// Equivalent to `GET /tool/traffic-monitor`.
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
      '/tool/traffic-monitor',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/tool/traffic-monitor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tool/traffic-monitor', itemId, proplist: proplist);
  }

  /// Creates a new record at `/tool/traffic-monitor`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// string value
    String? name,

    /// string value
    String? onEvent,
    String? threshold,

    /// Allowed: 'received', 'transmitted'
    String? traffic,

    /// Allowed: 'above', 'always', 'below'
    String? trigger,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/tool/traffic-monitor', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'name': ?name,
      'on-event': ?onEvent,
      'threshold': ?threshold,
      'traffic': ?traffic,
      'trigger': ?trigger,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/tool/traffic-monitor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? onEvent,
    String? threshold,

    /// Allowed: 'received', 'transmitted'
    String? traffic,

    /// Allowed: 'above', 'always', 'below'
    String? trigger,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tool/traffic-monitor', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'interface': ?interface$,
      'name': ?name,
      'numbers': ?numbers,
      'on-event': ?onEvent,
      'threshold': ?threshold,
      'traffic': ?traffic,
      'trigger': ?trigger,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/tool/traffic-monitor`.
  Future<void> remove(String itemId) {
    return _client.remove('/tool/traffic-monitor', itemId);
  }

  /// Calls `POST /tool/traffic-monitor/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-monitor/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-monitor/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-monitor/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-monitor/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'interface', 'name', 'on-event', 'threshold', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-monitor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /tool/traffic-monitor/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-monitor/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-monitor/export` — export.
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
      '/tool/traffic-monitor/export',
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

  /// Calls `POST /tool/traffic-monitor/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-monitor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /tool/traffic-monitor/print` — print.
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

    /// Allowed: 'about', 'comment', 'disabled', 'interface', 'invalid', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'interface', 'invalid', …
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
      '/tool/traffic-monitor/print',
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

  /// Calls `POST /tool/traffic-monitor/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? onEvent,
    String? threshold,

    /// Allowed: 'received', 'transmitted'
    String? traffic,

    /// Allowed: 'above', 'always', 'below'
    String? trigger,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tool/traffic-monitor/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'interface': ?interface$,
        'name': ?name,
        'numbers': ?numbers,
        'on-event': ?onEvent,
        'threshold': ?threshold,
        'traffic': ?traffic,
        'trigger': ?trigger,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tool/wol`.
class ToolWolEndpoint {
  final MikrotikClient _client;
  const ToolWolEndpoint(this._client);
}

/// Typed access to all `/tool/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Tool(client);
/// ros.tool.list();
/// ros.toolBandwidthServer.list();
/// ```
class Tool {
  final MikrotikClient _client;
  Tool(this._client);

  /// `/tool` menu endpoints.
  late final ToolEndpoint tool = ToolEndpoint(_client);

  /// `/tool/bandwidth-server` menu endpoints.
  late final ToolBandwidthServerEndpoint toolBandwidthServer =
      ToolBandwidthServerEndpoint(_client);

  /// `/tool/bandwidth-server/session` menu endpoints.
  late final ToolBandwidthServerSessionEndpoint toolBandwidthServerSession =
      ToolBandwidthServerSessionEndpoint(_client);

  /// `/tool/bandwidth-test` menu endpoints.
  late final ToolBandwidthTestEndpoint toolBandwidthTest =
      ToolBandwidthTestEndpoint(_client);

  /// `/tool/calea` menu endpoints.
  late final ToolCaleaEndpoint toolCalea = ToolCaleaEndpoint(_client);

  /// `/tool/dns-update` menu endpoints.
  late final ToolDnsUpdateEndpoint toolDnsUpdate = ToolDnsUpdateEndpoint(
    _client,
  );

  /// `/tool/e-mail` menu endpoints.
  late final ToolEMailEndpoint toolEMail = ToolEMailEndpoint(_client);

  /// `/tool/e-mail/send` menu endpoints.
  late final ToolEMailSendEndpoint toolEMailSend = ToolEMailSendEndpoint(
    _client,
  );

  /// `/tool/fetch` menu endpoints.
  late final ToolFetchEndpoint toolFetch = ToolFetchEndpoint(_client);

  /// `/tool/flood-ping` menu endpoints.
  late final ToolFloodPingEndpoint toolFloodPing = ToolFloodPingEndpoint(
    _client,
  );

  /// `/tool/graphing` menu endpoints.
  late final ToolGraphingEndpoint toolGraphing = ToolGraphingEndpoint(_client);

  /// `/tool/graphing/interface` menu endpoints.
  late final ToolGraphingInterfaceEndpoint toolGraphingInterface =
      ToolGraphingInterfaceEndpoint(_client);

  /// `/tool/graphing/queue` menu endpoints.
  late final ToolGraphingQueueEndpoint toolGraphingQueue =
      ToolGraphingQueueEndpoint(_client);

  /// `/tool/graphing/resource` menu endpoints.
  late final ToolGraphingResourceEndpoint toolGraphingResource =
      ToolGraphingResourceEndpoint(_client);

  /// `/tool/ip-scan` menu endpoints.
  late final ToolIpScanEndpoint toolIpScan = ToolIpScanEndpoint(_client);

  /// `/tool/mac-scan` menu endpoints.
  late final ToolMacScanEndpoint toolMacScan = ToolMacScanEndpoint(_client);

  /// `/tool/mac-server` menu endpoints.
  late final ToolMacServerEndpoint toolMacServer = ToolMacServerEndpoint(
    _client,
  );

  /// `/tool/mac-server/mac-winbox` menu endpoints.
  late final ToolMacServerMacWinboxEndpoint toolMacServerMacWinbox =
      ToolMacServerMacWinboxEndpoint(_client);

  /// `/tool/mac-server/ping` menu endpoints.
  late final ToolMacServerPingEndpoint toolMacServerPing =
      ToolMacServerPingEndpoint(_client);

  /// `/tool/mac-server/sessions` menu endpoints.
  late final ToolMacServerSessionsEndpoint toolMacServerSessions =
      ToolMacServerSessionsEndpoint(_client);

  /// `/tool/mac-telnet` menu endpoints.
  late final ToolMacTelnetEndpoint toolMacTelnet = ToolMacTelnetEndpoint(
    _client,
  );

  /// `/tool/netwatch` menu endpoints.
  late final ToolNetwatchEndpoint toolNetwatch = ToolNetwatchEndpoint(_client);

  /// `/tool/ping` menu endpoints.
  late final ToolPingEndpoint toolPing = ToolPingEndpoint(_client);

  /// `/tool/ping-speed` menu endpoints.
  late final ToolPingSpeedEndpoint toolPingSpeed = ToolPingSpeedEndpoint(
    _client,
  );

  /// `/tool/profile` menu endpoints.
  late final ToolProfileEndpoint toolProfile = ToolProfileEndpoint(_client);

  /// `/tool/recursive-print` menu endpoints.
  late final ToolRecursivePrintEndpoint toolRecursivePrint =
      ToolRecursivePrintEndpoint(_client);

  /// `/tool/romon` menu endpoints.
  late final ToolRomonEndpoint toolRomon = ToolRomonEndpoint(_client);

  /// `/tool/romon/discover` menu endpoints.
  late final ToolRomonDiscoverEndpoint toolRomonDiscover =
      ToolRomonDiscoverEndpoint(_client);

  /// `/tool/romon/ping` menu endpoints.
  late final ToolRomonPingEndpoint toolRomonPing = ToolRomonPingEndpoint(
    _client,
  );

  /// `/tool/romon/port` menu endpoints.
  late final ToolRomonPortEndpoint toolRomonPort = ToolRomonPortEndpoint(
    _client,
  );

  /// `/tool/romon/ssh` menu endpoints.
  late final ToolRomonSshEndpoint toolRomonSsh = ToolRomonSshEndpoint(_client);

  /// `/tool/sms` menu endpoints.
  late final ToolSmsEndpoint toolSms = ToolSmsEndpoint(_client);

  /// `/tool/sms/inbox` menu endpoints.
  late final ToolSmsInboxEndpoint toolSmsInbox = ToolSmsInboxEndpoint(_client);

  /// `/tool/sms/send` menu endpoints.
  late final ToolSmsSendEndpoint toolSmsSend = ToolSmsSendEndpoint(_client);

  /// `/tool/sniffer` menu endpoints.
  late final ToolSnifferEndpoint toolSniffer = ToolSnifferEndpoint(_client);

  /// `/tool/sniffer/connection` menu endpoints.
  late final ToolSnifferConnectionEndpoint toolSnifferConnection =
      ToolSnifferConnectionEndpoint(_client);

  /// `/tool/sniffer/host` menu endpoints.
  late final ToolSnifferHostEndpoint toolSnifferHost = ToolSnifferHostEndpoint(
    _client,
  );

  /// `/tool/sniffer/packet` menu endpoints.
  late final ToolSnifferPacketEndpoint toolSnifferPacket =
      ToolSnifferPacketEndpoint(_client);

  /// `/tool/sniffer/protocol` menu endpoints.
  late final ToolSnifferProtocolEndpoint toolSnifferProtocol =
      ToolSnifferProtocolEndpoint(_client);

  /// `/tool/sniffer/quick` menu endpoints.
  late final ToolSnifferQuickEndpoint toolSnifferQuick =
      ToolSnifferQuickEndpoint(_client);

  /// `/tool/sniffer/save` menu endpoints.
  late final ToolSnifferSaveEndpoint toolSnifferSave = ToolSnifferSaveEndpoint(
    _client,
  );

  /// `/tool/snmp-get` menu endpoints.
  late final ToolSnmpGetEndpoint toolSnmpGet = ToolSnmpGetEndpoint(_client);

  /// `/tool/snmp-walk` menu endpoints.
  late final ToolSnmpWalkEndpoint toolSnmpWalk = ToolSnmpWalkEndpoint(_client);

  /// `/tool/speed-test` menu endpoints.
  late final ToolSpeedTestEndpoint toolSpeedTest = ToolSpeedTestEndpoint(
    _client,
  );

  /// `/tool/torch` menu endpoints.
  late final ToolTorchEndpoint toolTorch = ToolTorchEndpoint(_client);

  /// `/tool/traceroute` menu endpoints.
  late final ToolTracerouteEndpoint toolTraceroute = ToolTracerouteEndpoint(
    _client,
  );

  /// `/tool/traffic-generator` menu endpoints.
  late final ToolTrafficGeneratorEndpoint toolTrafficGenerator =
      ToolTrafficGeneratorEndpoint(_client);

  /// `/tool/traffic-generator/inject` menu endpoints.
  late final ToolTrafficGeneratorInjectEndpoint toolTrafficGeneratorInject =
      ToolTrafficGeneratorInjectEndpoint(_client);

  /// `/tool/traffic-generator/inject-pcap` menu endpoints.
  late final ToolTrafficGeneratorInjectPcapEndpoint
  toolTrafficGeneratorInjectPcap = ToolTrafficGeneratorInjectPcapEndpoint(
    _client,
  );

  /// `/tool/traffic-generator/packet-template` menu endpoints.
  late final ToolTrafficGeneratorPacketTemplateEndpoint
  toolTrafficGeneratorPacketTemplate =
      ToolTrafficGeneratorPacketTemplateEndpoint(_client);

  /// `/tool/traffic-generator/port` menu endpoints.
  late final ToolTrafficGeneratorPortEndpoint toolTrafficGeneratorPort =
      ToolTrafficGeneratorPortEndpoint(_client);

  /// `/tool/traffic-generator/quick` menu endpoints.
  late final ToolTrafficGeneratorQuickEndpoint toolTrafficGeneratorQuick =
      ToolTrafficGeneratorQuickEndpoint(_client);

  /// `/tool/traffic-generator/raw-packet-template` menu endpoints.
  late final ToolTrafficGeneratorRawPacketTemplateEndpoint
  toolTrafficGeneratorRawPacketTemplate =
      ToolTrafficGeneratorRawPacketTemplateEndpoint(_client);

  /// `/tool/traffic-generator/stats/latency-distribution` menu endpoints.
  late final ToolTrafficGeneratorStatsLatencyDistributionEndpoint
  toolTrafficGeneratorStatsLatencyDistribution =
      ToolTrafficGeneratorStatsLatencyDistributionEndpoint(_client);

  /// `/tool/traffic-generator/stats/port` menu endpoints.
  late final ToolTrafficGeneratorStatsPortEndpoint
  toolTrafficGeneratorStatsPort = ToolTrafficGeneratorStatsPortEndpoint(
    _client,
  );

  /// `/tool/traffic-generator/stats/raw` menu endpoints.
  late final ToolTrafficGeneratorStatsRawEndpoint toolTrafficGeneratorStatsRaw =
      ToolTrafficGeneratorStatsRawEndpoint(_client);

  /// `/tool/traffic-generator/stats/stream` menu endpoints.
  late final ToolTrafficGeneratorStatsStreamEndpoint
  toolTrafficGeneratorStatsStream = ToolTrafficGeneratorStatsStreamEndpoint(
    _client,
  );

  /// `/tool/traffic-generator/stream` menu endpoints.
  late final ToolTrafficGeneratorStreamEndpoint toolTrafficGeneratorStream =
      ToolTrafficGeneratorStreamEndpoint(_client);

  /// `/tool/traffic-monitor` menu endpoints.
  late final ToolTrafficMonitorEndpoint toolTrafficMonitor =
      ToolTrafficMonitorEndpoint(_client);

  /// `/tool/wol` menu endpoints.
  late final ToolWolEndpoint toolWol = ToolWolEndpoint(_client);
}
