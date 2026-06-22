/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : tr069-client
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/tr069-client`.
///
/// See: [RouterOS Manual — TR-069](https://help.mikrotik.com/docs/spaces/ROS/pages/9863195/TR-069)
class Tr069ClientEndpoint {
  final MikrotikClient _client;
  const Tr069ClientEndpoint(this._client);

  /// Lists all records from `/tr069-client`.
  ///
  /// Equivalent to `GET /tr069-client`.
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
    return _client.print('/tr069-client', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/tr069-client/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/tr069-client', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/tr069-client/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// URL of ACS. Examples: "https://example.com:8080/path/", "https://192.168.1.100/"If ACS is accessed using HTTPS, in a client must be imported Root CA to verify ACS server certificate. (string value)
    String? acsUrl,

    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// certificate of client/CPE, which can be used by ACS for extra authentication
    /// Allowed: 'none'
    String? clientCertificate,

    /// string value
    String? connectionRequestPassword,
    String? connectionRequestPort,

    /// string value
    String? connectionRequestUsername,

    /// enable/disable CWMP protocol
    /// Allowed: 'yes', 'no'
    String? enabled,

    /// HTTP authentication password (used by CPE to "login" into ACS) (string value)
    String? password,

    /// enable/disable CPE periodical session initiation. Timer is started after every successful session. When session is started by periodic interval then Inform RPC contains "2 PERIODIC" event. Maps to "Device.ManagementServer.PeriodicInformEnable" Parameter
    /// Allowed: 'no', 'yes'
    String? periodicInformEnabled,

    /// timer interval of periodic inform. Maps to "Device.ManagementServer.PeriodicInformInterval" (1s..7101w3d6h28m15s    (time interval))
    String? periodicInformInterval,

    /// string value
    String? provisioningCode,

    /// HTTP authentication username (used by CPE to "login" into ACS) (string value)
    String? username,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/tr069-client', itemId, <String, String>{
      'acs-url': ?acsUrl,
      'check-certificate': ?checkCertificate,
      'client-certificate': ?clientCertificate,
      'connection-request-password': ?connectionRequestPassword,
      'connection-request-port': ?connectionRequestPort,
      'connection-request-username': ?connectionRequestUsername,
      'enabled': ?enabled,
      'password': ?password,
      'periodic-inform-enabled': ?periodicInformEnabled,
      'periodic-inform-interval': ?periodicInformInterval,
      'provisioning-code': ?provisioningCode,
      'username': ?username,
      ...extra,
    });
  }

  /// Calls `POST /tr069-client/edit` — edit.
  ///
  /// See: [RouterOS Manual — TR-069](https://help.mikrotik.com/docs/spaces/ROS/pages/9863195/TR-069)
  Future<RosResponse> edit({
    /// Allowed: 'acs-url', 'check-certificate', 'client-certificate', 'connection-request-password', 'connection-request-port', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tr069-client/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /tr069-client/export` — export.
  ///
  /// See: [RouterOS Manual — TR-069](https://help.mikrotik.com/docs/spaces/ROS/pages/9863195/TR-069)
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
      '/tr069-client/export',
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

  /// Calls `POST /tr069-client/print` — print.
  ///
  /// See: [RouterOS Manual — TR-069](https://help.mikrotik.com/docs/spaces/ROS/pages/9863195/TR-069)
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
      '/tr069-client/print',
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

  /// Calls `POST /tr069-client/reset` — reset.
  ///
  /// See: [RouterOS Manual — TR-069](https://help.mikrotik.com/docs/spaces/ROS/pages/9863195/TR-069)
  Future<RosResponse> reset({
    /// URL of ACS. Examples: "https://example.com:8080/path/", "https://192.168.1.100/"If ACS is accessed using HTTPS, in a client must be imported Root CA to verify ACS server certificate. (string value)
    String? acsUrl,

    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// certificate of client/CPE, which can be used by ACS for extra authentication
    /// Allowed: 'none'
    String? clientCertificate,

    /// string value
    String? connectionRequestPassword,
    String? connectionRequestPort,

    /// string value
    String? connectionRequestUsername,

    /// enable/disable CWMP protocol
    /// Allowed: 'yes', 'no'
    String? enabled,

    /// HTTP authentication password (used by CPE to "login" into ACS) (string value)
    String? password,

    /// enable/disable CPE periodical session initiation. Timer is started after every successful session. When session is started by periodic interval then Inform RPC contains "2 PERIODIC" event. Maps to "Device.ManagementServer.PeriodicInformEnable" Parameter
    /// Allowed: 'no', 'yes'
    String? periodicInformEnabled,

    /// timer interval of periodic inform. Maps to "Device.ManagementServer.PeriodicInformInterval" (1s..7101w3d6h28m15s    (time interval))
    String? periodicInformInterval,

    /// string value
    String? provisioningCode,

    /// HTTP authentication username (used by CPE to "login" into ACS) (string value)
    String? username,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/tr069-client/reset',
      params: <String, String>{
        'acs-url': ?acsUrl,
        'check-certificate': ?checkCertificate,
        'client-certificate': ?clientCertificate,
        'connection-request-password': ?connectionRequestPassword,
        'connection-request-port': ?connectionRequestPort,
        'connection-request-username': ?connectionRequestUsername,
        'enabled': ?enabled,
        'password': ?password,
        'periodic-inform-enabled': ?periodicInformEnabled,
        'periodic-inform-interval': ?periodicInformInterval,
        'provisioning-code': ?provisioningCode,
        'username': ?username,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/tr069-client/reset-tr069-config`.
class Tr069ClientResetTr069ConfigEndpoint {
  final MikrotikClient _client;
  const Tr069ClientResetTr069ConfigEndpoint(this._client);
}

/// Typed access to all `/tr069-client/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Tr069Client(client);
/// ros.tr069Client.list();
/// ros.tr069ClientResetTr069Config.list();
/// ```
class Tr069Client {
  final MikrotikClient _client;
  Tr069Client(this._client);

  /// `/tr069-client` menu endpoints.
  late final Tr069ClientEndpoint tr069Client = Tr069ClientEndpoint(_client);

  /// `/tr069-client/reset-tr069-config` menu endpoints.
  late final Tr069ClientResetTr069ConfigEndpoint tr069ClientResetTr069Config =
      Tr069ClientResetTr069ConfigEndpoint(_client);
}
