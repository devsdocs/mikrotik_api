/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : openflow
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/openflow`.
///
/// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
class OpenflowEndpoint {
  final MikrotikClient _client;
  const OpenflowEndpoint(this._client);

  /// Lists all records from `/openflow`.
  ///
  /// Equivalent to `GET /openflow`.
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
    return _client.print('/openflow', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/openflow/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/openflow', itemId, proplist: proplist);
  }

  /// Creates a new record at `/openflow`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Name of the certificate from certificate list. Used together with verify-peer parameter.
    /// Allowed: 'none'
    String? certificate,

    /// string value
    String? comment,

    /// Configuration of the connection to the controller. Supported protocols are tcp and tls. Example: tcp/1.2.3.4/6654
    /// Allowed: 'tcp', 'tls'
    String? controllers,
    String? copyFrom,

    /// Datapath ID consisting of two parts (integer number [0..65535] and MAC address) separated with slash.
    String? datapathId,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? isolateControllers,

    /// Reference name of the entry (string value)
    String? name,

    /// Allowed: 'disabled'
    String? passivePort,

    /// Verify peer's identity using certificates
    /// Allowed: 'if-cert-present', 'none', 'required'
    String? verifyPeer,

    /// Version of the OpenFlow standard to be used.
    /// Allowed: '1', '1.3', 'default'
    String? version,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/openflow', <String, String>{
      'certificate': ?certificate,
      'comment': ?comment,
      'controllers': ?controllers,
      'copy-from': ?copyFrom,
      'datapath-id': ?datapathId,
      'disabled': ?disabled,
      'isolate-controllers': ?isolateControllers,
      'name': ?name,
      'passive-port': ?passivePort,
      'verify-peer': ?verifyPeer,
      'version': ?version,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/openflow/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Name of the certificate from certificate list. Used together with verify-peer parameter.
    /// Allowed: 'none'
    String? certificate,

    /// string value
    String? comment,

    /// Configuration of the connection to the controller. Supported protocols are tcp and tls. Example: tcp/1.2.3.4/6654
    /// Allowed: 'tcp', 'tls'
    String? controllers,

    /// Datapath ID consisting of two parts (integer number [0..65535] and MAC address) separated with slash.
    String? datapathId,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? isolateControllers,

    /// Reference name of the entry (string value)
    String? name,
    String? numbers,

    /// Allowed: 'disabled'
    String? passivePort,

    /// Verify peer's identity using certificates
    /// Allowed: 'if-cert-present', 'none', 'required'
    String? verifyPeer,

    /// Version of the OpenFlow standard to be used.
    /// Allowed: '1', '1.3', 'default'
    String? version,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/openflow', itemId, <String, String>{
      'certificate': ?certificate,
      'comment': ?comment,
      'controllers': ?controllers,
      'datapath-id': ?datapathId,
      'disabled': ?disabled,
      'isolate-controllers': ?isolateControllers,
      'name': ?name,
      'numbers': ?numbers,
      'passive-port': ?passivePort,
      'verify-peer': ?verifyPeer,
      'version': ?version,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/openflow`.
  Future<void> remove(String itemId) {
    return _client.remove('/openflow', itemId);
  }

  /// Calls `POST /openflow/comment` — comment.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /openflow/disable` — disable.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /openflow/edit` — edit.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'certificate', 'comment', 'controllers', 'datapath-id', 'isolate-controllers', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /openflow/enable` — enable.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /openflow/export` — export.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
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
      '/openflow/export',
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

  /// Calls `POST /openflow/find` — find.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /openflow/print` — print.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,
    String? fastPath,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'certificate', 'comment', 'controllers', 'datapath-id', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'certificate', 'comment', 'controllers', 'datapath-id', …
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
      '/openflow/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'brief': ?brief,
        'comments': ?comments,
        'count-only': ?countOnly,
        'detail': ?detail,
        'fast-path': ?fastPath,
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

  /// Calls `POST /openflow/reset` — reset.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> reset({
    /// Name of the certificate from certificate list. Used together with verify-peer parameter.
    /// Allowed: 'none'
    String? certificate,

    /// string value
    String? comment,

    /// Configuration of the connection to the controller. Supported protocols are tcp and tls. Example: tcp/1.2.3.4/6654
    /// Allowed: 'tcp', 'tls'
    String? controllers,

    /// Datapath ID consisting of two parts (integer number [0..65535] and MAC address) separated with slash.
    String? datapathId,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? isolateControllers,

    /// Reference name of the entry (string value)
    String? name,
    String? numbers,

    /// Allowed: 'disabled'
    String? passivePort,

    /// Verify peer's identity using certificates
    /// Allowed: 'if-cert-present', 'none', 'required'
    String? verifyPeer,

    /// Version of the OpenFlow standard to be used.
    /// Allowed: '1', '1.3', 'default'
    String? version,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/reset',
      params: <String, String>{
        'certificate': ?certificate,
        'comment': ?comment,
        'controllers': ?controllers,
        'datapath-id': ?datapathId,
        'disabled': ?disabled,
        'isolate-controllers': ?isolateControllers,
        'name': ?name,
        'numbers': ?numbers,
        'passive-port': ?passivePort,
        'verify-peer': ?verifyPeer,
        'version': ?version,
        ...extra,
      },
    );
  }

  /// Calls `POST /openflow/unset` — unset.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'certificate', 'isolate-controllers', 'verify-peer'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/openflow/flow`.
///
/// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
class OpenflowFlowEndpoint {
  final MikrotikClient _client;
  const OpenflowFlowEndpoint(this._client);

  /// Lists all records from `/openflow/flow`.
  ///
  /// Equivalent to `GET /openflow/flow`.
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
    return _client.print('/openflow/flow', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/openflow/flow/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/openflow/flow', itemId, proplist: proplist);
  }

  /// Calls `POST /openflow/flow/find` — find.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/flow/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /openflow/flow/print` — print.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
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

    /// Allowed: 'about', 'actions', 'bytes', 'duration', 'inactive', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'actions', 'bytes', 'duration', 'inactive', …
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
      '/openflow/flow/print',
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
}

/// Typed endpoints for `/openflow/group`.
///
/// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
class OpenflowGroupEndpoint {
  final MikrotikClient _client;
  const OpenflowGroupEndpoint(this._client);

  /// Lists all records from `/openflow/group`.
  ///
  /// Equivalent to `GET /openflow/group`.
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
    return _client.print('/openflow/group', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/openflow/group/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/openflow/group', itemId, proplist: proplist);
  }

  /// Calls `POST /openflow/group/find` — find.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/group/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /openflow/group/print` — print.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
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

    /// Allowed: 'about', 'bucket-count', 'bucket-stats', 'buckets', 'bytes', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bucket-count', 'bucket-stats', 'buckets', 'bytes', …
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
      '/openflow/group/print',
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
}

/// Typed endpoints for `/openflow/meter`.
///
/// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
class OpenflowMeterEndpoint {
  final MikrotikClient _client;
  const OpenflowMeterEndpoint(this._client);

  /// Lists all records from `/openflow/meter`.
  ///
  /// Equivalent to `GET /openflow/meter`.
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
    return _client.print('/openflow/meter', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/openflow/meter/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/openflow/meter', itemId, proplist: proplist);
  }

  /// Calls `POST /openflow/meter/find` — find.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/meter/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /openflow/meter/print` — print.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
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

    /// Allowed: 'about', 'band-count', 'bands', 'bytes', 'duration', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'band-count', 'bands', 'bytes', 'duration', …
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
      '/openflow/meter/print',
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
}

/// Typed endpoints for `/openflow/port`.
///
/// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
class OpenflowPortEndpoint {
  final MikrotikClient _client;
  const OpenflowPortEndpoint(this._client);

  /// Lists all records from `/openflow/port`.
  ///
  /// Equivalent to `GET /openflow/port`.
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
    return _client.print('/openflow/port', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/openflow/port/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/openflow/port', itemId, proplist: proplist);
  }

  /// Creates a new record at `/openflow/port`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the interface to be controlled by the OpenFlow
    /// Allowed: 'ether1'
    String? interface$,

    /// Port ID used to identify interface in flow rules
    String? portId,

    /// Controller name that installed the rule
    String? switch$,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/openflow/port', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'port-id': ?portId,
      'switch': ?switch$,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/openflow/port/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the interface to be controlled by the OpenFlow
    /// Allowed: 'ether1'
    String? interface$,
    String? numbers,

    /// Port ID used to identify interface in flow rules
    String? portId,

    /// Controller name that installed the rule
    String? switch$,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/openflow/port', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'interface': ?interface$,
      'numbers': ?numbers,
      'port-id': ?portId,
      'switch': ?switch$,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/openflow/port`.
  Future<void> remove(String itemId) {
    return _client.remove('/openflow/port', itemId);
  }

  /// Calls `POST /openflow/port/comment` — comment.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/port/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /openflow/port/disable` — disable.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/port/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /openflow/port/edit` — edit.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'interface', 'port-id', 'switch'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/port/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /openflow/port/enable` — enable.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/port/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /openflow/port/export` — export.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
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
      '/openflow/port/export',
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

  /// Calls `POST /openflow/port/find` — find.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/port/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /openflow/port/print` — print.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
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

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'inactive', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'inactive', …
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
      '/openflow/port/print',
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

  /// Calls `POST /openflow/port/reset` — reset.
  ///
  /// See: [RouterOS Manual — Openflow](https://help.mikrotik.com/docs/spaces/ROS/pages/295239685/Openflow)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the interface to be controlled by the OpenFlow
    /// Allowed: 'ether1'
    String? interface$,
    String? numbers,

    /// Port ID used to identify interface in flow rules
    String? portId,

    /// Controller name that installed the rule
    String? switch$,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/openflow/port/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'interface': ?interface$,
        'numbers': ?numbers,
        'port-id': ?portId,
        'switch': ?switch$,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/openflow/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Openflow(client);
/// ros.openflow.list();
/// ros.openflowFlow.list();
/// ```
class Openflow {
  final MikrotikClient _client;
  Openflow(this._client);

  /// `/openflow` menu endpoints.
  late final OpenflowEndpoint openflow = OpenflowEndpoint(_client);

  /// `/openflow/flow` menu endpoints.
  late final OpenflowFlowEndpoint openflowFlow = OpenflowFlowEndpoint(_client);

  /// `/openflow/group` menu endpoints.
  late final OpenflowGroupEndpoint openflowGroup = OpenflowGroupEndpoint(
    _client,
  );

  /// `/openflow/meter` menu endpoints.
  late final OpenflowMeterEndpoint openflowMeter = OpenflowMeterEndpoint(
    _client,
  );

  /// `/openflow/port` menu endpoints.
  late final OpenflowPortEndpoint openflowPort = OpenflowPortEndpoint(_client);
}
