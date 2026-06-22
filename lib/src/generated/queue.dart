/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : queue
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/queue`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueEndpoint {
  final MikrotikClient _client;
  const QueueEndpoint(this._client);

  /// Calls `POST /queue/export` — export.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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
      '/queue/export',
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

  /// Calls `POST /queue/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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

    /// Allowed: 'queued-bytes', 'queued-packets'
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/monitor',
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
}

/// Typed endpoints for `/queue/interface`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueInterfaceEndpoint {
  final MikrotikClient _client;
  const QueueInterfaceEndpoint(this._client);

  /// Lists all records from `/queue/interface`.
  ///
  /// Equivalent to `GET /queue/interface`.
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
    return _client.print('/queue/interface', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/queue/interface/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/queue/interface', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/queue/interface/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ether1', 'lo'
    String? numbers,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/queue/interface', itemId, <String, String>{
      'numbers': ?numbers,
      'queue': ?queue,
      ...extra,
    });
  }

  /// Calls `POST /queue/interface/edit` — edit.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> edit({
    /// Allowed: 'ether1', 'lo'
    String? number,

    /// Allowed: 'queue'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/interface/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /queue/interface/export` — export.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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
      '/queue/interface/export',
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

  /// Calls `POST /queue/interface/find` — find.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/interface/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /queue/interface/print` — print.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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

    /// Allowed: 'ether1', 'lo'
    String? from,

    /// Allowed: 'about', 'active-queue', 'default-queue', 'interface', 'queue'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active-queue', 'default-queue', 'interface', 'queue'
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
      '/queue/interface/print',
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

  /// Calls `POST /queue/interface/reset` — reset.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> reset({
    /// Allowed: 'ether1', 'lo'
    String? numbers,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/interface/reset',
      params: <String, String>{'numbers': ?numbers, 'queue': ?queue, ...extra},
    );
  }
}

/// Typed endpoints for `/queue/simple`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueSimpleEndpoint {
  final MikrotikClient _client;
  const QueueSimpleEndpoint(this._client);

  /// Lists all records from `/queue/simple`.
  ///
  /// Equivalent to `GET /queue/simple`.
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
    return _client.print('/queue/simple', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/queue/simple/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/queue/simple', itemId, proplist: proplist);
  }

  /// Creates a new record at `/queue/simple`.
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

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D/M    (IP prefix)
    /// Allowed: 'ether1', 'lo'
    String? dst,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,

    /// Allowed: 'no-mark', ','
    String? packetMarks,

    /// Allowed: 'none'
    String? parent,
    String? placeBefore,
    String? priority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,

    /// Allowed: 'ether1', 'lo'
    String? target,

    /// Allowed: '!'
    String? time,
    String? totalBucketSize,
    String? totalBurstLimit,
    String? totalBurstThreshold,

    /// time interval
    String? totalBurstTime,
    String? totalLimitAt,
    String? totalMaxLimit,
    String? totalPriority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? totalQueue,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/queue/simple', <String, String>{
      'bucket-size': ?bucketSize,
      'burst-limit': ?burstLimit,
      'burst-threshold': ?burstThreshold,
      'burst-time': ?burstTime,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dst': ?dst,
      'limit-at': ?limitAt,
      'max-limit': ?maxLimit,
      'name': ?name,
      'packet-marks': ?packetMarks,
      'parent': ?parent,
      'place-before': ?placeBefore,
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

  /// Updates the record with [itemId] at `/queue/simple/{id}`.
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

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D/M    (IP prefix)
    /// Allowed: 'ether1', 'lo'
    String? dst,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no-mark', ','
    String? packetMarks,

    /// Allowed: 'none'
    String? parent,
    String? priority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,

    /// Allowed: 'ether1', 'lo'
    String? target,

    /// Allowed: '!'
    String? time,
    String? totalBucketSize,
    String? totalBurstLimit,
    String? totalBurstThreshold,

    /// time interval
    String? totalBurstTime,
    String? totalLimitAt,
    String? totalMaxLimit,
    String? totalPriority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? totalQueue,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/queue/simple', itemId, <String, String>{
      'bucket-size': ?bucketSize,
      'burst-limit': ?burstLimit,
      'burst-threshold': ?burstThreshold,
      'burst-time': ?burstTime,
      'comment': ?comment,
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

  /// Removes the record with [itemId] from `/queue/simple`.
  Future<void> remove(String itemId) {
    return _client.remove('/queue/simple', itemId);
  }

  /// Calls `POST /queue/simple/comment` — comment.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /queue/simple/disable` — disable.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /queue/simple/edit` — edit.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bucket-size', 'burst-limit', 'burst-threshold', 'burst-time', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /queue/simple/enable` — enable.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /queue/simple/export` — export.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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
      '/queue/simple/export',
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

  /// Calls `POST /queue/simple/find` — find.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /queue/simple/move` — move.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /queue/simple/print` — print.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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
    String? oid,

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
      '/queue/simple/print',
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
        'oid': ?oid,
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

  /// Calls `POST /queue/simple/reset` — reset.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> reset({
    String? bucketSize,
    String? burstLimit,
    String? burstThreshold,

    /// time interval
    String? burstTime,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// A.B.C.D/M    (IP prefix)
    /// Allowed: 'ether1', 'lo'
    String? dst,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no-mark', ','
    String? packetMarks,

    /// Allowed: 'none'
    String? parent,
    String? priority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,

    /// Allowed: 'ether1', 'lo'
    String? target,

    /// Allowed: '!'
    String? time,
    String? totalBucketSize,
    String? totalBurstLimit,
    String? totalBurstThreshold,

    /// time interval
    String? totalBurstTime,
    String? totalLimitAt,
    String? totalMaxLimit,
    String? totalPriority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? totalQueue,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/reset',
      params: <String, String>{
        'bucket-size': ?bucketSize,
        'burst-limit': ?burstLimit,
        'burst-threshold': ?burstThreshold,
        'burst-time': ?burstTime,
        'comment': ?comment,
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

  /// Calls `POST /queue/simple/unset` — unset.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'dst', 'target', 'time'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/simple/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/queue/simple/reset-counters`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueSimpleResetCountersEndpoint {
  final MikrotikClient _client;
  const QueueSimpleResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/queue/simple/reset-counters-all`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueSimpleResetCountersAllEndpoint {
  final MikrotikClient _client;
  const QueueSimpleResetCountersAllEndpoint(this._client);
}

/// Typed endpoints for `/queue/tree`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueTreeEndpoint {
  final MikrotikClient _client;
  const QueueTreeEndpoint(this._client);

  /// Lists all records from `/queue/tree`.
  ///
  /// Equivalent to `GET /queue/tree`.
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
    return _client.print('/queue/tree', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/queue/tree/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/queue/tree', itemId, proplist: proplist);
  }

  /// Creates a new record at `/queue/tree`.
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

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,

    /// Allowed: 'no-mark', ','
    String? packetMark,

    /// Allowed: 'global', 'ether1', 'lo'
    String? parent,
    String? priority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/queue/tree', <String, String>{
      'bucket-size': ?bucketSize,
      'burst-limit': ?burstLimit,
      'burst-threshold': ?burstThreshold,
      'burst-time': ?burstTime,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'limit-at': ?limitAt,
      'max-limit': ?maxLimit,
      'name': ?name,
      'packet-mark': ?packetMark,
      'parent': ?parent,
      'priority': ?priority,
      'queue': ?queue,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/queue/tree/{id}`.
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

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no-mark', ','
    String? packetMark,

    /// Allowed: 'global', 'ether1', 'lo'
    String? parent,
    String? priority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/queue/tree', itemId, <String, String>{
      'bucket-size': ?bucketSize,
      'burst-limit': ?burstLimit,
      'burst-threshold': ?burstThreshold,
      'burst-time': ?burstTime,
      'comment': ?comment,
      'disabled': ?disabled,
      'limit-at': ?limitAt,
      'max-limit': ?maxLimit,
      'name': ?name,
      'numbers': ?numbers,
      'packet-mark': ?packetMark,
      'parent': ?parent,
      'priority': ?priority,
      'queue': ?queue,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/queue/tree`.
  Future<void> remove(String itemId) {
    return _client.remove('/queue/tree', itemId);
  }

  /// Calls `POST /queue/tree/comment` — comment.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/tree/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /queue/tree/disable` — disable.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/tree/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /queue/tree/edit` — edit.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'bucket-size', 'burst-limit', 'burst-threshold', 'burst-time', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/tree/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /queue/tree/enable` — enable.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/tree/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /queue/tree/export` — export.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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
      '/queue/tree/export',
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

  /// Calls `POST /queue/tree/find` — find.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/tree/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /queue/tree/print` — print.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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
    String? oid,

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
      '/queue/tree/print',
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
        'oid': ?oid,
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

  /// Calls `POST /queue/tree/reset` — reset.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> reset({
    String? bucketSize,
    String? burstLimit,
    String? burstThreshold,

    /// time interval
    String? burstTime,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? limitAt,
    String? maxLimit,

    /// string value
    String? name,
    String? numbers,

    /// Allowed: 'no-mark', ','
    String? packetMark,

    /// Allowed: 'global', 'ether1', 'lo'
    String? parent,
    String? priority,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queue,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/tree/reset',
      params: <String, String>{
        'bucket-size': ?bucketSize,
        'burst-limit': ?burstLimit,
        'burst-threshold': ?burstThreshold,
        'burst-time': ?burstTime,
        'comment': ?comment,
        'disabled': ?disabled,
        'limit-at': ?limitAt,
        'max-limit': ?maxLimit,
        'name': ?name,
        'numbers': ?numbers,
        'packet-mark': ?packetMark,
        'parent': ?parent,
        'priority': ?priority,
        'queue': ?queue,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/queue/tree/reset-counters`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueTreeResetCountersEndpoint {
  final MikrotikClient _client;
  const QueueTreeResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/queue/tree/reset-counters-all`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueTreeResetCountersAllEndpoint {
  final MikrotikClient _client;
  const QueueTreeResetCountersAllEndpoint(this._client);
}

/// Typed endpoints for `/queue/type`.
///
/// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
class QueueTypeEndpoint {
  final MikrotikClient _client;
  const QueueTypeEndpoint(this._client);

  /// Lists all records from `/queue/type`.
  ///
  /// Equivalent to `GET /queue/type`.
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
    return _client.print('/queue/type', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/queue/type/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/queue/type', itemId, proplist: proplist);
  }

  /// Creates a new record at `/queue/type`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? bfifoLimit,

    /// Allowed: 'aggressive', 'filter', 'none'
    String? cakeAckFilter,

    /// Compensates for ATM cell framing, which is normally found on ADSL links.
    /// Allowed: 'atm', 'none', 'ptm'
    String? cakeAtm,

    /// Automatic capacity estimation based on traffic arriving at this qdisc. This is most likely to be useful with cellular links, which tend to change quality randomly. The Bandwidth Limit parameter can be used in conjunction to specify an initial estimate. The shaper will periodically be set to a bandwidth slightly below the estimated rate. This estimator cannot estimate the bandwidth of links downstream of itself.
    /// Allowed: 'no', 'yes'
    String? cakeAutorateIngress,

    /// Sets the shaper bandwidth.
    String? cakeBandwidth,

    /// CAKE can divide traffic into "tins" based on the Diffserv field:diffserv4 Provides a general-purpose Diffserv implementation with four tins: Bulk (CS1), 6.25% threshold, generally low priority. Best Effort (general), 100% threshold. Video (AF4x, AF3x, CS3, AF2x, CS2, TOS4, TOS1), 50% threshold. Voice (CS7, CS6, EF, VA, CS5, CS4), 25% threshold.diffserv3 (default) Provides a simple, general-purpose Diffserv implementation with three tins: Bulk (CS1), 6.25% threshold, generally low priority. Best Effort (general), 100% threshold. Voice (CS7, CS6, EF, VA, TOS4), 25% threshold, reduced Codel interval.
    /// Allowed: 'besteffort', 'diffserv3', 'diffserv4', 'diffserv8', 'precedence'
    String? cakeDiffserv,

    /// flowblind - Disables flow isolation; all traffic passes through a single queue for each tin.srchost - Flows are defined only by source address. dsthost Flows are defined only by destination address. hosts - Flows are defined by source-destination host pairs. This is host isolation, rather than flow isolation.flows - Flows are defined by the entire 5-tuple of source address, a destination address, transport protocol, source port, and destination port. This is the type of flow isolation performed by SFQ and fq_codel.dual-srchost Flows are defined by the 5-tuple, and fairness is applied first over source addresses, then over individual flows. Good for use on egress traffic from a LAN to the internet, where it'll prevent any LAN host from monopolizing the uplink, regardless of the number of flows they use.dual-dsthost Flows are defined by the 5-tuple, and fairness is applied first over destination addresses, then over individual flows. Good for use on ingress traffic to a LAN from the internet, where it'll prevent any LAN host from monopolizing the downlink, regardless of the number of flows they use.triple-isolate - Flows are defined by the 5-tuple, and fairness is applied over source *and* destination addresses intelligently (ie. not merely by host-pairs), and also over individual flows.nat Instructs Cake to perform a NAT lookup before applying flow- isolation rules, to determine the true addresses and port numbers of the packet, to improve fairness between hosts "inside" the NAT. This has no practical effect in "flowblind" or "flows" modes, or if NAT is performed on a different host.nonat (default) The cake will not perform a NAT lookup. Flow isolation will be performed using the addresses and port numbers directly visible to the interface Cake is attached to.
    /// Allowed: 'dsthost', 'dual-dsthost', 'dual-srchost', 'flowblind', 'flows', …
    String? cakeFlowmode,

    /// Limit the memory consumed by Cake to LIMIT bytes. By default, the limit is calculated based on the bandwidth and RTT settings.
    String? cakeMemlimit,

    /// Rounds each packet (including overhead) up to a minimum length BYTES.
    String? cakeMpu,

    /// Instructs Cake to perform a NAT lookup before applying a flow-isolation rule.
    /// Allowed: 'no', 'yes'
    String? cakeNat,

    /// Adds BYTES to the size of each packet. BYTES may be negative.
    String? cakeOverhead,

    /// Allowed: 'bridged-llcsnap', 'bridged-ptm', 'bridged-vcmux', 'convervative', 'docsis', …
    String? cakeOverheadScheme,

    /// Manually specify an RTT. Default 100ms is suitable for most Internet traffic. (time interval)
    String? cakeRtt,

    /// datacentre - For extremely high-performance 10GigE+ networks only. Equivalent to RTT 100us.lan - For pure Ethernet (not Wi-Fi) networks, at home or in the office. Don't use this when shaping for an Internet access link. Equivalent to RTT 1ms.metro - For traffic mostly within a single city. Equivalent to RTT 10ms. regional For traffic mostly within a European-sized country. Equivalent to RTT 30ms.internet (default) This is suitable for most Internet traffic. Equivalent to RTT 100ms.oceanic - For Internet traffic with generally above-average latency, such as that suffered by Australasian residents. Equivalent to RTT 300ms.satellite - For traffic via geostationary satellites. Equivalent to RTT 1000ms.interplanetary - So named because Jupiter is about 1 light-hour from Earth. Use this to (almost) completely disable AQM actions. Equivalent to RTT 3600s.
    /// Allowed: 'datacentre', 'internet', 'interplanetary', 'lan', 'metro', …
    String? cakeRttScheme,

    /// Apply the wash option to clear all extra DiffServ (but not ECN bits), after priority queuing has taken place.
    /// Allowed: 'no', 'yes'
    String? cakeWash,

    /// Marks packets above a configured threshold with ECN. (time interval)
    String? codelCeThreshold,

    /// An option is used to mark packets instead of dropping them.
    /// Allowed: 'no', 'yes'
    String? codelEcn,

    /// Interval should be set on the order of the worst-case RTT through the bottleneck giving endpoints sufficient time to react. (time interval)
    String? codelInterval,

    /// Queue limit, when the limit is reached, incoming packets are dropped.
    String? codelLimit,

    /// Represents an acceptable minimum persistent queue delay. (time interval)
    String? codelTarget,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? copyFrom,

    /// Marks packets above a configured threshold with ECN. (time interval)
    String? fqCodelCeThreshold,

    /// An option is used to mark packets instead of dropping them.
    /// Allowed: 'no', 'yes'
    String? fqCodelEcn,

    /// A number of flows into which the incoming packets are classified.
    String? fqCodelFlows,

    /// Interval should be set on the order of the worst-case RTT through the bottleneck giving endpoints sufficient time to react. (time interval)
    String? fqCodelInterval,

    /// Queue limit, when the limit is reached, incoming packets are dropped.
    String? fqCodelLimit,

    /// A total number of bytes that can be queued in this FQ-CoDel instance. Will be enforced from the fq-codel-limit parameter.
    String? fqCodelMemlimit,

    /// A number of bytes used as 'deficit' in the fair queuing algorithm. Default (1514 bytes) corresponds to the Ethernet MTU plus the hardware header length of 14 bytes.
    String? fqCodelQuantum,

    /// Represents an acceptable minimum persistent queue delay. (time interval)
    String? fqCodelTarget,

    /// Allowed: 'bfifo', 'cake', 'codel', 'fq-codel', 'mq-pfifo', …
    String? kind,
    String? mqPfifoLimit,

    /// string value
    String? name,
    String? pcqBurstRate,
    String? pcqBurstThreshold,

    /// 1s..7101w3d6h28m15s    (time interval)
    String? pcqBurstTime,

    /// src-address|dst-address|src-port|dst-port[,PcqClassifier*]
    /// Allowed: 'src-address', 'dst-address', 'src-port', 'dst-port'
    String? pcqClassifier,
    String? pcqDstAddressMask,
    String? pcqDstAddress6Mask,
    String? pcqLimit,
    String? pcqRate,
    String? pcqSrcAddressMask,
    String? pcqSrcAddress6Mask,
    String? pcqTotalLimit,
    String? pfifoLimit,
    String? redAvgPacket,
    String? redBurst,
    String? redLimit,
    String? redMaxThreshold,
    String? redMinThreshold,
    String? sfqAllot,
    String? sfqPerturb,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/queue/type', <String, String>{
      'bfifo-limit': ?bfifoLimit,
      'cake-ack-filter': ?cakeAckFilter,
      'cake-atm': ?cakeAtm,
      'cake-autorate-ingress': ?cakeAutorateIngress,
      'cake-bandwidth': ?cakeBandwidth,
      'cake-diffserv': ?cakeDiffserv,
      'cake-flowmode': ?cakeFlowmode,
      'cake-memlimit': ?cakeMemlimit,
      'cake-mpu': ?cakeMpu,
      'cake-nat': ?cakeNat,
      'cake-overhead': ?cakeOverhead,
      'cake-overhead-scheme': ?cakeOverheadScheme,
      'cake-rtt': ?cakeRtt,
      'cake-rtt-scheme': ?cakeRttScheme,
      'cake-wash': ?cakeWash,
      'codel-ce-threshold': ?codelCeThreshold,
      'codel-ecn': ?codelEcn,
      'codel-interval': ?codelInterval,
      'codel-limit': ?codelLimit,
      'codel-target': ?codelTarget,
      'copy-from': ?copyFrom,
      'fq-codel-ce-threshold': ?fqCodelCeThreshold,
      'fq-codel-ecn': ?fqCodelEcn,
      'fq-codel-flows': ?fqCodelFlows,
      'fq-codel-interval': ?fqCodelInterval,
      'fq-codel-limit': ?fqCodelLimit,
      'fq-codel-memlimit': ?fqCodelMemlimit,
      'fq-codel-quantum': ?fqCodelQuantum,
      'fq-codel-target': ?fqCodelTarget,
      'kind': ?kind,
      'mq-pfifo-limit': ?mqPfifoLimit,
      'name': ?name,
      'pcq-burst-rate': ?pcqBurstRate,
      'pcq-burst-threshold': ?pcqBurstThreshold,
      'pcq-burst-time': ?pcqBurstTime,
      'pcq-classifier': ?pcqClassifier,
      'pcq-dst-address-mask': ?pcqDstAddressMask,
      'pcq-dst-address6-mask': ?pcqDstAddress6Mask,
      'pcq-limit': ?pcqLimit,
      'pcq-rate': ?pcqRate,
      'pcq-src-address-mask': ?pcqSrcAddressMask,
      'pcq-src-address6-mask': ?pcqSrcAddress6Mask,
      'pcq-total-limit': ?pcqTotalLimit,
      'pfifo-limit': ?pfifoLimit,
      'red-avg-packet': ?redAvgPacket,
      'red-burst': ?redBurst,
      'red-limit': ?redLimit,
      'red-max-threshold': ?redMaxThreshold,
      'red-min-threshold': ?redMinThreshold,
      'sfq-allot': ?sfqAllot,
      'sfq-perturb': ?sfqPerturb,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/queue/type/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? bfifoLimit,

    /// Allowed: 'aggressive', 'filter', 'none'
    String? cakeAckFilter,

    /// Compensates for ATM cell framing, which is normally found on ADSL links.
    /// Allowed: 'atm', 'none', 'ptm'
    String? cakeAtm,

    /// Automatic capacity estimation based on traffic arriving at this qdisc. This is most likely to be useful with cellular links, which tend to change quality randomly. The Bandwidth Limit parameter can be used in conjunction to specify an initial estimate. The shaper will periodically be set to a bandwidth slightly below the estimated rate. This estimator cannot estimate the bandwidth of links downstream of itself.
    /// Allowed: 'no', 'yes'
    String? cakeAutorateIngress,

    /// Sets the shaper bandwidth.
    String? cakeBandwidth,

    /// CAKE can divide traffic into "tins" based on the Diffserv field:diffserv4 Provides a general-purpose Diffserv implementation with four tins: Bulk (CS1), 6.25% threshold, generally low priority. Best Effort (general), 100% threshold. Video (AF4x, AF3x, CS3, AF2x, CS2, TOS4, TOS1), 50% threshold. Voice (CS7, CS6, EF, VA, CS5, CS4), 25% threshold.diffserv3 (default) Provides a simple, general-purpose Diffserv implementation with three tins: Bulk (CS1), 6.25% threshold, generally low priority. Best Effort (general), 100% threshold. Voice (CS7, CS6, EF, VA, TOS4), 25% threshold, reduced Codel interval.
    /// Allowed: 'besteffort', 'diffserv3', 'diffserv4', 'diffserv8', 'precedence'
    String? cakeDiffserv,

    /// flowblind - Disables flow isolation; all traffic passes through a single queue for each tin.srchost - Flows are defined only by source address. dsthost Flows are defined only by destination address. hosts - Flows are defined by source-destination host pairs. This is host isolation, rather than flow isolation.flows - Flows are defined by the entire 5-tuple of source address, a destination address, transport protocol, source port, and destination port. This is the type of flow isolation performed by SFQ and fq_codel.dual-srchost Flows are defined by the 5-tuple, and fairness is applied first over source addresses, then over individual flows. Good for use on egress traffic from a LAN to the internet, where it'll prevent any LAN host from monopolizing the uplink, regardless of the number of flows they use.dual-dsthost Flows are defined by the 5-tuple, and fairness is applied first over destination addresses, then over individual flows. Good for use on ingress traffic to a LAN from the internet, where it'll prevent any LAN host from monopolizing the downlink, regardless of the number of flows they use.triple-isolate - Flows are defined by the 5-tuple, and fairness is applied over source *and* destination addresses intelligently (ie. not merely by host-pairs), and also over individual flows.nat Instructs Cake to perform a NAT lookup before applying flow- isolation rules, to determine the true addresses and port numbers of the packet, to improve fairness between hosts "inside" the NAT. This has no practical effect in "flowblind" or "flows" modes, or if NAT is performed on a different host.nonat (default) The cake will not perform a NAT lookup. Flow isolation will be performed using the addresses and port numbers directly visible to the interface Cake is attached to.
    /// Allowed: 'dsthost', 'dual-dsthost', 'dual-srchost', 'flowblind', 'flows', …
    String? cakeFlowmode,

    /// Limit the memory consumed by Cake to LIMIT bytes. By default, the limit is calculated based on the bandwidth and RTT settings.
    String? cakeMemlimit,

    /// Rounds each packet (including overhead) up to a minimum length BYTES.
    String? cakeMpu,

    /// Instructs Cake to perform a NAT lookup before applying a flow-isolation rule.
    /// Allowed: 'no', 'yes'
    String? cakeNat,

    /// Adds BYTES to the size of each packet. BYTES may be negative.
    String? cakeOverhead,

    /// Allowed: 'bridged-llcsnap', 'bridged-ptm', 'bridged-vcmux', 'convervative', 'docsis', …
    String? cakeOverheadScheme,

    /// Manually specify an RTT. Default 100ms is suitable for most Internet traffic. (time interval)
    String? cakeRtt,

    /// datacentre - For extremely high-performance 10GigE+ networks only. Equivalent to RTT 100us.lan - For pure Ethernet (not Wi-Fi) networks, at home or in the office. Don't use this when shaping for an Internet access link. Equivalent to RTT 1ms.metro - For traffic mostly within a single city. Equivalent to RTT 10ms. regional For traffic mostly within a European-sized country. Equivalent to RTT 30ms.internet (default) This is suitable for most Internet traffic. Equivalent to RTT 100ms.oceanic - For Internet traffic with generally above-average latency, such as that suffered by Australasian residents. Equivalent to RTT 300ms.satellite - For traffic via geostationary satellites. Equivalent to RTT 1000ms.interplanetary - So named because Jupiter is about 1 light-hour from Earth. Use this to (almost) completely disable AQM actions. Equivalent to RTT 3600s.
    /// Allowed: 'datacentre', 'internet', 'interplanetary', 'lan', 'metro', …
    String? cakeRttScheme,

    /// Apply the wash option to clear all extra DiffServ (but not ECN bits), after priority queuing has taken place.
    /// Allowed: 'no', 'yes'
    String? cakeWash,

    /// Marks packets above a configured threshold with ECN. (time interval)
    String? codelCeThreshold,

    /// An option is used to mark packets instead of dropping them.
    /// Allowed: 'no', 'yes'
    String? codelEcn,

    /// Interval should be set on the order of the worst-case RTT through the bottleneck giving endpoints sufficient time to react. (time interval)
    String? codelInterval,

    /// Queue limit, when the limit is reached, incoming packets are dropped.
    String? codelLimit,

    /// Represents an acceptable minimum persistent queue delay. (time interval)
    String? codelTarget,

    /// Marks packets above a configured threshold with ECN. (time interval)
    String? fqCodelCeThreshold,

    /// An option is used to mark packets instead of dropping them.
    /// Allowed: 'no', 'yes'
    String? fqCodelEcn,

    /// A number of flows into which the incoming packets are classified.
    String? fqCodelFlows,

    /// Interval should be set on the order of the worst-case RTT through the bottleneck giving endpoints sufficient time to react. (time interval)
    String? fqCodelInterval,

    /// Queue limit, when the limit is reached, incoming packets are dropped.
    String? fqCodelLimit,

    /// A total number of bytes that can be queued in this FQ-CoDel instance. Will be enforced from the fq-codel-limit parameter.
    String? fqCodelMemlimit,

    /// A number of bytes used as 'deficit' in the fair queuing algorithm. Default (1514 bytes) corresponds to the Ethernet MTU plus the hardware header length of 14 bytes.
    String? fqCodelQuantum,

    /// Represents an acceptable minimum persistent queue delay. (time interval)
    String? fqCodelTarget,

    /// Allowed: 'bfifo', 'cake', 'codel', 'fq-codel', 'mq-pfifo', …
    String? kind,
    String? mqPfifoLimit,

    /// string value
    String? name,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? numbers,
    String? pcqBurstRate,
    String? pcqBurstThreshold,

    /// 1s..7101w3d6h28m15s    (time interval)
    String? pcqBurstTime,

    /// src-address|dst-address|src-port|dst-port[,PcqClassifier*]
    /// Allowed: 'src-address', 'dst-address', 'src-port', 'dst-port'
    String? pcqClassifier,
    String? pcqDstAddressMask,
    String? pcqDstAddress6Mask,
    String? pcqLimit,
    String? pcqRate,
    String? pcqSrcAddressMask,
    String? pcqSrcAddress6Mask,
    String? pcqTotalLimit,
    String? pfifoLimit,
    String? redAvgPacket,
    String? redBurst,
    String? redLimit,
    String? redMaxThreshold,
    String? redMinThreshold,
    String? sfqAllot,
    String? sfqPerturb,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/queue/type', itemId, <String, String>{
      'bfifo-limit': ?bfifoLimit,
      'cake-ack-filter': ?cakeAckFilter,
      'cake-atm': ?cakeAtm,
      'cake-autorate-ingress': ?cakeAutorateIngress,
      'cake-bandwidth': ?cakeBandwidth,
      'cake-diffserv': ?cakeDiffserv,
      'cake-flowmode': ?cakeFlowmode,
      'cake-memlimit': ?cakeMemlimit,
      'cake-mpu': ?cakeMpu,
      'cake-nat': ?cakeNat,
      'cake-overhead': ?cakeOverhead,
      'cake-overhead-scheme': ?cakeOverheadScheme,
      'cake-rtt': ?cakeRtt,
      'cake-rtt-scheme': ?cakeRttScheme,
      'cake-wash': ?cakeWash,
      'codel-ce-threshold': ?codelCeThreshold,
      'codel-ecn': ?codelEcn,
      'codel-interval': ?codelInterval,
      'codel-limit': ?codelLimit,
      'codel-target': ?codelTarget,
      'fq-codel-ce-threshold': ?fqCodelCeThreshold,
      'fq-codel-ecn': ?fqCodelEcn,
      'fq-codel-flows': ?fqCodelFlows,
      'fq-codel-interval': ?fqCodelInterval,
      'fq-codel-limit': ?fqCodelLimit,
      'fq-codel-memlimit': ?fqCodelMemlimit,
      'fq-codel-quantum': ?fqCodelQuantum,
      'fq-codel-target': ?fqCodelTarget,
      'kind': ?kind,
      'mq-pfifo-limit': ?mqPfifoLimit,
      'name': ?name,
      'numbers': ?numbers,
      'pcq-burst-rate': ?pcqBurstRate,
      'pcq-burst-threshold': ?pcqBurstThreshold,
      'pcq-burst-time': ?pcqBurstTime,
      'pcq-classifier': ?pcqClassifier,
      'pcq-dst-address-mask': ?pcqDstAddressMask,
      'pcq-dst-address6-mask': ?pcqDstAddress6Mask,
      'pcq-limit': ?pcqLimit,
      'pcq-rate': ?pcqRate,
      'pcq-src-address-mask': ?pcqSrcAddressMask,
      'pcq-src-address6-mask': ?pcqSrcAddress6Mask,
      'pcq-total-limit': ?pcqTotalLimit,
      'pfifo-limit': ?pfifoLimit,
      'red-avg-packet': ?redAvgPacket,
      'red-burst': ?redBurst,
      'red-limit': ?redLimit,
      'red-max-threshold': ?redMaxThreshold,
      'red-min-threshold': ?redMinThreshold,
      'sfq-allot': ?sfqAllot,
      'sfq-perturb': ?sfqPerturb,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/queue/type`.
  Future<void> remove(String itemId) {
    return _client.remove('/queue/type', itemId);
  }

  /// Calls `POST /queue/type/edit` — edit.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> edit({
    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? number,

    /// Allowed: 'bfifo-limit', 'cake-ack-filter', 'cake-atm', 'cake-autorate-ingress', 'cake-bandwidth', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/type/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /queue/type/export` — export.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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
      '/queue/type/export',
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

  /// Calls `POST /queue/type/find` — find.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/type/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /queue/type/print` — print.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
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

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? from,

    /// Allowed: 'about', 'bfifo-limit', 'cake-ack-filter', 'cake-atm', 'cake-autorate-ingress', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bfifo-limit', 'cake-ack-filter', 'cake-atm', 'cake-autorate-ingress', …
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
      '/queue/type/print',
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

  /// Calls `POST /queue/type/reset` — reset.
  ///
  /// See: [RouterOS Manual — Queues](https://help.mikrotik.com/docs/spaces/ROS/pages/328088/Queues)
  Future<RosResponse> reset({
    String? bfifoLimit,

    /// Allowed: 'aggressive', 'filter', 'none'
    String? cakeAckFilter,

    /// Compensates for ATM cell framing, which is normally found on ADSL links.
    /// Allowed: 'atm', 'none', 'ptm'
    String? cakeAtm,

    /// Automatic capacity estimation based on traffic arriving at this qdisc. This is most likely to be useful with cellular links, which tend to change quality randomly. The Bandwidth Limit parameter can be used in conjunction to specify an initial estimate. The shaper will periodically be set to a bandwidth slightly below the estimated rate. This estimator cannot estimate the bandwidth of links downstream of itself.
    /// Allowed: 'no', 'yes'
    String? cakeAutorateIngress,

    /// Sets the shaper bandwidth.
    String? cakeBandwidth,

    /// CAKE can divide traffic into "tins" based on the Diffserv field:diffserv4 Provides a general-purpose Diffserv implementation with four tins: Bulk (CS1), 6.25% threshold, generally low priority. Best Effort (general), 100% threshold. Video (AF4x, AF3x, CS3, AF2x, CS2, TOS4, TOS1), 50% threshold. Voice (CS7, CS6, EF, VA, CS5, CS4), 25% threshold.diffserv3 (default) Provides a simple, general-purpose Diffserv implementation with three tins: Bulk (CS1), 6.25% threshold, generally low priority. Best Effort (general), 100% threshold. Voice (CS7, CS6, EF, VA, TOS4), 25% threshold, reduced Codel interval.
    /// Allowed: 'besteffort', 'diffserv3', 'diffserv4', 'diffserv8', 'precedence'
    String? cakeDiffserv,

    /// flowblind - Disables flow isolation; all traffic passes through a single queue for each tin.srchost - Flows are defined only by source address. dsthost Flows are defined only by destination address. hosts - Flows are defined by source-destination host pairs. This is host isolation, rather than flow isolation.flows - Flows are defined by the entire 5-tuple of source address, a destination address, transport protocol, source port, and destination port. This is the type of flow isolation performed by SFQ and fq_codel.dual-srchost Flows are defined by the 5-tuple, and fairness is applied first over source addresses, then over individual flows. Good for use on egress traffic from a LAN to the internet, where it'll prevent any LAN host from monopolizing the uplink, regardless of the number of flows they use.dual-dsthost Flows are defined by the 5-tuple, and fairness is applied first over destination addresses, then over individual flows. Good for use on ingress traffic to a LAN from the internet, where it'll prevent any LAN host from monopolizing the downlink, regardless of the number of flows they use.triple-isolate - Flows are defined by the 5-tuple, and fairness is applied over source *and* destination addresses intelligently (ie. not merely by host-pairs), and also over individual flows.nat Instructs Cake to perform a NAT lookup before applying flow- isolation rules, to determine the true addresses and port numbers of the packet, to improve fairness between hosts "inside" the NAT. This has no practical effect in "flowblind" or "flows" modes, or if NAT is performed on a different host.nonat (default) The cake will not perform a NAT lookup. Flow isolation will be performed using the addresses and port numbers directly visible to the interface Cake is attached to.
    /// Allowed: 'dsthost', 'dual-dsthost', 'dual-srchost', 'flowblind', 'flows', …
    String? cakeFlowmode,

    /// Limit the memory consumed by Cake to LIMIT bytes. By default, the limit is calculated based on the bandwidth and RTT settings.
    String? cakeMemlimit,

    /// Rounds each packet (including overhead) up to a minimum length BYTES.
    String? cakeMpu,

    /// Instructs Cake to perform a NAT lookup before applying a flow-isolation rule.
    /// Allowed: 'no', 'yes'
    String? cakeNat,

    /// Adds BYTES to the size of each packet. BYTES may be negative.
    String? cakeOverhead,

    /// Allowed: 'bridged-llcsnap', 'bridged-ptm', 'bridged-vcmux', 'convervative', 'docsis', …
    String? cakeOverheadScheme,

    /// Manually specify an RTT. Default 100ms is suitable for most Internet traffic. (time interval)
    String? cakeRtt,

    /// datacentre - For extremely high-performance 10GigE+ networks only. Equivalent to RTT 100us.lan - For pure Ethernet (not Wi-Fi) networks, at home or in the office. Don't use this when shaping for an Internet access link. Equivalent to RTT 1ms.metro - For traffic mostly within a single city. Equivalent to RTT 10ms. regional For traffic mostly within a European-sized country. Equivalent to RTT 30ms.internet (default) This is suitable for most Internet traffic. Equivalent to RTT 100ms.oceanic - For Internet traffic with generally above-average latency, such as that suffered by Australasian residents. Equivalent to RTT 300ms.satellite - For traffic via geostationary satellites. Equivalent to RTT 1000ms.interplanetary - So named because Jupiter is about 1 light-hour from Earth. Use this to (almost) completely disable AQM actions. Equivalent to RTT 3600s.
    /// Allowed: 'datacentre', 'internet', 'interplanetary', 'lan', 'metro', …
    String? cakeRttScheme,

    /// Apply the wash option to clear all extra DiffServ (but not ECN bits), after priority queuing has taken place.
    /// Allowed: 'no', 'yes'
    String? cakeWash,

    /// Marks packets above a configured threshold with ECN. (time interval)
    String? codelCeThreshold,

    /// An option is used to mark packets instead of dropping them.
    /// Allowed: 'no', 'yes'
    String? codelEcn,

    /// Interval should be set on the order of the worst-case RTT through the bottleneck giving endpoints sufficient time to react. (time interval)
    String? codelInterval,

    /// Queue limit, when the limit is reached, incoming packets are dropped.
    String? codelLimit,

    /// Represents an acceptable minimum persistent queue delay. (time interval)
    String? codelTarget,

    /// Marks packets above a configured threshold with ECN. (time interval)
    String? fqCodelCeThreshold,

    /// An option is used to mark packets instead of dropping them.
    /// Allowed: 'no', 'yes'
    String? fqCodelEcn,

    /// A number of flows into which the incoming packets are classified.
    String? fqCodelFlows,

    /// Interval should be set on the order of the worst-case RTT through the bottleneck giving endpoints sufficient time to react. (time interval)
    String? fqCodelInterval,

    /// Queue limit, when the limit is reached, incoming packets are dropped.
    String? fqCodelLimit,

    /// A total number of bytes that can be queued in this FQ-CoDel instance. Will be enforced from the fq-codel-limit parameter.
    String? fqCodelMemlimit,

    /// A number of bytes used as 'deficit' in the fair queuing algorithm. Default (1514 bytes) corresponds to the Ethernet MTU plus the hardware header length of 14 bytes.
    String? fqCodelQuantum,

    /// Represents an acceptable minimum persistent queue delay. (time interval)
    String? fqCodelTarget,

    /// Allowed: 'bfifo', 'cake', 'codel', 'fq-codel', 'mq-pfifo', …
    String? kind,
    String? mqPfifoLimit,

    /// string value
    String? name,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? numbers,
    String? pcqBurstRate,
    String? pcqBurstThreshold,

    /// 1s..7101w3d6h28m15s    (time interval)
    String? pcqBurstTime,

    /// src-address|dst-address|src-port|dst-port[,PcqClassifier*]
    /// Allowed: 'src-address', 'dst-address', 'src-port', 'dst-port'
    String? pcqClassifier,
    String? pcqDstAddressMask,
    String? pcqDstAddress6Mask,
    String? pcqLimit,
    String? pcqRate,
    String? pcqSrcAddressMask,
    String? pcqSrcAddress6Mask,
    String? pcqTotalLimit,
    String? pfifoLimit,
    String? redAvgPacket,
    String? redBurst,
    String? redLimit,
    String? redMaxThreshold,
    String? redMinThreshold,
    String? sfqAllot,
    String? sfqPerturb,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/queue/type/reset',
      params: <String, String>{
        'bfifo-limit': ?bfifoLimit,
        'cake-ack-filter': ?cakeAckFilter,
        'cake-atm': ?cakeAtm,
        'cake-autorate-ingress': ?cakeAutorateIngress,
        'cake-bandwidth': ?cakeBandwidth,
        'cake-diffserv': ?cakeDiffserv,
        'cake-flowmode': ?cakeFlowmode,
        'cake-memlimit': ?cakeMemlimit,
        'cake-mpu': ?cakeMpu,
        'cake-nat': ?cakeNat,
        'cake-overhead': ?cakeOverhead,
        'cake-overhead-scheme': ?cakeOverheadScheme,
        'cake-rtt': ?cakeRtt,
        'cake-rtt-scheme': ?cakeRttScheme,
        'cake-wash': ?cakeWash,
        'codel-ce-threshold': ?codelCeThreshold,
        'codel-ecn': ?codelEcn,
        'codel-interval': ?codelInterval,
        'codel-limit': ?codelLimit,
        'codel-target': ?codelTarget,
        'fq-codel-ce-threshold': ?fqCodelCeThreshold,
        'fq-codel-ecn': ?fqCodelEcn,
        'fq-codel-flows': ?fqCodelFlows,
        'fq-codel-interval': ?fqCodelInterval,
        'fq-codel-limit': ?fqCodelLimit,
        'fq-codel-memlimit': ?fqCodelMemlimit,
        'fq-codel-quantum': ?fqCodelQuantum,
        'fq-codel-target': ?fqCodelTarget,
        'kind': ?kind,
        'mq-pfifo-limit': ?mqPfifoLimit,
        'name': ?name,
        'numbers': ?numbers,
        'pcq-burst-rate': ?pcqBurstRate,
        'pcq-burst-threshold': ?pcqBurstThreshold,
        'pcq-burst-time': ?pcqBurstTime,
        'pcq-classifier': ?pcqClassifier,
        'pcq-dst-address-mask': ?pcqDstAddressMask,
        'pcq-dst-address6-mask': ?pcqDstAddress6Mask,
        'pcq-limit': ?pcqLimit,
        'pcq-rate': ?pcqRate,
        'pcq-src-address-mask': ?pcqSrcAddressMask,
        'pcq-src-address6-mask': ?pcqSrcAddress6Mask,
        'pcq-total-limit': ?pcqTotalLimit,
        'pfifo-limit': ?pfifoLimit,
        'red-avg-packet': ?redAvgPacket,
        'red-burst': ?redBurst,
        'red-limit': ?redLimit,
        'red-max-threshold': ?redMaxThreshold,
        'red-min-threshold': ?redMinThreshold,
        'sfq-allot': ?sfqAllot,
        'sfq-perturb': ?sfqPerturb,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/queue/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Queue(client);
/// ros.queue.list();
/// ros.queueInterface.list();
/// ```
class Queue {
  final MikrotikClient _client;
  Queue(this._client);

  /// `/queue` menu endpoints.
  late final QueueEndpoint queue = QueueEndpoint(_client);

  /// `/queue/interface` menu endpoints.
  late final QueueInterfaceEndpoint queueInterface = QueueInterfaceEndpoint(
    _client,
  );

  /// `/queue/simple` menu endpoints.
  late final QueueSimpleEndpoint queueSimple = QueueSimpleEndpoint(_client);

  /// `/queue/simple/reset-counters` menu endpoints.
  late final QueueSimpleResetCountersEndpoint queueSimpleResetCounters =
      QueueSimpleResetCountersEndpoint(_client);

  /// `/queue/simple/reset-counters-all` menu endpoints.
  late final QueueSimpleResetCountersAllEndpoint queueSimpleResetCountersAll =
      QueueSimpleResetCountersAllEndpoint(_client);

  /// `/queue/tree` menu endpoints.
  late final QueueTreeEndpoint queueTree = QueueTreeEndpoint(_client);

  /// `/queue/tree/reset-counters` menu endpoints.
  late final QueueTreeResetCountersEndpoint queueTreeResetCounters =
      QueueTreeResetCountersEndpoint(_client);

  /// `/queue/tree/reset-counters-all` menu endpoints.
  late final QueueTreeResetCountersAllEndpoint queueTreeResetCountersAll =
      QueueTreeResetCountersAllEndpoint(_client);

  /// `/queue/type` menu endpoints.
  late final QueueTypeEndpoint queueType = QueueTypeEndpoint(_client);
}
