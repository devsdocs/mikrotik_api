/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : certificate
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/certificate`.
///
/// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
class CertificateEndpoint {
  final MikrotikClient _client;
  const CertificateEndpoint(this._client);

  /// Lists all records from `/certificate`.
  ///
  /// Equivalent to `GET /certificate`.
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
    return _client.print('/certificate', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/certificate/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/certificate', itemId, proplist: proplist);
  }

  /// Creates a new record at `/certificate`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Certificate common name (string value)
    String? commonName,

    /// Certificate name from which to copy general settings
    String? copyFrom,

    /// Certificate issuer country (string value)
    String? country,

    /// Days certificate will be valid after signing
    String? daysValid,

    /// Certificate public key algorithm
    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512'
    String? digestAlgorithm,

    /// Certificate public key size
    /// Allowed: '1024', '1536', '2048', '4096', '8192', …
    String? keySize,

    /// Certificate usage (digital-signature|content-commitment|key-encipherment|data-encipherment|key-agreement|key-cert-sign|crl-sign|encipher-only|decipher-only|tls-server|tls-client|code-sign|email-protect|timestamp|ocsp-sign|dvcs[,KeyUsage*])
    /// Allowed: 'digital-signature', 'content-commitment', 'key-encipherment', 'data-encipherment', 'key-agreement', …
    String? keyUsage,

    /// Certificate issuer locality (string value)
    String? locality,

    /// Certificate name (string value)
    String? name,

    /// Certificate issuer organization (string value)
    String? organization,

    /// Certificate issuer state (string value)
    String? state,

    /// Certificate subject alternative name
    /// Allowed: 'DNS', 'IP', 'email'
    String? subjectAltName,

    /// Specify service which can use a specific certificate for certificate verification or trust-chain creation (www, sstp). (ipsec|wpa-eap|capsman|fetch|sstp|ovpn|mqtt|email|netwatch|radius|container|userman|lora|wiliot|openflow|tr069|dot1x|dns|www|api|reverse-proxy|logging[,Component*])
    /// Allowed: 'all', 'ipsec', 'wpa-eap', 'capsman', 'fetch', …
    String? trustStore,

    /// Wherever to trust certificate. If yes, certificate will be used for host certificate verification.
    /// Allowed: 'no', 'yes'
    String? trusted,

    /// Certificate issuer organizational unit (string value)
    String? unit,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/certificate', <String, String>{
      'common-name': ?commonName,
      'copy-from': ?copyFrom,
      'country': ?country,
      'days-valid': ?daysValid,
      'digest-algorithm': ?digestAlgorithm,
      'key-size': ?keySize,
      'key-usage': ?keyUsage,
      'locality': ?locality,
      'name': ?name,
      'organization': ?organization,
      'state': ?state,
      'subject-alt-name': ?subjectAltName,
      'trust-store': ?trustStore,
      'trusted': ?trusted,
      'unit': ?unit,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/certificate/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Certificate common name (string value)
    String? commonName,

    /// Certificate issuer country (string value)
    String? country,

    /// Days certificate will be valid after signing
    String? daysValid,

    /// Certificate public key algorithm
    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512'
    String? digestAlgorithm,

    /// Certificate public key size
    /// Allowed: '1024', '1536', '2048', '4096', '8192', …
    String? keySize,

    /// Certificate usage (digital-signature|content-commitment|key-encipherment|data-encipherment|key-agreement|key-cert-sign|crl-sign|encipher-only|decipher-only|tls-server|tls-client|code-sign|email-protect|timestamp|ocsp-sign|dvcs[,KeyUsage*])
    /// Allowed: 'digital-signature', 'content-commitment', 'key-encipherment', 'data-encipherment', 'key-agreement', …
    String? keyUsage,

    /// Certificate issuer locality (string value)
    String? locality,

    /// Certificate name (string value)
    String? name,
    String? numbers,

    /// Certificate issuer organization (string value)
    String? organization,

    /// Certificate issuer state (string value)
    String? state,

    /// Certificate subject alternative name
    /// Allowed: 'DNS', 'IP', 'email'
    String? subjectAltName,

    /// Specify service which can use a specific certificate for certificate verification or trust-chain creation (www, sstp). (ipsec|wpa-eap|capsman|fetch|sstp|ovpn|mqtt|email|netwatch|radius|container|userman|lora|wiliot|openflow|tr069|dot1x|dns|www|api|reverse-proxy|logging[,Component*])
    /// Allowed: 'all', 'ipsec', 'wpa-eap', 'capsman', 'fetch', …
    String? trustStore,

    /// Wherever to trust certificate. If yes, certificate will be used for host certificate verification.
    /// Allowed: 'no', 'yes'
    String? trusted,

    /// Certificate issuer organizational unit (string value)
    String? unit,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/certificate', itemId, <String, String>{
      'common-name': ?commonName,
      'country': ?country,
      'days-valid': ?daysValid,
      'digest-algorithm': ?digestAlgorithm,
      'key-size': ?keySize,
      'key-usage': ?keyUsage,
      'locality': ?locality,
      'name': ?name,
      'numbers': ?numbers,
      'organization': ?organization,
      'state': ?state,
      'subject-alt-name': ?subjectAltName,
      'trust-store': ?trustStore,
      'trusted': ?trusted,
      'unit': ?unit,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/certificate`.
  Future<void> remove(String itemId) {
    return _client.remove('/certificate', itemId);
  }

  /// Calls `POST /certificate/edit` — edit.
  ///
  /// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'common-name', 'country', 'days-valid', 'digest-algorithm', 'key-size', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /certificate/export` — export.
  ///
  /// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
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
      '/certificate/export',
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

  /// Calls `POST /certificate/find` — find.
  ///
  /// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /certificate/print` — print.
  ///
  /// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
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

    /// Allowed: 'about', 'acme-managed', 'acme-status', 'akid', 'authority', …
    String? groupBy,
    String? inactive,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'acme-managed', 'acme-status', 'akid', 'authority', …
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
      '/certificate/print',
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
        'inactive': ?inactive,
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

  /// Calls `POST /certificate/reset` — reset.
  ///
  /// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
  Future<RosResponse> reset({
    /// Certificate common name (string value)
    String? commonName,

    /// Certificate issuer country (string value)
    String? country,

    /// Days certificate will be valid after signing
    String? daysValid,

    /// Certificate public key algorithm
    /// Allowed: 'md5', 'sha1', 'sha256', 'sha384', 'sha512'
    String? digestAlgorithm,

    /// Certificate public key size
    /// Allowed: '1024', '1536', '2048', '4096', '8192', …
    String? keySize,

    /// Certificate usage (digital-signature|content-commitment|key-encipherment|data-encipherment|key-agreement|key-cert-sign|crl-sign|encipher-only|decipher-only|tls-server|tls-client|code-sign|email-protect|timestamp|ocsp-sign|dvcs[,KeyUsage*])
    /// Allowed: 'digital-signature', 'content-commitment', 'key-encipherment', 'data-encipherment', 'key-agreement', …
    String? keyUsage,

    /// Certificate issuer locality (string value)
    String? locality,

    /// Certificate name (string value)
    String? name,
    String? numbers,

    /// Certificate issuer organization (string value)
    String? organization,

    /// Certificate issuer state (string value)
    String? state,

    /// Certificate subject alternative name
    /// Allowed: 'DNS', 'IP', 'email'
    String? subjectAltName,

    /// Specify service which can use a specific certificate for certificate verification or trust-chain creation (www, sstp). (ipsec|wpa-eap|capsman|fetch|sstp|ovpn|mqtt|email|netwatch|radius|container|userman|lora|wiliot|openflow|tr069|dot1x|dns|www|api|reverse-proxy|logging[,Component*])
    /// Allowed: 'all', 'ipsec', 'wpa-eap', 'capsman', 'fetch', …
    String? trustStore,

    /// Wherever to trust certificate. If yes, certificate will be used for host certificate verification.
    /// Allowed: 'no', 'yes'
    String? trusted,

    /// Certificate issuer organizational unit (string value)
    String? unit,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/reset',
      params: <String, String>{
        'common-name': ?commonName,
        'country': ?country,
        'days-valid': ?daysValid,
        'digest-algorithm': ?digestAlgorithm,
        'key-size': ?keySize,
        'key-usage': ?keyUsage,
        'locality': ?locality,
        'name': ?name,
        'numbers': ?numbers,
        'organization': ?organization,
        'state': ?state,
        'subject-alt-name': ?subjectAltName,
        'trust-store': ?trustStore,
        'trusted': ?trusted,
        'unit': ?unit,
        ...extra,
      },
    );
  }

  /// Calls `POST /certificate/unset` — unset.
  ///
  /// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'active', 'inactive'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/certificate/add-acme`.
class CertificateAddAcmeEndpoint {
  final MikrotikClient _client;
  const CertificateAddAcmeEndpoint(this._client);
}

/// Typed endpoints for `/certificate/add-scep`.
class CertificateAddScepEndpoint {
  final MikrotikClient _client;
  const CertificateAddScepEndpoint(this._client);
}

/// Typed endpoints for `/certificate/builtin`.
class CertificateBuiltinEndpoint {
  final MikrotikClient _client;
  const CertificateBuiltinEndpoint(this._client);

  /// Lists all records from `/certificate/builtin`.
  ///
  /// Equivalent to `GET /certificate/builtin`.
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
    return _client.print('/certificate/builtin', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/certificate/builtin/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/certificate/builtin', itemId, proplist: proplist);
  }

  /// Calls `POST /certificate/builtin/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/builtin/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /certificate/builtin/print` — print.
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

    /// Allowed: 'about', 'akid', 'common-name', 'country', 'days-valid', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'akid', 'common-name', 'country', 'days-valid', …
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
      '/certificate/builtin/print',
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

/// Typed endpoints for `/certificate/card-reinstall`.
class CertificateCardReinstallEndpoint {
  final MikrotikClient _client;
  const CertificateCardReinstallEndpoint(this._client);
}

/// Typed endpoints for `/certificate/card-verify`.
class CertificateCardVerifyEndpoint {
  final MikrotikClient _client;
  const CertificateCardVerifyEndpoint(this._client);
}

/// Typed endpoints for `/certificate/create-certificate-request`.
///
/// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
class CertificateCreateCertificateRequestEndpoint {
  final MikrotikClient _client;
  const CertificateCreateCertificateRequestEndpoint(this._client);
}

/// Typed endpoints for `/certificate/crl`.
class CertificateCrlEndpoint {
  final MikrotikClient _client;
  const CertificateCrlEndpoint(this._client);

  /// Lists all records from `/certificate/crl`.
  ///
  /// Equivalent to `GET /certificate/crl`.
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
    return _client.print('/certificate/crl', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/certificate/crl/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/certificate/crl', itemId, proplist: proplist);
  }

  /// Creates a new record at `/certificate/crl`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// string value
    String? url,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/certificate/crl', <String, String>{
      'copy-from': ?copyFrom,
      'url': ?url,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/certificate/crl/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? numbers,

    /// string value
    String? url,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/certificate/crl', itemId, <String, String>{
      'numbers': ?numbers,
      'url': ?url,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/certificate/crl`.
  Future<void> remove(String itemId) {
    return _client.remove('/certificate/crl', itemId);
  }

  /// Calls `POST /certificate/crl/export` — export.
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
      '/certificate/crl/export',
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

  /// Calls `POST /certificate/crl/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/crl/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /certificate/crl/flush` — flush.
  Future<RosResponse> flush([Map<String, String> params = const {}]) {
    return _client.command('/certificate/crl/flush', params: params);
  }

  /// Calls `POST /certificate/crl/print` — print.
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

    /// Allowed: 'about', 'akid', 'cert', 'dynamic', 'expired', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'akid', 'cert', 'dynamic', 'expired', …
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
      '/certificate/crl/print',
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

  /// Calls `POST /certificate/crl/reset` — reset.
  Future<RosResponse> reset({
    String? numbers,

    /// string value
    String? url,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/crl/reset',
      params: <String, String>{'numbers': ?numbers, 'url': ?url, ...extra},
    );
  }
}

/// Typed endpoints for `/certificate/crl/download`.
class CertificateCrlDownloadEndpoint {
  final MikrotikClient _client;
  const CertificateCrlDownloadEndpoint(this._client);
}

/// Typed endpoints for `/certificate/enable-ssl-certificate`.
///
/// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
class CertificateEnableSslCertificateEndpoint {
  final MikrotikClient _client;
  const CertificateEnableSslCertificateEndpoint(this._client);
}

/// Typed endpoints for `/certificate/export-certificate`.
///
/// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
class CertificateExportCertificateEndpoint {
  final MikrotikClient _client;
  const CertificateExportCertificateEndpoint(this._client);
}

/// Typed endpoints for `/certificate/import`.
///
/// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
class CertificateImportEndpoint {
  final MikrotikClient _client;
  const CertificateImportEndpoint(this._client);
}

/// Typed endpoints for `/certificate/issued-revoke`.
class CertificateIssuedRevokeEndpoint {
  final MikrotikClient _client;
  const CertificateIssuedRevokeEndpoint(this._client);
}

/// Typed endpoints for `/certificate/scep-renew`.
class CertificateScepRenewEndpoint {
  final MikrotikClient _client;
  const CertificateScepRenewEndpoint(this._client);
}

/// Typed endpoints for `/certificate/scep-server`.
class CertificateScepServerEndpoint {
  final MikrotikClient _client;
  const CertificateScepServerEndpoint(this._client);

  /// Lists all records from `/certificate/scep-server`.
  ///
  /// Equivalent to `GET /certificate/scep-server`.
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
      '/certificate/scep-server',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/certificate/scep-server/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/certificate/scep-server', itemId, proplist: proplist);
  }

  /// Creates a new record at `/certificate/scep-server`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? caCert,
    String? copyFrom,
    String? daysValid,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'none'
    String? nextCaCert,

    /// string value
    String? path,

    /// 5m..7101w3d6h28m15s    (time interval)
    String? requestLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/certificate/scep-server', <String, String>{
      'ca-cert': ?caCert,
      'copy-from': ?copyFrom,
      'days-valid': ?daysValid,
      'disabled': ?disabled,
      'next-ca-cert': ?nextCaCert,
      'path': ?path,
      'request-lifetime': ?requestLifetime,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/certificate/scep-server/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? caCert,
    String? daysValid,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'none'
    String? nextCaCert,
    String? numbers,

    /// string value
    String? path,

    /// 5m..7101w3d6h28m15s    (time interval)
    String? requestLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/certificate/scep-server', itemId, <String, String>{
      'ca-cert': ?caCert,
      'days-valid': ?daysValid,
      'disabled': ?disabled,
      'next-ca-cert': ?nextCaCert,
      'numbers': ?numbers,
      'path': ?path,
      'request-lifetime': ?requestLifetime,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/certificate/scep-server`.
  Future<void> remove(String itemId) {
    return _client.remove('/certificate/scep-server', itemId);
  }

  /// Calls `POST /certificate/scep-server/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'ca-cert', 'days-valid', 'next-ca-cert', 'path', 'request-lifetime'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /certificate/scep-server/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/export` — export.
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
      '/certificate/scep-server/export',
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

  /// Calls `POST /certificate/scep-server/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/print` — print.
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

    /// Allowed: 'about', 'ca-cert', 'days-valid', 'disabled', 'next-ca-cert', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'ca-cert', 'days-valid', 'disabled', 'next-ca-cert', …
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
      '/certificate/scep-server/print',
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

  /// Calls `POST /certificate/scep-server/reset` — reset.
  Future<RosResponse> reset({
    String? caCert,
    String? daysValid,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'none'
    String? nextCaCert,
    String? numbers,

    /// string value
    String? path,

    /// 5m..7101w3d6h28m15s    (time interval)
    String? requestLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/reset',
      params: <String, String>{
        'ca-cert': ?caCert,
        'days-valid': ?daysValid,
        'disabled': ?disabled,
        'next-ca-cert': ?nextCaCert,
        'numbers': ?numbers,
        'path': ?path,
        'request-lifetime': ?requestLifetime,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/certificate/scep-server/otp`.
class CertificateScepServerOtpEndpoint {
  final MikrotikClient _client;
  const CertificateScepServerOtpEndpoint(this._client);

  /// Lists all records from `/certificate/scep-server/otp`.
  ///
  /// Equivalent to `GET /certificate/scep-server/otp`.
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
      '/certificate/scep-server/otp',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/certificate/scep-server/otp/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/certificate/scep-server/otp',
      itemId,
      proplist: proplist,
    );
  }

  /// Removes the record with [itemId] from `/certificate/scep-server/otp`.
  Future<void> remove(String itemId) {
    return _client.remove('/certificate/scep-server/otp', itemId);
  }

  /// Calls `POST /certificate/scep-server/otp/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/otp/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/otp/generate` — generate.
  Future<RosResponse> generate({
    String? asValue,
    String? minutesValid,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/otp/generate',
      params: <String, String>{
        'as-value': ?asValue,
        'minutes-valid': ?minutesValid,
        ...extra,
      },
    );
  }

  /// Calls `POST /certificate/scep-server/otp/print` — print.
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

    /// Allowed: 'about', 'expired', 'expires', 'password', 'used'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'expired', 'expires', 'password', 'used'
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
      '/certificate/scep-server/otp/print',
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

/// Typed endpoints for `/certificate/scep-server/ra`.
class CertificateScepServerRaEndpoint {
  final MikrotikClient _client;
  const CertificateScepServerRaEndpoint(this._client);

  /// Lists all records from `/certificate/scep-server/ra`.
  ///
  /// Equivalent to `GET /certificate/scep-server/ra`.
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
      '/certificate/scep-server/ra',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/certificate/scep-server/ra/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/certificate/scep-server/ra',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/certificate/scep-server/ra`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? caIdentity,

    /// string value
    String? challengePassword,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'md5', 'sha1', 'sha256'
    String? fingerprintAlgorithm,

    /// string value
    String? name,

    /// Allowed: 'no', 'yes'
    String? onSmartCard,

    /// string value
    String? raPath,

    /// 5m..7101w3d6h28m15s    (time interval)
    String? raTransactionLifetime,

    /// string value
    String? serverUrl,
    String? template,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/certificate/scep-server/ra', <String, String>{
      'ca-identity': ?caIdentity,
      'challenge-password': ?challengePassword,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'fingerprint-algorithm': ?fingerprintAlgorithm,
      'name': ?name,
      'on-smart-card': ?onSmartCard,
      'ra-path': ?raPath,
      'ra-transaction-lifetime': ?raTransactionLifetime,
      'server-url': ?serverUrl,
      'template': ?template,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/certificate/scep-server/ra/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? caIdentity,

    /// string value
    String? challengePassword,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'md5', 'sha1', 'sha256'
    String? fingerprintAlgorithm,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? onSmartCard,

    /// string value
    String? raPath,

    /// 5m..7101w3d6h28m15s    (time interval)
    String? raTransactionLifetime,

    /// string value
    String? serverUrl,
    String? template,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/certificate/scep-server/ra', itemId, <String, String>{
      'ca-identity': ?caIdentity,
      'challenge-password': ?challengePassword,
      'disabled': ?disabled,
      'fingerprint-algorithm': ?fingerprintAlgorithm,
      'name': ?name,
      'numbers': ?numbers,
      'on-smart-card': ?onSmartCard,
      'ra-path': ?raPath,
      'ra-transaction-lifetime': ?raTransactionLifetime,
      'server-url': ?serverUrl,
      'template': ?template,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/certificate/scep-server/ra`.
  Future<void> remove(String itemId) {
    return _client.remove('/certificate/scep-server/ra', itemId);
  }

  /// Calls `POST /certificate/scep-server/ra/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/ra/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/ra/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'ca-identity', 'challenge-password', 'fingerprint-algorithm', 'name', 'on-smart-card', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/ra/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /certificate/scep-server/ra/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/ra/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/ra/export` — export.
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
      '/certificate/scep-server/ra/export',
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

  /// Calls `POST /certificate/scep-server/ra/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/ra/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/ra/print` — print.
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

    /// Allowed: 'about', 'ca-fingerprint', 'ca-identity', 'challenge-password', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'ca-fingerprint', 'ca-identity', 'challenge-password', 'disabled', …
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
      '/certificate/scep-server/ra/print',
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

  /// Calls `POST /certificate/scep-server/ra/renew` — renew.
  Future<RosResponse> renew({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/ra/renew',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/ra/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? caIdentity,

    /// string value
    String? challengePassword,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'md5', 'sha1', 'sha256'
    String? fingerprintAlgorithm,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? onSmartCard,

    /// string value
    String? raPath,

    /// 5m..7101w3d6h28m15s    (time interval)
    String? raTransactionLifetime,

    /// string value
    String? serverUrl,
    String? template,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/ra/reset',
      params: <String, String>{
        'ca-identity': ?caIdentity,
        'challenge-password': ?challengePassword,
        'disabled': ?disabled,
        'fingerprint-algorithm': ?fingerprintAlgorithm,
        'name': ?name,
        'numbers': ?numbers,
        'on-smart-card': ?onSmartCard,
        'ra-path': ?raPath,
        'ra-transaction-lifetime': ?raTransactionLifetime,
        'server-url': ?serverUrl,
        'template': ?template,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/certificate/scep-server/requests`.
class CertificateScepServerRequestsEndpoint {
  final MikrotikClient _client;
  const CertificateScepServerRequestsEndpoint(this._client);

  /// Lists all records from `/certificate/scep-server/requests`.
  ///
  /// Equivalent to `GET /certificate/scep-server/requests`.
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
      '/certificate/scep-server/requests',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/certificate/scep-server/requests/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/certificate/scep-server/requests',
      itemId,
      proplist: proplist,
    );
  }

  /// Removes the record with [itemId] from `/certificate/scep-server/requests`.
  Future<void> remove(String itemId) {
    return _client.remove('/certificate/scep-server/requests', itemId);
  }

  /// Calls `POST /certificate/scep-server/requests/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/scep-server/requests/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /certificate/scep-server/requests/print` — print.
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

    /// Allowed: 'about', 'authority', 'common-name', 'country', 'created', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'authority', 'common-name', 'country', 'created', …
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
      '/certificate/scep-server/requests/print',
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

/// Typed endpoints for `/certificate/scep-server/requests/grant`.
class CertificateScepServerRequestsGrantEndpoint {
  final MikrotikClient _client;
  const CertificateScepServerRequestsGrantEndpoint(this._client);
}

/// Typed endpoints for `/certificate/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class CertificateSettingsEndpoint {
  final MikrotikClient _client;
  const CertificateSettingsEndpoint(this._client);

  /// Lists all records from `/certificate/settings`.
  ///
  /// Equivalent to `GET /certificate/settings`.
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
      '/certificate/settings',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/certificate/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/certificate/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/certificate/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// ipsec|wpa-eap|capsman|fetch|sstp|ovpn|mqtt|email|netwatch|radius|container|userman|lora|wiliot|openflow|tr069|dot1x|dns|www|api|reverse-proxy|logging[,Component*]
    /// Allowed: 'all', 'default', 'untrusted', 'ipsec', 'wpa-eap', …
    String? builtinTrustStore,

    /// Allowed: 'no', 'yes'
    String? crlDownload,

    /// Allowed: 'ram', 'system'
    String? crlStore,

    /// Allowed: 'no', 'yes'
    String? crlUse,

    /// ipsec|wpa-eap|capsman|fetch|sstp|ovpn|mqtt|email|netwatch|radius|container|userman|lora|wiliot|openflow|tr069|dot1x|dns|www|api|reverse-proxy|logging[,CurrentDefaults*]
    /// Allowed: 'ipsec', 'wpa-eap', 'capsman', 'fetch', 'sstp', …
    String? currentDefaults,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/certificate/settings', itemId, <String, String>{
      'builtin-trust-store': ?builtinTrustStore,
      'crl-download': ?crlDownload,
      'crl-store': ?crlStore,
      'crl-use': ?crlUse,
      'current-defaults': ?currentDefaults,
      ...extra,
    });
  }

  /// Calls `POST /certificate/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> edit({
    /// Allowed: 'builtin-trust-store', 'crl-download', 'crl-store', 'crl-use', 'current-defaults'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /certificate/settings/export` — export.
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
      '/certificate/settings/export',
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

  /// Calls `POST /certificate/settings/print` — print.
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
      '/certificate/settings/print',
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

  /// Calls `POST /certificate/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> reset({
    /// ipsec|wpa-eap|capsman|fetch|sstp|ovpn|mqtt|email|netwatch|radius|container|userman|lora|wiliot|openflow|tr069|dot1x|dns|www|api|reverse-proxy|logging[,Component*]
    /// Allowed: 'all', 'default', 'untrusted', 'ipsec', 'wpa-eap', …
    String? builtinTrustStore,

    /// Allowed: 'no', 'yes'
    String? crlDownload,

    /// Allowed: 'ram', 'system'
    String? crlStore,

    /// Allowed: 'no', 'yes'
    String? crlUse,

    /// ipsec|wpa-eap|capsman|fetch|sstp|ovpn|mqtt|email|netwatch|radius|container|userman|lora|wiliot|openflow|tr069|dot1x|dns|www|api|reverse-proxy|logging[,CurrentDefaults*]
    /// Allowed: 'ipsec', 'wpa-eap', 'capsman', 'fetch', 'sstp', …
    String? currentDefaults,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/certificate/settings/reset',
      params: <String, String>{
        'builtin-trust-store': ?builtinTrustStore,
        'crl-download': ?crlDownload,
        'crl-store': ?crlStore,
        'crl-use': ?crlUse,
        'current-defaults': ?currentDefaults,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/certificate/sign`.
class CertificateSignEndpoint {
  final MikrotikClient _client;
  const CertificateSignEndpoint(this._client);
}

/// Typed endpoints for `/certificate/sign-certificate-request`.
///
/// See: [RouterOS Manual — Certificates](https://help.mikrotik.com/docs/spaces/ROS/pages/2555969/Certificates)
class CertificateSignCertificateRequestEndpoint {
  final MikrotikClient _client;
  const CertificateSignCertificateRequestEndpoint(this._client);
}

/// Typed access to all `/certificate/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Certificate(client);
/// ros.certificate.list();
/// ros.certificateAddAcme.list();
/// ```
class Certificate {
  final MikrotikClient _client;
  Certificate(this._client);

  /// `/certificate` menu endpoints.
  late final CertificateEndpoint certificate = CertificateEndpoint(_client);

  /// `/certificate/add-acme` menu endpoints.
  late final CertificateAddAcmeEndpoint certificateAddAcme =
      CertificateAddAcmeEndpoint(_client);

  /// `/certificate/add-scep` menu endpoints.
  late final CertificateAddScepEndpoint certificateAddScep =
      CertificateAddScepEndpoint(_client);

  /// `/certificate/builtin` menu endpoints.
  late final CertificateBuiltinEndpoint certificateBuiltin =
      CertificateBuiltinEndpoint(_client);

  /// `/certificate/card-reinstall` menu endpoints.
  late final CertificateCardReinstallEndpoint certificateCardReinstall =
      CertificateCardReinstallEndpoint(_client);

  /// `/certificate/card-verify` menu endpoints.
  late final CertificateCardVerifyEndpoint certificateCardVerify =
      CertificateCardVerifyEndpoint(_client);

  /// `/certificate/create-certificate-request` menu endpoints.
  late final CertificateCreateCertificateRequestEndpoint
  certificateCreateCertificateRequest =
      CertificateCreateCertificateRequestEndpoint(_client);

  /// `/certificate/crl` menu endpoints.
  late final CertificateCrlEndpoint certificateCrl = CertificateCrlEndpoint(
    _client,
  );

  /// `/certificate/crl/download` menu endpoints.
  late final CertificateCrlDownloadEndpoint certificateCrlDownload =
      CertificateCrlDownloadEndpoint(_client);

  /// `/certificate/enable-ssl-certificate` menu endpoints.
  late final CertificateEnableSslCertificateEndpoint
  certificateEnableSslCertificate = CertificateEnableSslCertificateEndpoint(
    _client,
  );

  /// `/certificate/export-certificate` menu endpoints.
  late final CertificateExportCertificateEndpoint certificateExportCertificate =
      CertificateExportCertificateEndpoint(_client);

  /// `/certificate/import` menu endpoints.
  late final CertificateImportEndpoint certificateImport =
      CertificateImportEndpoint(_client);

  /// `/certificate/issued-revoke` menu endpoints.
  late final CertificateIssuedRevokeEndpoint certificateIssuedRevoke =
      CertificateIssuedRevokeEndpoint(_client);

  /// `/certificate/scep-renew` menu endpoints.
  late final CertificateScepRenewEndpoint certificateScepRenew =
      CertificateScepRenewEndpoint(_client);

  /// `/certificate/scep-server` menu endpoints.
  late final CertificateScepServerEndpoint certificateScepServer =
      CertificateScepServerEndpoint(_client);

  /// `/certificate/scep-server/otp` menu endpoints.
  late final CertificateScepServerOtpEndpoint certificateScepServerOtp =
      CertificateScepServerOtpEndpoint(_client);

  /// `/certificate/scep-server/ra` menu endpoints.
  late final CertificateScepServerRaEndpoint certificateScepServerRa =
      CertificateScepServerRaEndpoint(_client);

  /// `/certificate/scep-server/requests` menu endpoints.
  late final CertificateScepServerRequestsEndpoint
  certificateScepServerRequests = CertificateScepServerRequestsEndpoint(
    _client,
  );

  /// `/certificate/scep-server/requests/grant` menu endpoints.
  late final CertificateScepServerRequestsGrantEndpoint
  certificateScepServerRequestsGrant =
      CertificateScepServerRequestsGrantEndpoint(_client);

  /// `/certificate/settings` menu endpoints.
  late final CertificateSettingsEndpoint certificateSettings =
      CertificateSettingsEndpoint(_client);

  /// `/certificate/sign` menu endpoints.
  late final CertificateSignEndpoint certificateSign = CertificateSignEndpoint(
    _client,
  );

  /// `/certificate/sign-certificate-request` menu endpoints.
  late final CertificateSignCertificateRequestEndpoint
  certificateSignCertificateRequest = CertificateSignCertificateRequestEndpoint(
    _client,
  );
}
