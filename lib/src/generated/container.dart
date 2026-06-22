/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : container
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/container`.
///
/// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
class ContainerEndpoint {
  final MikrotikClient _client;
  const ContainerEndpoint(this._client);

  /// Lists all records from `/container`.
  ///
  /// Equivalent to `GET /container`.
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
    return _client.print('/container', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/container/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/container', itemId, proplist: proplist);
  }

  /// Creates a new record at `/container`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// The main purpose of a CMD is to provide defaults for an executing container. These defaults can include an executable, or they can omit the executable, in which case you must specify an ENTRYPOINT instruction as well. (string value)
    String? cmd,

    /// Short description (string value)
    String? comment,
    String? copyFrom,

    /// specifies which CPU cores the container is allowed to run on
    /// Allowed: 'cpu0', ','
    String? cpuList,
    String? defaultDns,

    /// passes through physical device to the container
    /// Allowed: '"0000:00:00.0"', '"0000:00:01.0"', '"0000:00:01.1"', '"0000:00:01.3"', '"0000:00:02.0"', …
    String? devices,

    /// If container needs different DNS, it can be configured here
    String? dns,

    /// string value
    String? domainName,

    /// string value
    String? entrypoint,

    /// Allowed: '!'
    String? env,
    String? envlists,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// string value
    String? healthcheckCmd,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckInterval,
    String? healthcheckRetries,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckStartInterval,

    /// time interval
    String? healthcheckStartPeriod,

    /// string value
    String? healthcheckStatus,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckTimeout,

    /// Assigning a hostname to a container helps in identifying and managing the container more easily (string value)
    String? hostname,

    /// string value, min length 1
    String? hosts,

    /// veth interface to be used with the container
    String? interface$,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? layerDir,

    /// if set to yes, all container-generated output will be shown in the RouterOS log
    /// Allowed: 'no', 'yes'
    String? logging,

    /// RAM usage limit in bytes for a specific container
    /// Allowed: 'unlimited'
    String? memoryHigh,

    /// max RAM usage limit in bytes per container (The container process will be terminated if the memory-max value is smaller than the container memory-current.)
    /// Allowed: 'unlimited'
    String? memoryMax,

    /// specify directory to be used as a mount
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? mount,

    /// mounts from /container/mounts/ sub-menu to be used with this container
    String? mountlists,

    /// string value
    String? name,

    /// the container image name to be installed if an external registry is used (configured under /container/config set registry-url=...) (string value)
    String? remoteImage,

    /// time interval
    String? restartInterval,
    String? restartMaxCount,

    /// Allowed: 'always', 'no', 'on-failure'
    String? restartPolicy,

    /// used to save container store outside main memory
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? rootDir,

    /// Enters the container shell of a running container. (string value)
    String? shell,

    /// Allowed: 'unlimited'
    String? shmSize,

    /// if set to yes, the container will be started automatically on device start-up.
    /// Allowed: 'no', 'yes'
    String? startOnBoot,

    /// Allowed: 'no', 'yes'
    String? stopOnUnhealthy,

    /// Type of Linux signal to send when container was not stopped after 10 seconds
    /// Allowed: '1-SIGHUP', '10-SIGUSR1', '11-SIGSEGV', '12-SIGUSR2', '13-SIGPIPE', …
    String? stopSignal,

    /// time interval
    String? stopTime,

    /// string value, min length 1
    String? tmpfs,

    /// sets the user and group the container process runs as before execution. (string value)
    String? user,

    /// the working directory for cmd entrypoint (string value)
    String? workdir,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/container', <String, String>{
      'check-certificate': ?checkCertificate,
      'cmd': ?cmd,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'cpu-list': ?cpuList,
      'default-dns': ?defaultDns,
      'devices': ?devices,
      'dns': ?dns,
      'domain-name': ?domainName,
      'entrypoint': ?entrypoint,
      'env': ?env,
      'envlists': ?envlists,
      'file': ?file,
      'healthcheck-cmd': ?healthcheckCmd,
      'healthcheck-interval': ?healthcheckInterval,
      'healthcheck-retries': ?healthcheckRetries,
      'healthcheck-start-interval': ?healthcheckStartInterval,
      'healthcheck-start-period': ?healthcheckStartPeriod,
      'healthcheck-status': ?healthcheckStatus,
      'healthcheck-timeout': ?healthcheckTimeout,
      'hostname': ?hostname,
      'hosts': ?hosts,
      'interface': ?interface$,
      'layer-dir': ?layerDir,
      'logging': ?logging,
      'memory-high': ?memoryHigh,
      'memory-max': ?memoryMax,
      'mount': ?mount,
      'mountlists': ?mountlists,
      'name': ?name,
      'remote-image': ?remoteImage,
      'restart-interval': ?restartInterval,
      'restart-max-count': ?restartMaxCount,
      'restart-policy': ?restartPolicy,
      'root-dir': ?rootDir,
      'shell': ?shell,
      'shm-size': ?shmSize,
      'start-on-boot': ?startOnBoot,
      'stop-on-unhealthy': ?stopOnUnhealthy,
      'stop-signal': ?stopSignal,
      'stop-time': ?stopTime,
      'tmpfs': ?tmpfs,
      'user': ?user,
      'workdir': ?workdir,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/container/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// The main purpose of a CMD is to provide defaults for an executing container. These defaults can include an executable, or they can omit the executable, in which case you must specify an ENTRYPOINT instruction as well. (string value)
    String? cmd,

    /// Short description (string value)
    String? comment,

    /// specifies which CPU cores the container is allowed to run on
    /// Allowed: 'cpu0', ','
    String? cpuList,
    String? defaultDns,

    /// passes through physical device to the container
    /// Allowed: '"0000:00:00.0"', '"0000:00:01.0"', '"0000:00:01.1"', '"0000:00:01.3"', '"0000:00:02.0"', …
    String? devices,

    /// If container needs different DNS, it can be configured here
    String? dns,

    /// string value
    String? domainName,

    /// string value
    String? entrypoint,

    /// Allowed: '!'
    String? env,
    String? envlists,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// string value
    String? healthcheckCmd,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckInterval,
    String? healthcheckRetries,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckStartInterval,

    /// time interval
    String? healthcheckStartPeriod,

    /// string value
    String? healthcheckStatus,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckTimeout,

    /// Assigning a hostname to a container helps in identifying and managing the container more easily (string value)
    String? hostname,

    /// string value, min length 1
    String? hosts,

    /// veth interface to be used with the container
    String? interface$,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? layerDir,

    /// if set to yes, all container-generated output will be shown in the RouterOS log
    /// Allowed: 'no', 'yes'
    String? logging,

    /// RAM usage limit in bytes for a specific container
    /// Allowed: 'unlimited'
    String? memoryHigh,

    /// max RAM usage limit in bytes per container (The container process will be terminated if the memory-max value is smaller than the container memory-current.)
    /// Allowed: 'unlimited'
    String? memoryMax,

    /// specify directory to be used as a mount
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? mount,

    /// mounts from /container/mounts/ sub-menu to be used with this container
    String? mountlists,

    /// string value
    String? name,
    String? numbers,

    /// the container image name to be installed if an external registry is used (configured under /container/config set registry-url=...) (string value)
    String? remoteImage,

    /// time interval
    String? restartInterval,
    String? restartMaxCount,

    /// Allowed: 'always', 'no', 'on-failure'
    String? restartPolicy,

    /// used to save container store outside main memory
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? rootDir,

    /// Enters the container shell of a running container. (string value)
    String? shell,

    /// Allowed: 'unlimited'
    String? shmSize,

    /// if set to yes, the container will be started automatically on device start-up.
    /// Allowed: 'no', 'yes'
    String? startOnBoot,

    /// Allowed: 'no', 'yes'
    String? stopOnUnhealthy,

    /// Type of Linux signal to send when container was not stopped after 10 seconds
    /// Allowed: '1-SIGHUP', '10-SIGUSR1', '11-SIGSEGV', '12-SIGUSR2', '13-SIGPIPE', …
    String? stopSignal,

    /// time interval
    String? stopTime,

    /// string value, min length 1
    String? tmpfs,

    /// sets the user and group the container process runs as before execution. (string value)
    String? user,

    /// the working directory for cmd entrypoint (string value)
    String? workdir,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/container', itemId, <String, String>{
      'check-certificate': ?checkCertificate,
      'cmd': ?cmd,
      'comment': ?comment,
      'cpu-list': ?cpuList,
      'default-dns': ?defaultDns,
      'devices': ?devices,
      'dns': ?dns,
      'domain-name': ?domainName,
      'entrypoint': ?entrypoint,
      'env': ?env,
      'envlists': ?envlists,
      'file': ?file,
      'healthcheck-cmd': ?healthcheckCmd,
      'healthcheck-interval': ?healthcheckInterval,
      'healthcheck-retries': ?healthcheckRetries,
      'healthcheck-start-interval': ?healthcheckStartInterval,
      'healthcheck-start-period': ?healthcheckStartPeriod,
      'healthcheck-status': ?healthcheckStatus,
      'healthcheck-timeout': ?healthcheckTimeout,
      'hostname': ?hostname,
      'hosts': ?hosts,
      'interface': ?interface$,
      'layer-dir': ?layerDir,
      'logging': ?logging,
      'memory-high': ?memoryHigh,
      'memory-max': ?memoryMax,
      'mount': ?mount,
      'mountlists': ?mountlists,
      'name': ?name,
      'numbers': ?numbers,
      'remote-image': ?remoteImage,
      'restart-interval': ?restartInterval,
      'restart-max-count': ?restartMaxCount,
      'restart-policy': ?restartPolicy,
      'root-dir': ?rootDir,
      'shell': ?shell,
      'shm-size': ?shmSize,
      'start-on-boot': ?startOnBoot,
      'stop-on-unhealthy': ?stopOnUnhealthy,
      'stop-signal': ?stopSignal,
      'stop-time': ?stopTime,
      'tmpfs': ?tmpfs,
      'user': ?user,
      'workdir': ?workdir,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/container`.
  Future<void> remove(String itemId) {
    return _client.remove('/container', itemId);
  }

  /// Calls `POST /container/comment` — comment.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> comment({
    /// Short description (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/edit` — edit.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'check-certificate', 'cmd', 'comment', 'cpu-list', 'default-dns', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/export` — export.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> export$({
    String? compact,

    /// container *tar.gz tarball if the container is imported from a file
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
      '/container/export',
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

  /// Calls `POST /container/find` — find.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /container/print` — print.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'arch', 'check-certificate', 'cmd', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? json,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'arch', 'check-certificate', 'cmd', 'comment', …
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
      '/container/print',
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
        'json': ?json,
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

  /// Calls `POST /container/reset` — reset.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// The main purpose of a CMD is to provide defaults for an executing container. These defaults can include an executable, or they can omit the executable, in which case you must specify an ENTRYPOINT instruction as well. (string value)
    String? cmd,

    /// Short description (string value)
    String? comment,

    /// specifies which CPU cores the container is allowed to run on
    /// Allowed: 'cpu0', ','
    String? cpuList,
    String? defaultDns,

    /// passes through physical device to the container
    /// Allowed: '"0000:00:00.0"', '"0000:00:01.0"', '"0000:00:01.1"', '"0000:00:01.3"', '"0000:00:02.0"', …
    String? devices,

    /// If container needs different DNS, it can be configured here
    String? dns,

    /// string value
    String? domainName,

    /// string value
    String? entrypoint,

    /// Allowed: '!'
    String? env,
    String? envlists,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// string value
    String? healthcheckCmd,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckInterval,
    String? healthcheckRetries,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckStartInterval,

    /// time interval
    String? healthcheckStartPeriod,

    /// string value
    String? healthcheckStatus,

    /// 1s..7w17h2m47s295ms    (time interval)
    String? healthcheckTimeout,

    /// Assigning a hostname to a container helps in identifying and managing the container more easily (string value)
    String? hostname,

    /// string value, min length 1
    String? hosts,

    /// veth interface to be used with the container
    String? interface$,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? layerDir,

    /// if set to yes, all container-generated output will be shown in the RouterOS log
    /// Allowed: 'no', 'yes'
    String? logging,

    /// RAM usage limit in bytes for a specific container
    /// Allowed: 'unlimited'
    String? memoryHigh,

    /// max RAM usage limit in bytes per container (The container process will be terminated if the memory-max value is smaller than the container memory-current.)
    /// Allowed: 'unlimited'
    String? memoryMax,

    /// specify directory to be used as a mount
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? mount,

    /// mounts from /container/mounts/ sub-menu to be used with this container
    String? mountlists,

    /// string value
    String? name,
    String? numbers,

    /// the container image name to be installed if an external registry is used (configured under /container/config set registry-url=...) (string value)
    String? remoteImage,

    /// time interval
    String? restartInterval,
    String? restartMaxCount,

    /// Allowed: 'always', 'no', 'on-failure'
    String? restartPolicy,

    /// used to save container store outside main memory
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? rootDir,

    /// Enters the container shell of a running container. (string value)
    String? shell,

    /// Allowed: 'unlimited'
    String? shmSize,

    /// if set to yes, the container will be started automatically on device start-up.
    /// Allowed: 'no', 'yes'
    String? startOnBoot,

    /// Allowed: 'no', 'yes'
    String? stopOnUnhealthy,

    /// Type of Linux signal to send when container was not stopped after 10 seconds
    /// Allowed: '1-SIGHUP', '10-SIGUSR1', '11-SIGSEGV', '12-SIGUSR2', '13-SIGPIPE', …
    String? stopSignal,

    /// time interval
    String? stopTime,

    /// string value, min length 1
    String? tmpfs,

    /// sets the user and group the container process runs as before execution. (string value)
    String? user,

    /// the working directory for cmd entrypoint (string value)
    String? workdir,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/reset',
      params: <String, String>{
        'check-certificate': ?checkCertificate,
        'cmd': ?cmd,
        'comment': ?comment,
        'cpu-list': ?cpuList,
        'default-dns': ?defaultDns,
        'devices': ?devices,
        'dns': ?dns,
        'domain-name': ?domainName,
        'entrypoint': ?entrypoint,
        'env': ?env,
        'envlists': ?envlists,
        'file': ?file,
        'healthcheck-cmd': ?healthcheckCmd,
        'healthcheck-interval': ?healthcheckInterval,
        'healthcheck-retries': ?healthcheckRetries,
        'healthcheck-start-interval': ?healthcheckStartInterval,
        'healthcheck-start-period': ?healthcheckStartPeriod,
        'healthcheck-status': ?healthcheckStatus,
        'healthcheck-timeout': ?healthcheckTimeout,
        'hostname': ?hostname,
        'hosts': ?hosts,
        'interface': ?interface$,
        'layer-dir': ?layerDir,
        'logging': ?logging,
        'memory-high': ?memoryHigh,
        'memory-max': ?memoryMax,
        'mount': ?mount,
        'mountlists': ?mountlists,
        'name': ?name,
        'numbers': ?numbers,
        'remote-image': ?remoteImage,
        'restart-interval': ?restartInterval,
        'restart-max-count': ?restartMaxCount,
        'restart-policy': ?restartPolicy,
        'root-dir': ?rootDir,
        'shell': ?shell,
        'shm-size': ?shmSize,
        'start-on-boot': ?startOnBoot,
        'stop-on-unhealthy': ?stopOnUnhealthy,
        'stop-signal': ?stopSignal,
        'stop-time': ?stopTime,
        'tmpfs': ?tmpfs,
        'user': ?user,
        'workdir': ?workdir,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/restart` — restart.
  Future<RosResponse> restart({
    String? asValue,
    String? number,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/restart',
      params: <String, String>{
        'as-value': ?asValue,
        'number': ?number,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/run` — run.
  Future<RosResponse> run({
    String? asValue,

    /// string value
    String? cmd,
    String? detach,

    /// string value
    String? entrypoint,
    String? interactive,

    /// string value
    String? lineSeparator,
    String? number,
    String? tty,

    /// string value
    String? user,

    /// string value
    String? workdir,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/run',
      params: <String, String>{
        'as-value': ?asValue,
        'cmd': ?cmd,
        'detach': ?detach,
        'entrypoint': ?entrypoint,
        'interactive': ?interactive,
        'line-separator': ?lineSeparator,
        'number': ?number,
        'tty': ?tty,
        'user': ?user,
        'workdir': ?workdir,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/start` — start.
  Future<RosResponse> start({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/start',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /container/stop` — stop.
  Future<RosResponse> stop({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/stop',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /container/unset` — unset.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'cmd', 'dns', 'entrypoint', 'healthcheck-cmd', 'healthcheck-interval', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/update` — update.
  Future<RosResponse> update({
    String? asValue,
    String? number,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/update',
      params: <String, String>{
        'as-value': ?asValue,
        'number': ?number,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/container/config`.
///
/// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
class ContainerConfigEndpoint {
  final MikrotikClient _client;
  const ContainerConfigEndpoint(this._client);

  /// Lists all records from `/container/config`.
  ///
  /// Equivalent to `GET /container/config`.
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
    return _client.print('/container/config', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/container/config/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/container/config', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/container/config/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? layerDir,

    /// RAM usage limit in bytes for a specific container
    /// Allowed: 'unlimited'
    String? memoryHigh,

    /// max RAM usage limit in bytes per container (The container process will be terminated if the memory-max value is smaller than the container memory-current.)
    /// Allowed: 'unlimited'
    String? memoryMax,

    /// Specifies the password for authentication ( starting from ROS 7.8) (string value)
    String? password,

    /// external registry url from where the container will be downloaded (default : https://lscr.io/ ) (string value)
    String? registryUrl,

    /// container extraction directory
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? tmpdir,

    /// Specifies the username for authentication ( starting from ROS 7.8) (string value)
    String? username,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/container/config', itemId, <String, String>{
      'layer-dir': ?layerDir,
      'memory-high': ?memoryHigh,
      'memory-max': ?memoryMax,
      'password': ?password,
      'registry-url': ?registryUrl,
      'tmpdir': ?tmpdir,
      'username': ?username,
      ...extra,
    });
  }

  /// Calls `POST /container/config/edit` — edit.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> edit({
    /// Allowed: 'layer-dir', 'memory-high', 'memory-max', 'password', 'registry-url', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/config/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /container/config/export` — export.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> export$({
    String? compact,

    /// container *tar.gz tarball if the container is imported from a file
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
      '/container/config/export',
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

  /// Calls `POST /container/config/print` — print.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? showSensitive,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/config/print',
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

  /// Calls `POST /container/config/reset` — reset.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> reset({
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? layerDir,

    /// RAM usage limit in bytes for a specific container
    /// Allowed: 'unlimited'
    String? memoryHigh,

    /// max RAM usage limit in bytes per container (The container process will be terminated if the memory-max value is smaller than the container memory-current.)
    /// Allowed: 'unlimited'
    String? memoryMax,

    /// Specifies the password for authentication ( starting from ROS 7.8) (string value)
    String? password,

    /// external registry url from where the container will be downloaded (default : https://lscr.io/ ) (string value)
    String? registryUrl,

    /// container extraction directory
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? tmpdir,

    /// Specifies the username for authentication ( starting from ROS 7.8) (string value)
    String? username,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/config/reset',
      params: <String, String>{
        'layer-dir': ?layerDir,
        'memory-high': ?memoryHigh,
        'memory-max': ?memoryMax,
        'password': ?password,
        'registry-url': ?registryUrl,
        'tmpdir': ?tmpdir,
        'username': ?username,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/container/envs`.
///
/// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
class ContainerEnvsEndpoint {
  final MikrotikClient _client;
  const ContainerEnvsEndpoint(this._client);

  /// Lists all records from `/container/envs`.
  ///
  /// Equivalent to `GET /container/envs`.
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
    return _client.print('/container/envs', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/container/envs/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/container/envs', itemId, proplist: proplist);
  }

  /// Creates a new record at `/container/envs`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Short description (string value)
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? key,
    String? list,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/container/envs', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'key': ?key,
      'list': ?list,
      'value': ?value,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/container/envs/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Short description (string value)
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? key,
    String? list,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/container/envs', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'key': ?key,
      'list': ?list,
      'numbers': ?numbers,
      'value': ?value,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/container/envs`.
  Future<void> remove(String itemId) {
    return _client.remove('/container/envs', itemId);
  }

  /// Calls `POST /container/envs/comment` — comment.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> comment({
    /// Short description (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/envs/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/envs/disable` — disable.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/envs/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /container/envs/edit` — edit.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'key', 'list', 'value'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/envs/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/envs/enable` — enable.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/envs/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /container/envs/export` — export.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> export$({
    String? compact,

    /// container *tar.gz tarball if the container is imported from a file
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
      '/container/envs/export',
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

  /// Calls `POST /container/envs/find` — find.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/envs/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /container/envs/print` — print.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'key', 'list', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'key', 'list', …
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
      '/container/envs/print',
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

  /// Calls `POST /container/envs/reset` — reset.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> reset({
    /// Short description (string value)
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? key,
    String? list,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/envs/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'key': ?key,
        'list': ?list,
        'numbers': ?numbers,
        'value': ?value,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/container/kill`.
class ContainerKillEndpoint {
  final MikrotikClient _client;
  const ContainerKillEndpoint(this._client);
}

/// Typed endpoints for `/container/layers`.
///
/// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
class ContainerLayersEndpoint {
  final MikrotikClient _client;
  const ContainerLayersEndpoint(this._client);

  /// Lists all records from `/container/layers`.
  ///
  /// Equivalent to `GET /container/layers`.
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
    return _client.print('/container/layers', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/container/layers/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/container/layers', itemId, proplist: proplist);
  }

  /// Calls `POST /container/layers/find` — find.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/layers/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /container/layers/print` — print.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'containers', 'layer-dir', 'name', 'size', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'containers', 'layer-dir', 'name', 'size', …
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
      '/container/layers/print',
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

/// Typed endpoints for `/container/log`.
///
/// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
class ContainerLogEndpoint {
  final MikrotikClient _client;
  const ContainerLogEndpoint(this._client);

  /// Lists all records from `/container/log`.
  ///
  /// Equivalent to `GET /container/log`.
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
    return _client.print('/container/log', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/container/log/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/container/log', itemId, proplist: proplist);
  }

  /// Calls `POST /container/log/find` — find.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/log/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /container/log/print` — print.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,

    /// Allowed: 'about', 'container', 'message', 'time'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'container', 'message', 'time'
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
      '/container/log/print',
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

/// Typed endpoints for `/container/mounts`.
///
/// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
class ContainerMountsEndpoint {
  final MikrotikClient _client;
  const ContainerMountsEndpoint(this._client);

  /// Lists all records from `/container/mounts`.
  ///
  /// Equivalent to `GET /container/mounts`.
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
    return _client.print('/container/mounts', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/container/mounts/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/container/mounts', itemId, proplist: proplist);
  }

  /// Creates a new record at `/container/mounts`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Short description (string value)
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? dst,
    String? list,

    /// Allowed: 'ro', 'ro,noexec', 'rw', 'rw,noexec'
    String? mode,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? src,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/container/mounts', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dst': ?dst,
      'list': ?list,
      'mode': ?mode,
      'src': ?src,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/container/mounts/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Short description (string value)
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? dst,
    String? list,

    /// Allowed: 'ro', 'ro,noexec', 'rw', 'rw,noexec'
    String? mode,
    String? numbers,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? src,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/container/mounts', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'dst': ?dst,
      'list': ?list,
      'mode': ?mode,
      'numbers': ?numbers,
      'src': ?src,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/container/mounts`.
  Future<void> remove(String itemId) {
    return _client.remove('/container/mounts', itemId);
  }

  /// Calls `POST /container/mounts/comment` — comment.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> comment({
    /// Short description (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/mounts/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/mounts/disable` — disable.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/mounts/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /container/mounts/edit` — edit.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'dst', 'list', 'mode', 'src'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/mounts/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /container/mounts/enable` — enable.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/mounts/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /container/mounts/export` — export.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> export$({
    String? compact,

    /// container *tar.gz tarball if the container is imported from a file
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
      '/container/mounts/export',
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

  /// Calls `POST /container/mounts/find` — find.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/mounts/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /container/mounts/print` — print.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? brief,
    String? comments,
    String? countOnly,
    String? detail,

    /// container *tar.gz tarball if the container is imported from a file
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'comment', 'disabled', 'dst', 'list', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'dst', 'list', …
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
      '/container/mounts/print',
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

  /// Calls `POST /container/mounts/reset` — reset.
  ///
  /// See: [RouterOS Manual — Container](https://help.mikrotik.com/docs/spaces/ROS/pages/84901929/Container)
  Future<RosResponse> reset({
    /// Short description (string value)
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? dst,
    String? list,

    /// Allowed: 'ro', 'ro,noexec', 'rw', 'rw,noexec'
    String? mode,
    String? numbers,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? src,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/container/mounts/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'dst': ?dst,
        'list': ?list,
        'mode': ?mode,
        'numbers': ?numbers,
        'src': ?src,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/container/repull`.
class ContainerRepullEndpoint {
  final MikrotikClient _client;
  const ContainerRepullEndpoint(this._client);
}

/// Typed endpoints for `/container/shell`.
class ContainerShellEndpoint {
  final MikrotikClient _client;
  const ContainerShellEndpoint(this._client);
}

/// Typed access to all `/container/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Container(client);
/// ros.container.list();
/// ros.containerConfig.list();
/// ```
class Container {
  final MikrotikClient _client;
  Container(this._client);

  /// `/container` menu endpoints.
  late final ContainerEndpoint container = ContainerEndpoint(_client);

  /// `/container/config` menu endpoints.
  late final ContainerConfigEndpoint containerConfig = ContainerConfigEndpoint(
    _client,
  );

  /// `/container/envs` menu endpoints.
  late final ContainerEnvsEndpoint containerEnvs = ContainerEnvsEndpoint(
    _client,
  );

  /// `/container/kill` menu endpoints.
  late final ContainerKillEndpoint containerKill = ContainerKillEndpoint(
    _client,
  );

  /// `/container/layers` menu endpoints.
  late final ContainerLayersEndpoint containerLayers = ContainerLayersEndpoint(
    _client,
  );

  /// `/container/log` menu endpoints.
  late final ContainerLogEndpoint containerLog = ContainerLogEndpoint(_client);

  /// `/container/mounts` menu endpoints.
  late final ContainerMountsEndpoint containerMounts = ContainerMountsEndpoint(
    _client,
  );

  /// `/container/repull` menu endpoints.
  late final ContainerRepullEndpoint containerRepull = ContainerRepullEndpoint(
    _client,
  );

  /// `/container/shell` menu endpoints.
  late final ContainerShellEndpoint containerShell = ContainerShellEndpoint(
    _client,
  );
}
