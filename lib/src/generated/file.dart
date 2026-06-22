/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : file
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/file`.
class FileEndpoint {
  final MikrotikClient _client;
  const FileEndpoint(this._client);

  /// Lists all records from `/file`.
  ///
  /// Equivalent to `GET /file`.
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
    return _client.print('/file', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/file/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/file', itemId, proplist: proplist);
  }

  /// Creates a new record at `/file`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? contents,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? name,

    /// Allowed: 'directory', 'file'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/file', <String, String>{
      'contents': ?contents,
      'name': ?name,
      'type': ?type,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/file/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? contents,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? name,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? numbers,

    /// Allowed: 'directory', 'file'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/file', itemId, <String, String>{
      'contents': ?contents,
      'name': ?name,
      'numbers': ?numbers,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/file`.
  Future<void> remove(String itemId) {
    return _client.remove('/file', itemId);
  }

  /// Calls `POST /file/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? number,

    /// Allowed: 'contents', 'name', 'type'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /file/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /file/print` — print.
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

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? from,

    /// Allowed: 'about', 'contents', 'last-modified', 'name', 'package-architecture', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? path,

    /// Allowed: 'about', 'contents', 'last-modified', 'name', 'package-architecture', …
    String? proplist,
    String? recursive,
    String? relative,
    String? showHidden,
    String? showIds,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/print',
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
        'path': ?path,
        'proplist': ?proplist,
        'recursive': ?recursive,
        'relative': ?relative,
        'show-hidden': ?showHidden,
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

  /// Calls `POST /file/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? contents,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? name,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? numbers,

    /// Allowed: 'directory', 'file'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/reset',
      params: <String, String>{
        'contents': ?contents,
        'name': ?name,
        'numbers': ?numbers,
        'type': ?type,
        ...extra,
      },
    );
  }

  /// Calls `POST /file/export` — export.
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
      '/file/export',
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

/// Typed endpoints for `/file/copy`.
class FileCopyEndpoint {
  final MikrotikClient _client;
  const FileCopyEndpoint(this._client);
}

/// Typed endpoints for `/file/head`.
class FileHeadEndpoint {
  final MikrotikClient _client;
  const FileHeadEndpoint(this._client);
}

/// Typed endpoints for `/file/read`.
class FileReadEndpoint {
  final MikrotikClient _client;
  const FileReadEndpoint(this._client);
}

/// Typed endpoints for `/file/recursive-print`.
class FileRecursivePrintEndpoint {
  final MikrotikClient _client;
  const FileRecursivePrintEndpoint(this._client);
}

/// Typed endpoints for `/file/rsync-daemon`.
class FileRsyncDaemonEndpoint {
  final MikrotikClient _client;
  const FileRsyncDaemonEndpoint(this._client);

  /// Lists all records from `/file/rsync-daemon`.
  ///
  /// Equivalent to `GET /file/rsync-daemon`.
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
    return _client.print('/file/rsync-daemon', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/file/rsync-daemon/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/file/rsync-daemon', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/file/rsync-daemon/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? enabled,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/file/rsync-daemon', itemId, <String, String>{
      'enabled': ?enabled,
      ...extra,
    });
  }

  /// Calls `POST /file/rsync-daemon/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'enabled'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/rsync-daemon/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /file/rsync-daemon/export` — export.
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
      '/file/rsync-daemon/export',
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

  /// Calls `POST /file/rsync-daemon/print` — print.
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
      '/file/rsync-daemon/print',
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

  /// Calls `POST /file/rsync-daemon/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? enabled,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/rsync-daemon/reset',
      params: <String, String>{'enabled': ?enabled, ...extra},
    );
  }
}

/// Typed endpoints for `/file/sync`.
class FileSyncEndpoint {
  final MikrotikClient _client;
  const FileSyncEndpoint(this._client);

  /// Lists all records from `/file/sync`.
  ///
  /// Equivalent to `GET /file/sync`.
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
    return _client.print('/file/sync', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/file/sync/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/file/sync', itemId, proplist: proplist);
  }

  /// Creates a new record at `/file/sync`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? localPath,

    /// Allowed: 'download', 'upload'
    String? mode,

    /// string value
    String? password,

    /// string value
    String? remoteAddress,

    /// string value
    String? remotePath,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/file/sync', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'local-path': ?localPath,
      'mode': ?mode,
      'password': ?password,
      'remote-address': ?remoteAddress,
      'remote-path': ?remotePath,
      'user': ?user,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/file/sync/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? localPath,

    /// Allowed: 'download', 'upload'
    String? mode,
    String? numbers,

    /// string value
    String? password,

    /// string value
    String? remoteAddress,

    /// string value
    String? remotePath,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/file/sync', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'local-path': ?localPath,
      'mode': ?mode,
      'numbers': ?numbers,
      'password': ?password,
      'remote-address': ?remoteAddress,
      'remote-path': ?remotePath,
      'user': ?user,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/file/sync`.
  Future<void> remove(String itemId) {
    return _client.remove('/file/sync', itemId);
  }

  /// Calls `POST /file/sync/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/sync/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /file/sync/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/sync/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /file/sync/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'local-path', 'mode', 'password', 'remote-address', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/sync/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /file/sync/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/sync/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /file/sync/export` — export.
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
      '/file/sync/export',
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

  /// Calls `POST /file/sync/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/sync/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /file/sync/monitor` — monitor.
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

    /// Allowed: 'status', ','
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/sync/monitor',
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

  /// Calls `POST /file/sync/print` — print.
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

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'invalid', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'dynamic', 'invalid', …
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
      '/file/sync/print',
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

  /// Calls `POST /file/sync/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? localPath,

    /// Allowed: 'download', 'upload'
    String? mode,
    String? numbers,

    /// string value
    String? password,

    /// string value
    String? remoteAddress,

    /// string value
    String? remotePath,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/file/sync/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'local-path': ?localPath,
        'mode': ?mode,
        'numbers': ?numbers,
        'password': ?password,
        'remote-address': ?remoteAddress,
        'remote-path': ?remotePath,
        'user': ?user,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/file/tail`.
class FileTailEndpoint {
  final MikrotikClient _client;
  const FileTailEndpoint(this._client);
}

/// Typed access to all `/file/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = File(client);
/// ros.file.list();
/// ros.fileCopy.list();
/// ```
class File {
  final MikrotikClient _client;
  File(this._client);

  /// `/file` menu endpoints.
  late final FileEndpoint file = FileEndpoint(_client);

  /// `/file/copy` menu endpoints.
  late final FileCopyEndpoint fileCopy = FileCopyEndpoint(_client);

  /// `/file/head` menu endpoints.
  late final FileHeadEndpoint fileHead = FileHeadEndpoint(_client);

  /// `/file/read` menu endpoints.
  late final FileReadEndpoint fileRead = FileReadEndpoint(_client);

  /// `/file/recursive-print` menu endpoints.
  late final FileRecursivePrintEndpoint fileRecursivePrint =
      FileRecursivePrintEndpoint(_client);

  /// `/file/rsync-daemon` menu endpoints.
  late final FileRsyncDaemonEndpoint fileRsyncDaemon = FileRsyncDaemonEndpoint(
    _client,
  );

  /// `/file/sync` menu endpoints.
  late final FileSyncEndpoint fileSync = FileSyncEndpoint(_client);

  /// `/file/tail` menu endpoints.
  late final FileTailEndpoint fileTail = FileTailEndpoint(_client);
}
