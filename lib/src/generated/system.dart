/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : system
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/system`.
///
/// See: [RouterOS Manual — Cloud](https://help.mikrotik.com/docs/spaces/ROS/pages/97779929/Cloud)
class SystemEndpoint {
  final MikrotikClient _client;
  const SystemEndpoint(this._client);

  /// Lists all records from `/system/backup/cloud`.
  ///
  /// Equivalent to `GET /system/backup/cloud`.
  Future<List<Map<String, String>>> list({
    Map<String, String> filter = const {},
    List<String> proplist = const [],
    String? asString,
    String? asStringValue,

    /// Specifies the backup slot on MikroTik's Cloud server, the free backup slot is always going to be in the 0th slot.
    String? number,
    String? valueName,
  }) {
    final f = <String, String>{...filter};
    if (asString != null) f['as-string'] = asString;
    if (asStringValue != null) f['as-string-value'] = asStringValue;
    if (number != null) f['number'] = number;
    if (valueName != null) f['value-name'] = valueName;
    return _client.print('/system/backup/cloud', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/backup/cloud/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/backup/cloud', itemId, proplist: proplist);
  }

  /// Calls `POST /system/export` — export.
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
      '/system/export',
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

  /// Calls `POST /system/backup/load` — load.
  Future<RosResponse> backupload({
    /// Allowed: 'no', 'yes'
    String? forceV6ToV7ConfigurationUpgrade,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? name,

    /// string value
    String? password,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/backup/load',
      params: <String, String>{
        'force-v6-to-v7-configuration-upgrade':
            ?forceV6ToV7ConfigurationUpgrade,
        'name': ?name,
        'password': ?password,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/backup/save` — save.
  Future<RosResponse> backupsave({
    /// Allowed: 'no', 'yes'
    String? dontEncrypt,

    /// Allowed: 'aes-sha256', 'rc4'
    String? encryption,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? name,

    /// string value
    String? password,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/backup/save',
      params: <String, String>{
        'dont-encrypt': ?dontEncrypt,
        'encryption': ?encryption,
        'name': ?name,
        'password': ?password,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/backup/cloud/download-file` — download-file.
  Future<RosResponse> backupclouddownloadFile({
    /// Allowed: 'download', 'download-and-apply'
    String? action,
    String? append,
    String? asValue,
    String? do$,

    /// string value
    String? dstFile,

    /// time interval
    String? duration,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? number,
    String? once,

    /// string value
    String? password,

    /// string value
    String? secretDownloadKey,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/backup/cloud/download-file',
      params: <String, String>{
        'action': ?action,
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'dst-file': ?dstFile,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interval': ?interval,
        'number': ?number,
        'once': ?once,
        'password': ?password,
        'secret-download-key': ?secretDownloadKey,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/backup/cloud/find` — find.
  ///
  /// See: [RouterOS Manual — Cloud](https://help.mikrotik.com/docs/spaces/ROS/pages/97779929/Cloud)
  Future<RosResponse> backupcloudfind({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/backup/cloud/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/backup/cloud/print` — print.
  ///
  /// See: [RouterOS Manual — Cloud](https://help.mikrotik.com/docs/spaces/ROS/pages/97779929/Cloud)
  Future<RosResponse> backupcloudprint({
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

    /// Allowed: 'about', 'date', 'name', 'ros-version', 'secret-download-key', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'date', 'name', 'ros-version', 'secret-download-key', …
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
      '/system/backup/cloud/print',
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

  /// Calls `POST /system/backup/cloud/remove-file` — remove-file.
  Future<RosResponse> backupcloudremoveFile({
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
    String? number,
    String? once,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/backup/cloud/remove-file',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interval': ?interval,
        'number': ?number,
        'once': ?once,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/backup/cloud/upload-file` — upload-file.
  Future<RosResponse> backupclouduploadFile({
    /// Allowed: 'create-and-upload', 'upload'
    String? action,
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

    /// string value
    String? name,
    String? once,

    /// string value
    String? password,
    String? replace,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? srcFile,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/backup/cloud/upload-file',
      params: <String, String>{
        'action': ?action,
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interval': ?interval,
        'name': ?name,
        'once': ?once,
        'password': ?password,
        'replace': ?replace,
        'src-file': ?srcFile,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/check-disk`.
class SystemCheckDiskEndpoint {
  final MikrotikClient _client;
  const SystemCheckDiskEndpoint(this._client);
}

/// Typed endpoints for `/system/check-installation`.
class SystemCheckInstallationEndpoint {
  final MikrotikClient _client;
  const SystemCheckInstallationEndpoint(this._client);
}

/// Typed endpoints for `/system/clock`.
///
/// See: [RouterOS Manual — Clock](https://help.mikrotik.com/docs/spaces/ROS/pages/40992866/Clock)
class SystemClockEndpoint {
  final MikrotikClient _client;
  const SystemClockEndpoint(this._client);

  /// Lists all records from `/system/clock`.
  ///
  /// Equivalent to `GET /system/clock`.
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
    return _client.print('/system/clock', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/clock/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/clock', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/clock/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// where mmm - month, one of jan, feb, mar, apr, may, jun, jul, aug, sep, oct, nov, dec, DD - date, 00..31, YYYY - year, 1970..2037): date and time show current local time on the router. These values can be adjusted using the set command. Local time cannot, however, be exported, and is not stored with the rest of the configuration.
    String? date,

    /// where HH - hour 00..24, MM - minutes 00..59, SS - seconds 00..59).
    String? time,

    /// Feature available from v6.27. If enabled, the time zone will be set automatically.
    /// Allowed: 'no', 'yes'
    String? timeZoneAutodetect,

    /// Name of the time zone. As most of the text values in RouterOS, this value is case sensitive. Special value manual applies manually configured GMT offset, which by default is 00:00 with no daylight saving time.
    /// Allowed: 'Africa/Abidjan', 'Africa/Accra', 'Africa/Addis_Ababa', 'Africa/Algiers', 'Africa/Asmara', …
    String? timeZoneName,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/clock', itemId, <String, String>{
      'date': ?date,
      'time': ?time,
      'time-zone-autodetect': ?timeZoneAutodetect,
      'time-zone-name': ?timeZoneName,
      ...extra,
    });
  }

  /// Calls `POST /system/clock/edit` — edit.
  ///
  /// See: [RouterOS Manual — Clock](https://help.mikrotik.com/docs/spaces/ROS/pages/40992866/Clock)
  Future<RosResponse> edit({
    /// Allowed: 'date', 'time', 'time-zone-autodetect', 'time-zone-name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/clock/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/clock/export` — export.
  ///
  /// See: [RouterOS Manual — Clock](https://help.mikrotik.com/docs/spaces/ROS/pages/40992866/Clock)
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
      '/system/clock/export',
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

  /// Calls `POST /system/clock/print` — print.
  ///
  /// See: [RouterOS Manual — Clock](https://help.mikrotik.com/docs/spaces/ROS/pages/40992866/Clock)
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
      '/system/clock/print',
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

  /// Calls `POST /system/clock/reset` — reset.
  ///
  /// See: [RouterOS Manual — Clock](https://help.mikrotik.com/docs/spaces/ROS/pages/40992866/Clock)
  Future<RosResponse> reset({
    /// where mmm - month, one of jan, feb, mar, apr, may, jun, jul, aug, sep, oct, nov, dec, DD - date, 00..31, YYYY - year, 1970..2037): date and time show current local time on the router. These values can be adjusted using the set command. Local time cannot, however, be exported, and is not stored with the rest of the configuration.
    String? date,

    /// where HH - hour 00..24, MM - minutes 00..59, SS - seconds 00..59).
    String? time,

    /// Feature available from v6.27. If enabled, the time zone will be set automatically.
    /// Allowed: 'no', 'yes'
    String? timeZoneAutodetect,

    /// Name of the time zone. As most of the text values in RouterOS, this value is case sensitive. Special value manual applies manually configured GMT offset, which by default is 00:00 with no daylight saving time.
    /// Allowed: 'Africa/Abidjan', 'Africa/Accra', 'Africa/Addis_Ababa', 'Africa/Algiers', 'Africa/Asmara', …
    String? timeZoneName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/clock/reset',
      params: <String, String>{
        'date': ?date,
        'time': ?time,
        'time-zone-autodetect': ?timeZoneAutodetect,
        'time-zone-name': ?timeZoneName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/clock/manual`.
class SystemClockManualEndpoint {
  final MikrotikClient _client;
  const SystemClockManualEndpoint(this._client);

  /// Lists all records from `/system/clock/manual`.
  ///
  /// Equivalent to `GET /system/clock/manual`.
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
    return _client.print('/system/clock/manual', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/clock/manual/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/clock/manual', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/clock/manual/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// see documentation
    String? dstDelta,
    String? dstEnd,
    String? dstStart,

    /// see documentation
    String? timeZone,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/clock/manual', itemId, <String, String>{
      'dst-delta': ?dstDelta,
      'dst-end': ?dstEnd,
      'dst-start': ?dstStart,
      'time-zone': ?timeZone,
      ...extra,
    });
  }

  /// Calls `POST /system/clock/manual/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'dst-delta', 'dst-end', 'dst-start', 'time-zone'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/clock/manual/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/clock/manual/export` — export.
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
      '/system/clock/manual/export',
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

  /// Calls `POST /system/clock/manual/print` — print.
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
      '/system/clock/manual/print',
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

  /// Calls `POST /system/clock/manual/reset` — reset.
  Future<RosResponse> reset({
    /// see documentation
    String? dstDelta,
    String? dstEnd,
    String? dstStart,

    /// see documentation
    String? timeZone,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/clock/manual/reset',
      params: <String, String>{
        'dst-delta': ?dstDelta,
        'dst-end': ?dstEnd,
        'dst-start': ?dstStart,
        'time-zone': ?timeZone,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/console`.
///
/// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
class SystemConsoleEndpoint {
  final MikrotikClient _client;
  const SystemConsoleEndpoint(this._client);

  /// Lists all records from `/system/console`.
  ///
  /// Equivalent to `GET /system/console`.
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
    return _client.print('/system/console', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/console/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/console', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/console`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? channel,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'serial0'
    String? port,

    /// string value
    String? term,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/console', <String, String>{
      'channel': ?channel,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'port': ?port,
      'term': ?term,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/console/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? channel,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'serial0'
    String? port,

    /// string value
    String? term,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/console', itemId, <String, String>{
      'channel': ?channel,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'port': ?port,
      'term': ?term,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/console`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/console', itemId);
  }

  /// Calls `POST /system/console/disable` — disable.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/console/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/console/edit` — edit.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'channel', 'port', 'term'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/console/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/console/enable` — enable.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/console/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/console/export` — export.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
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
      '/system/console/export',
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

  /// Calls `POST /system/console/find` — find.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/console/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/console/print` — print.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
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

    /// Allowed: 'about', 'channel', 'default', 'disabled', 'free', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'channel', 'default', 'disabled', 'free', …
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
      '/system/console/print',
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

  /// Calls `POST /system/console/reset` — reset.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
  Future<RosResponse> reset({
    String? channel,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// Allowed: 'serial0'
    String? port,

    /// string value
    String? term,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/console/reset',
      params: <String, String>{
        'channel': ?channel,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'port': ?port,
        'term': ?term,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/console/screen`.
///
/// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
class SystemConsoleScreenEndpoint {
  final MikrotikClient _client;
  const SystemConsoleScreenEndpoint(this._client);

  /// Lists all records from `/system/console/screen`.
  ///
  /// Equivalent to `GET /system/console/screen`.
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
      '/system/console/screen',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/console/screen/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/console/screen', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/console/screen/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: '10min', '1min', '60min', 'never'
    String? blankInterval,

    /// Allowed: '25', '40', '50'
    String? lineCount,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/console/screen', itemId, <String, String>{
      'blank-interval': ?blankInterval,
      'line-count': ?lineCount,
      ...extra,
    });
  }

  /// Calls `POST /system/console/screen/edit` — edit.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
  Future<RosResponse> edit({
    /// Allowed: 'blank-interval', 'line-count'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/console/screen/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/console/screen/export` — export.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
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
      '/system/console/screen/export',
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

  /// Calls `POST /system/console/screen/print` — print.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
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
      '/system/console/screen/print',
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

  /// Calls `POST /system/console/screen/reset` — reset.
  ///
  /// See: [RouterOS Manual — Serial Console](https://help.mikrotik.com/docs/spaces/ROS/pages/328139/Serial%2BConsole)
  Future<RosResponse> reset({
    /// Allowed: '10min', '1min', '60min', 'never'
    String? blankInterval,

    /// Allowed: '25', '40', '50'
    String? lineCount,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/console/screen/reset',
      params: <String, String>{
        'blank-interval': ?blankInterval,
        'line-count': ?lineCount,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/default-configuration`.
class SystemDefaultConfigurationEndpoint {
  final MikrotikClient _client;
  const SystemDefaultConfigurationEndpoint(this._client);

  /// Lists all records from `/system/default-configuration`.
  ///
  /// Equivalent to `GET /system/default-configuration`.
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
      '/system/default-configuration',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/default-configuration/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/default-configuration',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /system/default-configuration/export` — export.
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
      '/system/default-configuration/export',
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

  /// Calls `POST /system/default-configuration/print` — print.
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
      '/system/default-configuration/print',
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
}

/// Typed endpoints for `/system/default-configuration/caps-mode-script`.
class SystemDefaultConfigurationCapsModeScriptEndpoint {
  final MikrotikClient _client;
  const SystemDefaultConfigurationCapsModeScriptEndpoint(this._client);

  /// Lists all records from `/system/default-configuration/caps-mode-script`.
  ///
  /// Equivalent to `GET /system/default-configuration/caps-mode-script`.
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
      '/system/default-configuration/caps-mode-script',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/default-configuration/caps-mode-script/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/default-configuration/caps-mode-script',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /system/default-configuration/caps-mode-script/export` — export.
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
      '/system/default-configuration/caps-mode-script/export',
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

  /// Calls `POST /system/default-configuration/caps-mode-script/print` — print.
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
      '/system/default-configuration/caps-mode-script/print',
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
}

/// Typed endpoints for `/system/default-configuration/custom-script`.
class SystemDefaultConfigurationCustomScriptEndpoint {
  final MikrotikClient _client;
  const SystemDefaultConfigurationCustomScriptEndpoint(this._client);

  /// Lists all records from `/system/default-configuration/custom-script`.
  ///
  /// Equivalent to `GET /system/default-configuration/custom-script`.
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
      '/system/default-configuration/custom-script',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/default-configuration/custom-script/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/default-configuration/custom-script',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /system/default-configuration/custom-script/export` — export.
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
      '/system/default-configuration/custom-script/export',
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

  /// Calls `POST /system/default-configuration/custom-script/print` — print.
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
      '/system/default-configuration/custom-script/print',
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
}

/// Typed endpoints for `/system/default-configuration/script`.
class SystemDefaultConfigurationScriptEndpoint {
  final MikrotikClient _client;
  const SystemDefaultConfigurationScriptEndpoint(this._client);

  /// Lists all records from `/system/default-configuration/script`.
  ///
  /// Equivalent to `GET /system/default-configuration/script`.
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
      '/system/default-configuration/script',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/default-configuration/script/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/default-configuration/script',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /system/default-configuration/script/export` — export.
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
      '/system/default-configuration/script/export',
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

  /// Calls `POST /system/default-configuration/script/print` — print.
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
      '/system/default-configuration/script/print',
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
}

/// Typed endpoints for `/system/device-mode`.
///
/// See: [RouterOS Manual — Device-mode](https://help.mikrotik.com/docs/spaces/ROS/pages/93749258/Device-mode)
class SystemDeviceModeEndpoint {
  final MikrotikClient _client;
  const SystemDeviceModeEndpoint(this._client);

  /// Lists all records from `/system/device-mode`.
  ///
  /// Equivalent to `GET /system/device-mode`.
  Future<List<Map<String, String>>> list({
    Map<String, String> filter = const {},
    List<String> proplist = const [],
    String? asString,
    String? asStringValue,
    String? valueName,
    String? values,
  }) {
    final f = <String, String>{...filter};
    if (asString != null) f['as-string'] = asString;
    if (asStringValue != null) f['as-string-value'] = asStringValue;
    if (valueName != null) f['value-name'] = valueName;
    if (values != null) f['values'] = values;
    return _client.print('/system/device-mode', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/device-mode/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/device-mode', itemId, proplist: proplist);
  }

  /// Calls `POST /system/device-mode/export` — export.
  ///
  /// See: [RouterOS Manual — Device-mode](https://help.mikrotik.com/docs/spaces/ROS/pages/93749258/Device-mode)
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
      '/system/device-mode/export',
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

  /// Calls `POST /system/device-mode/print` — print.
  ///
  /// See: [RouterOS Manual — Device-mode](https://help.mikrotik.com/docs/spaces/ROS/pages/93749258/Device-mode)
  Future<RosResponse> print({
    String? asValue,
    String? comments,
    String? config,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/device-mode/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'config': ?config,
        'file': ?file,
        'interval': ?interval,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/device-mode/update` — update.
  Future<RosResponse> update({
    /// 10s..1d    (time interval)
    String? activationTimeout,
    String? append,
    String? asValue,

    /// Allowed: 'no', 'yes'
    String? bandwidthTest,

    /// Allowed: 'no', 'yes'
    String? container,
    String? do$,

    /// time interval
    String? duration,

    /// Allowed: 'no', 'yes'
    String? email,

    /// Allowed: 'no', 'yes'
    String? fetch,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// Allowed: 'no', 'yes'
    String? flagged,

    /// Allowed: 'no', 'yes'
    String? flaggingEnabled,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// Allowed: 'no', 'yes'
    String? hotspot,

    /// Allowed: 'no', 'yes'
    String? installAnyVersion,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,

    /// Allowed: 'no', 'yes'
    String? ipsec,

    /// Allowed: 'no', 'yes'
    String? l2tp,

    /// Allowed: 'advanced', 'basic', 'home', 'rose'
    String? mode,
    String? once,

    /// Allowed: 'no', 'yes'
    String? partitions,

    /// Allowed: 'no', 'yes'
    String? pptp,

    /// Allowed: 'no', 'yes'
    String? proxy,

    /// Allowed: 'no', 'yes'
    String? romon,

    /// Allowed: 'no', 'yes'
    String? routerboard,

    /// Allowed: 'no', 'yes'
    String? scheduler,

    /// Allowed: 'no', 'yes'
    String? smb,

    /// Allowed: 'no', 'yes'
    String? sniffer,

    /// Allowed: 'no', 'yes'
    String? socks,

    /// Allowed: 'no', 'yes'
    String? trafficGen,
    String? withoutPaging,

    /// Allowed: 'no', 'yes'
    String? zerotier,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/device-mode/update',
      params: <String, String>{
        'activation-timeout': ?activationTimeout,
        'append': ?append,
        'as-value': ?asValue,
        'bandwidth-test': ?bandwidthTest,
        'container': ?container,
        'do': ?do$,
        'duration': ?duration,
        'email': ?email,
        'fetch': ?fetch,
        'file': ?file,
        'flagged': ?flagged,
        'flagging-enabled': ?flaggingEnabled,
        'freeze-frame-interval': ?freezeFrameInterval,
        'hotspot': ?hotspot,
        'install-any-version': ?installAnyVersion,
        'interval': ?interval,
        'ipsec': ?ipsec,
        'l2tp': ?l2tp,
        'mode': ?mode,
        'once': ?once,
        'partitions': ?partitions,
        'pptp': ?pptp,
        'proxy': ?proxy,
        'romon': ?romon,
        'routerboard': ?routerboard,
        'scheduler': ?scheduler,
        'smb': ?smb,
        'sniffer': ?sniffer,
        'socks': ?socks,
        'traffic-gen': ?trafficGen,
        'without-paging': ?withoutPaging,
        'zerotier': ?zerotier,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/gps`.
///
/// See: [RouterOS Manual — GPS](https://help.mikrotik.com/docs/spaces/ROS/pages/84901890/GPS)
class SystemGpsEndpoint {
  final MikrotikClient _client;
  const SystemGpsEndpoint(this._client);

  /// Lists all records from `/system/gps`.
  ///
  /// Equivalent to `GET /system/gps`.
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
    return _client.print('/system/gps', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/gps/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/gps', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/gps/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Port channel used by the device
    String? channel,

    /// Which coordinate format to use, "Decimal Degrees", "Degrees Minutes Seconds" or "NMEA format DDDMM.MM[MM]"
    /// Allowed: 'dd', 'ddmm', 'dms'
    String? coordinateFormat,

    /// Whether GPS is enabled
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// Channel for init-string execution
    String? initChannel,

    /// AT init string for GPS initialization (string value)
    String? initString,

    /// Name of the USB/Serial port where the GPS receiver is connected
    /// Allowed: 'serial0', 'none'
    String? port,

    /// Whether to set the router's date and time to one received from GPS.
    /// Allowed: 'no', 'yes'
    String? setSystemTime,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/gps', itemId, <String, String>{
      'channel': ?channel,
      'coordinate-format': ?coordinateFormat,
      'enabled': ?enabled,
      'init-channel': ?initChannel,
      'init-string': ?initString,
      'port': ?port,
      'set-system-time': ?setSystemTime,
      ...extra,
    });
  }

  /// Calls `POST /system/gps/edit` — edit.
  ///
  /// See: [RouterOS Manual — GPS](https://help.mikrotik.com/docs/spaces/ROS/pages/84901890/GPS)
  Future<RosResponse> edit({
    /// Allowed: 'channel', 'coordinate-format', 'enabled', 'init-channel', 'init-string', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/gps/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/gps/export` — export.
  ///
  /// See: [RouterOS Manual — GPS](https://help.mikrotik.com/docs/spaces/ROS/pages/84901890/GPS)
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
      '/system/gps/export',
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

  /// Calls `POST /system/gps/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — GPS](https://help.mikrotik.com/docs/spaces/ROS/pages/84901890/GPS)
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

    /// Allowed: 'altitude', 'data-age', 'date-and-time', 'destination-bearing', 'fix-quality', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/gps/monitor',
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

  /// Calls `POST /system/gps/print` — print.
  ///
  /// See: [RouterOS Manual — GPS](https://help.mikrotik.com/docs/spaces/ROS/pages/84901890/GPS)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/gps/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'oid': ?oid,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/gps/reset` — reset.
  ///
  /// See: [RouterOS Manual — GPS](https://help.mikrotik.com/docs/spaces/ROS/pages/84901890/GPS)
  Future<RosResponse> reset({
    /// Port channel used by the device
    String? channel,

    /// Which coordinate format to use, "Decimal Degrees", "Degrees Minutes Seconds" or "NMEA format DDDMM.MM[MM]"
    /// Allowed: 'dd', 'ddmm', 'dms'
    String? coordinateFormat,

    /// Whether GPS is enabled
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// Channel for init-string execution
    String? initChannel,

    /// AT init string for GPS initialization (string value)
    String? initString,

    /// Name of the USB/Serial port where the GPS receiver is connected
    /// Allowed: 'serial0', 'none'
    String? port,

    /// Whether to set the router's date and time to one received from GPS.
    /// Allowed: 'no', 'yes'
    String? setSystemTime,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/gps/reset',
      params: <String, String>{
        'channel': ?channel,
        'coordinate-format': ?coordinateFormat,
        'enabled': ?enabled,
        'init-channel': ?initChannel,
        'init-string': ?initString,
        'port': ?port,
        'set-system-time': ?setSystemTime,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/health`.
///
/// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
class SystemHealthEndpoint {
  final MikrotikClient _client;
  const SystemHealthEndpoint(this._client);

  /// Lists all records from `/system/health`.
  ///
  /// Equivalent to `GET /system/health`.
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
    return _client.print('/system/health', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/health/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/health', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/health/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'disabled', 'enabled'
    String? stateAfterReboot,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/health', itemId, <String, String>{
      'state-after-reboot': ?stateAfterReboot,
      ...extra,
    });
  }

  /// Calls `POST /system/health/edit` — edit.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
  Future<RosResponse> edit({
    /// Allowed: 'state-after-reboot'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/health/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/health/export` — export.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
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
      '/system/health/export',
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

  /// Calls `POST /system/health/print` — print.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/health/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'oid': ?oid,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/health/reset` — reset.
  ///
  /// See: [RouterOS Manual — Health](https://help.mikrotik.com/docs/spaces/ROS/pages/25690117/Health)
  Future<RosResponse> reset({
    /// Allowed: 'disabled', 'enabled'
    String? stateAfterReboot,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/health/reset',
      params: <String, String>{
        'state-after-reboot': ?stateAfterReboot,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/history`.
class SystemHistoryEndpoint {
  final MikrotikClient _client;
  const SystemHistoryEndpoint(this._client);

  /// Lists all records from `/system/history`.
  ///
  /// Equivalent to `GET /system/history`.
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
    return _client.print('/system/history', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/history/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/history', itemId, proplist: proplist);
  }

  /// Calls `POST /system/history/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/history/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/history/print` — print.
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

    /// Allowed: 'about', 'action', 'by', 'floating-undo', 'policy', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'by', 'floating-undo', 'policy', …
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
      '/system/history/print',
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

/// Typed endpoints for `/system/identity`.
///
/// See: [RouterOS Manual — Identity](https://help.mikrotik.com/docs/spaces/ROS/pages/40992856/Identity)
class SystemIdentityEndpoint {
  final MikrotikClient _client;
  const SystemIdentityEndpoint(this._client);

  /// Lists all records from `/system/identity`.
  ///
  /// Equivalent to `GET /system/identity`.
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
    return _client.print('/system/identity', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/identity/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/identity', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/identity/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/identity', itemId, <String, String>{
      'name': ?name,
      ...extra,
    });
  }

  /// Calls `POST /system/identity/edit` — edit.
  ///
  /// See: [RouterOS Manual — Identity](https://help.mikrotik.com/docs/spaces/ROS/pages/40992856/Identity)
  Future<RosResponse> edit({
    /// Allowed: 'name'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/identity/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/identity/export` — export.
  ///
  /// See: [RouterOS Manual — Identity](https://help.mikrotik.com/docs/spaces/ROS/pages/40992856/Identity)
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
      '/system/identity/export',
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

  /// Calls `POST /system/identity/print` — print.
  ///
  /// See: [RouterOS Manual — Identity](https://help.mikrotik.com/docs/spaces/ROS/pages/40992856/Identity)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/identity/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'oid': ?oid,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/identity/reset` — reset.
  ///
  /// See: [RouterOS Manual — Identity](https://help.mikrotik.com/docs/spaces/ROS/pages/40992856/Identity)
  Future<RosResponse> reset({
    /// string value
    String? name,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/identity/reset',
      params: <String, String>{'name': ?name, ...extra},
    );
  }
}

/// Typed endpoints for `/system/leds`.
///
/// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
class SystemLedsEndpoint {
  final MikrotikClient _client;
  const SystemLedsEndpoint(this._client);

  /// Lists all records from `/system/leds`.
  ///
  /// Equivalent to `GET /system/leds`.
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
    return _client.print('/system/leds', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/leds/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/leds', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/leds`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'blue', 'blue-cyan', 'blue-magenta', 'cyan', 'green', …
    String? color,
    String? copyFrom,

    /// Whether an item is disabled
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the interface which will be used for led status. Applicable only if type is interface specific.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// List of led names used for a status report. For example, wireless signal strength will require more than one led.
    String? leds,
    String? modemSignalThreshold,

    /// Type of the status:align-down - light the led if the w60g device needs to be aligned downwards for the best signal qualityalign-left - light the led if the w60g device needs to be aligned to the leftalign-right - light the led if the w60g device needs to be aligned to the rightalign-up - light the led if the w60g device needs to be aligned upwardsap-cap - blink on CAP initializing with CAPsMAN, steady on once connectedfan-fault - light the led when any of the devices controlled fans stop workingflash-access - blink the led on flash accessinterface-activity - blink the led on interface (traffic) activityinterface-receive - blink the led on interface received a trafficinterface-speed - light the led when interface works in 10Gbit rateinterface-speed-1G - light the led when interface works in 1Gbit rateinterface-speed-25G - light the led when interface works in 25Gbit rateinterface-speed-100G - light the led when interface works in 100Gbit rateinterface-status - light the led on interface status changeinterface-transmit - blink the led on interface transmitted trafficmodem-signal - blink the led on 3G modem signal (either USB or miniPCIe)modem-technology - turns on LEDs in order of modem technology generation: GSM; 3G; LTE; single led turns on only when LTE is active.off - turn off the ledon - turn on the ledpoe-fault - light the led when PoE out budget is close to the maximum supported limitpoe-out - light the led when interface PoE out turns onwireless-signal-strength - light the leds displaying wireless signal (requires more than one led)wireless-status - light the led on wireless status change.
    /// Allowed: 'ap-cap', 'fan-fault', 'flash-access', 'interface-activity', 'interface-receive', …
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/leds', <String, String>{
      'color': ?color,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'leds': ?leds,
      'modem-signal-threshold': ?modemSignalThreshold,
      'type': ?type,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/leds/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'blue', 'blue-cyan', 'blue-magenta', 'cyan', 'green', …
    String? color,

    /// Whether an item is disabled
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the interface which will be used for led status. Applicable only if type is interface specific.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// List of led names used for a status report. For example, wireless signal strength will require more than one led.
    String? leds,
    String? modemSignalThreshold,
    String? numbers,

    /// Type of the status:align-down - light the led if the w60g device needs to be aligned downwards for the best signal qualityalign-left - light the led if the w60g device needs to be aligned to the leftalign-right - light the led if the w60g device needs to be aligned to the rightalign-up - light the led if the w60g device needs to be aligned upwardsap-cap - blink on CAP initializing with CAPsMAN, steady on once connectedfan-fault - light the led when any of the devices controlled fans stop workingflash-access - blink the led on flash accessinterface-activity - blink the led on interface (traffic) activityinterface-receive - blink the led on interface received a trafficinterface-speed - light the led when interface works in 10Gbit rateinterface-speed-1G - light the led when interface works in 1Gbit rateinterface-speed-25G - light the led when interface works in 25Gbit rateinterface-speed-100G - light the led when interface works in 100Gbit rateinterface-status - light the led on interface status changeinterface-transmit - blink the led on interface transmitted trafficmodem-signal - blink the led on 3G modem signal (either USB or miniPCIe)modem-technology - turns on LEDs in order of modem technology generation: GSM; 3G; LTE; single led turns on only when LTE is active.off - turn off the ledon - turn on the ledpoe-fault - light the led when PoE out budget is close to the maximum supported limitpoe-out - light the led when interface PoE out turns onwireless-signal-strength - light the leds displaying wireless signal (requires more than one led)wireless-status - light the led on wireless status change.
    /// Allowed: 'ap-cap', 'fan-fault', 'flash-access', 'interface-activity', 'interface-receive', …
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/leds', itemId, <String, String>{
      'color': ?color,
      'disabled': ?disabled,
      'interface': ?interface$,
      'leds': ?leds,
      'modem-signal-threshold': ?modemSignalThreshold,
      'numbers': ?numbers,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/leds`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/leds', itemId);
  }

  /// Calls `POST /system/leds/disable` — disable.
  ///
  /// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/leds/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/leds/edit` — edit.
  ///
  /// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'color', 'interface', 'leds', 'modem-signal-threshold', 'type'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/leds/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/leds/enable` — enable.
  ///
  /// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/leds/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/leds/export` — export.
  ///
  /// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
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
      '/system/leds/export',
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

  /// Calls `POST /system/leds/find` — find.
  ///
  /// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/leds/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/leds/print` — print.
  ///
  /// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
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

    /// Allowed: 'about', 'color', 'default', 'disabled', 'interface', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'color', 'default', 'disabled', 'interface', …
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
      '/system/leds/print',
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

  /// Calls `POST /system/leds/reset` — reset.
  ///
  /// See: [RouterOS Manual — LEDs](https://help.mikrotik.com/docs/spaces/ROS/pages/40992859/LEDs)
  Future<RosResponse> reset({
    /// Allowed: 'blue', 'blue-cyan', 'blue-magenta', 'cyan', 'green', …
    String? color,

    /// Whether an item is disabled
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Name of the interface which will be used for led status. Applicable only if type is interface specific.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// List of led names used for a status report. For example, wireless signal strength will require more than one led.
    String? leds,
    String? modemSignalThreshold,
    String? numbers,

    /// Type of the status:align-down - light the led if the w60g device needs to be aligned downwards for the best signal qualityalign-left - light the led if the w60g device needs to be aligned to the leftalign-right - light the led if the w60g device needs to be aligned to the rightalign-up - light the led if the w60g device needs to be aligned upwardsap-cap - blink on CAP initializing with CAPsMAN, steady on once connectedfan-fault - light the led when any of the devices controlled fans stop workingflash-access - blink the led on flash accessinterface-activity - blink the led on interface (traffic) activityinterface-receive - blink the led on interface received a trafficinterface-speed - light the led when interface works in 10Gbit rateinterface-speed-1G - light the led when interface works in 1Gbit rateinterface-speed-25G - light the led when interface works in 25Gbit rateinterface-speed-100G - light the led when interface works in 100Gbit rateinterface-status - light the led on interface status changeinterface-transmit - blink the led on interface transmitted trafficmodem-signal - blink the led on 3G modem signal (either USB or miniPCIe)modem-technology - turns on LEDs in order of modem technology generation: GSM; 3G; LTE; single led turns on only when LTE is active.off - turn off the ledon - turn on the ledpoe-fault - light the led when PoE out budget is close to the maximum supported limitpoe-out - light the led when interface PoE out turns onwireless-signal-strength - light the leds displaying wireless signal (requires more than one led)wireless-status - light the led on wireless status change.
    /// Allowed: 'ap-cap', 'fan-fault', 'flash-access', 'interface-activity', 'interface-receive', …
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/leds/reset',
      params: <String, String>{
        'color': ?color,
        'disabled': ?disabled,
        'interface': ?interface$,
        'leds': ?leds,
        'modem-signal-threshold': ?modemSignalThreshold,
        'numbers': ?numbers,
        'type': ?type,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/leds/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class SystemLedsSettingsEndpoint {
  final MikrotikClient _client;
  const SystemLedsSettingsEndpoint(this._client);

  /// Lists all records from `/system/leds/settings`.
  ///
  /// Equivalent to `GET /system/leds/settings`.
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
      '/system/leds/settings',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/leds/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/leds/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/leds/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'after-1h', 'after-1min', 'immediate', 'never'
    String? allLedsOff,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/leds/settings', itemId, <String, String>{
      'all-leds-off': ?allLedsOff,
      ...extra,
    });
  }

  /// Calls `POST /system/leds/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> edit({
    /// Allowed: 'all-leds-off'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/leds/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/leds/settings/export` — export.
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
      '/system/leds/settings/export',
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

  /// Calls `POST /system/leds/settings/print` — print.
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
      '/system/leds/settings/print',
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

  /// Calls `POST /system/leds/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> reset({
    /// Allowed: 'after-1h', 'after-1min', 'immediate', 'never'
    String? allLedsOff,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/leds/settings/reset',
      params: <String, String>{'all-leds-off': ?allLedsOff, ...extra},
    );
  }
}

/// Typed endpoints for `/system/license`.
///
/// See: [RouterOS Manual — RouterOS license keys](https://help.mikrotik.com/docs/spaces/ROS/pages/328149/RouterOS%2Blicense%2Bkeys)
class SystemLicenseEndpoint {
  final MikrotikClient _client;
  const SystemLicenseEndpoint(this._client);

  /// Lists all records from `/system/license`.
  ///
  /// Equivalent to `GET /system/license`.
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
    return _client.print('/system/license', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/license/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/license', itemId, proplist: proplist);
  }

  /// Calls `POST /system/license/export` — export.
  ///
  /// See: [RouterOS Manual — RouterOS license keys](https://help.mikrotik.com/docs/spaces/ROS/pages/328149/RouterOS%2Blicense%2Bkeys)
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
      '/system/license/export',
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

  /// Calls `POST /system/license/print` — print.
  ///
  /// See: [RouterOS Manual — RouterOS license keys](https://help.mikrotik.com/docs/spaces/ROS/pages/328149/RouterOS%2Blicense%2Bkeys)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/license/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'oid': ?oid,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/license/renew` — renew.
  ///
  /// See: [RouterOS Manual — RouterOS license keys](https://help.mikrotik.com/docs/spaces/ROS/pages/328149/RouterOS%2Blicense%2Bkeys)
  Future<RosResponse> renew({
    /// string value
    String? account,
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

    /// Allowed: 'p-unlimited', 'p1', 'p10'
    String? level,
    String? once,

    /// string value
    String? password,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/license/renew',
      params: <String, String>{
        'account': ?account,
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'interval': ?interval,
        'level': ?level,
        'once': ?once,
        'password': ?password,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/license/generate-new-id`.
class SystemLicenseGenerateNewIdEndpoint {
  final MikrotikClient _client;
  const SystemLicenseGenerateNewIdEndpoint(this._client);
}

/// Typed endpoints for `/system/logging`.
///
/// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
class SystemLoggingEndpoint {
  final MikrotikClient _client;
  const SystemLoggingEndpoint(this._client);

  /// Lists all records from `/system/logging`.
  ///
  /// Equivalent to `GET /system/logging`.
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
    return _client.print('/system/logging', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/logging/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/logging', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/logging`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// specifies one of the system default actions or user specified action listed in actions menu
    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? action,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// prefix added at the beginning of log messages (string value)
    String? prefix,

    /// regex which will be used in order to match or not match message. If the regex is not matched, then even if topic is configured to be logged, but log message does not match regex, action will not be performed. (string value)
    String? regex,

    /// log all messages that falls into specified topic or list of topics. '!' character can be used before topic to exclude messages falling under this topic. For example, we want to log NTP debug info without too much details: /system logging add topics=ntp,debug,!packet
    /// Allowed: '!', 'account', 'acme-client', 'amt', 'async', …
    String? topics,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/logging', <String, String>{
      'action': ?action,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'prefix': ?prefix,
      'regex': ?regex,
      'topics': ?topics,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/logging/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// specifies one of the system default actions or user specified action listed in actions menu
    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? action,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// prefix added at the beginning of log messages (string value)
    String? prefix,

    /// regex which will be used in order to match or not match message. If the regex is not matched, then even if topic is configured to be logged, but log message does not match regex, action will not be performed. (string value)
    String? regex,

    /// log all messages that falls into specified topic or list of topics. '!' character can be used before topic to exclude messages falling under this topic. For example, we want to log NTP debug info without too much details: /system logging add topics=ntp,debug,!packet
    /// Allowed: '!', 'account', 'acme-client', 'amt', 'async', …
    String? topics,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/logging', itemId, <String, String>{
      'action': ?action,
      'comment': ?comment,
      'disabled': ?disabled,
      'numbers': ?numbers,
      'prefix': ?prefix,
      'regex': ?regex,
      'topics': ?topics,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/logging`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/logging', itemId);
  }

  /// Calls `POST /system/logging/comment` — comment.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/logging/disable` — disable.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/logging/edit` — edit.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'comment', 'prefix', 'regex', 'topics'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/logging/enable` — enable.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/logging/export` — export.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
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
      '/system/logging/export',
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

  /// Calls `POST /system/logging/find` — find.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/logging/print` — print.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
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

    /// Allowed: 'about', 'action', 'comment', 'default', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'comment', 'default', 'disabled', …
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
      '/system/logging/print',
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

  /// Calls `POST /system/logging/reset` — reset.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> reset({
    /// specifies one of the system default actions or user specified action listed in actions menu
    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? action,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? numbers,

    /// prefix added at the beginning of log messages (string value)
    String? prefix,

    /// regex which will be used in order to match or not match message. If the regex is not matched, then even if topic is configured to be logged, but log message does not match regex, action will not be performed. (string value)
    String? regex,

    /// log all messages that falls into specified topic or list of topics. '!' character can be used before topic to exclude messages falling under this topic. For example, we want to log NTP debug info without too much details: /system logging add topics=ntp,debug,!packet
    /// Allowed: '!', 'account', 'acme-client', 'amt', 'async', …
    String? topics,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/reset',
      params: <String, String>{
        'action': ?action,
        'comment': ?comment,
        'disabled': ?disabled,
        'numbers': ?numbers,
        'prefix': ?prefix,
        'regex': ?regex,
        'topics': ?topics,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/logging/action`.
///
/// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
class SystemLoggingActionEndpoint {
  final MikrotikClient _client;
  const SystemLoggingActionEndpoint(this._client);

  /// Lists all records from `/system/logging/action`.
  ///
  /// Equivalent to `GET /system/logging/action`.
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
      '/system/logging/action',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/logging/action/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/logging/action', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/logging/action`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'yes'
    String? addTopicsString,

    /// option helps remote syslog to distinguish between individual events within sent batch (string value)
    String? cefEventDelimiter,

    /// Either to check server certificate when using TLS type of logging for remote action.
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// string value
    String? comment,

    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? copyFrom,

    /// specifies number of files used to store log messages, applicable only if action=disk
    String? diskFileCount,

    /// name of the file used to store log messages, applicable only if action=disk (string value)
    String? diskFileName,

    /// specifies maximum size of file in lines, applicable only if action=disk
    String? diskLinesPerFile,

    /// whether to stop to save log messages to disk after the specified disk-lines-per-file and disk-file-count number is reached, applicable only if action=disk
    /// Allowed: 'no', 'yes'
    String? diskStopOnFull,

    /// string value
    String? emailCc,

    /// Whether to use tls when sending email, applicable only if action=email
    /// Allowed: 'no', 'yes'
    String? emailStartTls,

    /// email address where logs are sent, applicable only if action=email (string value)
    String? emailTo,

    /// number of records in local memory buffer, applicable only if action=memory
    String? memoryLines,

    /// whether to stop to save log messages in local buffer after the specified memory-lines number is reached
    /// Allowed: 'no', 'yes'
    String? memoryStopOnFull,

    /// name of an action. When target=memory, this name also serves as the identifier for a specific memory buffer. Multiple actions with target=memory can be created, each storing logs in its own separate buffer. (string value)
    String? name,

    /// whether to keep log messages, which have not yet been displayed in console, applicable if action=echo
    /// Allowed: 'no', 'yes'
    String? remember,

    /// see documentation
    String? remote,

    /// Format for logs to be sent to remote instance:cef - logs are sent in CEF format;default - logs are sent as it is;syslog - logs are sent in BSD-syslog format
    /// Allowed: 'cef', 'default', 'syslog'
    String? remoteLogFormat,

    /// remote logging server's IP/IPv6 address and UDP port, applicable if action=remote
    String? remotePort,

    /// protocol for remote logging messages, TCP and TLS only works with CEF remote-log-format, for syslog it will always use UDP, even if TCP / TLS is set
    /// Allowed: 'tcp', 'tls', 'udp'
    String? remoteProtocol,
    String? script,

    /// source address used when sending packets to remote server (see documentation)
    String? srcAddress,

    /// Allowed: 'auth', 'authpriv', 'cron', 'daemon', 'ftp', …
    String? syslogFacility,

    /// Severity level indicator defined in RFC 3164:Emergency: system is unusableAlert: action must be taken immediatelyCritical: critical conditionsError: error conditionsWarning: warning conditionsNotice: normal but significant conditionInformational: informational messagesDebug: debug-level messages
    /// Allowed: 'alert', 'auto', 'critical', 'debug', 'emergency', …
    String? syslogSeverity,

    /// Timelog format for messages
    /// Allowed: 'bsd-syslog', 'iso8601'
    String? syslogTimeFormat,

    /// storage facility or target of log messagesdisk - logs are saved to the hard driveecho - logs are displayed on the console screenemail - logs are sent by emailmemory - logs are stored in local memory buffer or multiple seperate buffers (RAM files). remote - logs are sent to remote host
    /// Allowed: 'disk', 'echo', 'email', 'memory', 'remote', …
    String? target,

    /// Set VRF on which the remote logging is making outgoing connections, applicable only if target=remote. The setting is available since RouterOS version 7.19.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/logging/action', <String, String>{
      'add-topics-string': ?addTopicsString,
      'cef-event-delimiter': ?cefEventDelimiter,
      'check-certificate': ?checkCertificate,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disk-file-count': ?diskFileCount,
      'disk-file-name': ?diskFileName,
      'disk-lines-per-file': ?diskLinesPerFile,
      'disk-stop-on-full': ?diskStopOnFull,
      'email-cc': ?emailCc,
      'email-start-tls': ?emailStartTls,
      'email-to': ?emailTo,
      'memory-lines': ?memoryLines,
      'memory-stop-on-full': ?memoryStopOnFull,
      'name': ?name,
      'remember': ?remember,
      'remote': ?remote,
      'remote-log-format': ?remoteLogFormat,
      'remote-port': ?remotePort,
      'remote-protocol': ?remoteProtocol,
      'script': ?script,
      'src-address': ?srcAddress,
      'syslog-facility': ?syslogFacility,
      'syslog-severity': ?syslogSeverity,
      'syslog-time-format': ?syslogTimeFormat,
      'target': ?target,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/logging/action/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? addTopicsString,

    /// option helps remote syslog to distinguish between individual events within sent batch (string value)
    String? cefEventDelimiter,

    /// Either to check server certificate when using TLS type of logging for remote action.
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// string value
    String? comment,

    /// specifies number of files used to store log messages, applicable only if action=disk
    String? diskFileCount,

    /// name of the file used to store log messages, applicable only if action=disk (string value)
    String? diskFileName,

    /// specifies maximum size of file in lines, applicable only if action=disk
    String? diskLinesPerFile,

    /// whether to stop to save log messages to disk after the specified disk-lines-per-file and disk-file-count number is reached, applicable only if action=disk
    /// Allowed: 'no', 'yes'
    String? diskStopOnFull,

    /// string value
    String? emailCc,

    /// Whether to use tls when sending email, applicable only if action=email
    /// Allowed: 'no', 'yes'
    String? emailStartTls,

    /// email address where logs are sent, applicable only if action=email (string value)
    String? emailTo,

    /// number of records in local memory buffer, applicable only if action=memory
    String? memoryLines,

    /// whether to stop to save log messages in local buffer after the specified memory-lines number is reached
    /// Allowed: 'no', 'yes'
    String? memoryStopOnFull,

    /// name of an action. When target=memory, this name also serves as the identifier for a specific memory buffer. Multiple actions with target=memory can be created, each storing logs in its own separate buffer. (string value)
    String? name,

    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? numbers,

    /// whether to keep log messages, which have not yet been displayed in console, applicable if action=echo
    /// Allowed: 'no', 'yes'
    String? remember,

    /// see documentation
    String? remote,

    /// Format for logs to be sent to remote instance:cef - logs are sent in CEF format;default - logs are sent as it is;syslog - logs are sent in BSD-syslog format
    /// Allowed: 'cef', 'default', 'syslog'
    String? remoteLogFormat,

    /// remote logging server's IP/IPv6 address and UDP port, applicable if action=remote
    String? remotePort,

    /// protocol for remote logging messages, TCP and TLS only works with CEF remote-log-format, for syslog it will always use UDP, even if TCP / TLS is set
    /// Allowed: 'tcp', 'tls', 'udp'
    String? remoteProtocol,
    String? script,

    /// source address used when sending packets to remote server (see documentation)
    String? srcAddress,

    /// Allowed: 'auth', 'authpriv', 'cron', 'daemon', 'ftp', …
    String? syslogFacility,

    /// Severity level indicator defined in RFC 3164:Emergency: system is unusableAlert: action must be taken immediatelyCritical: critical conditionsError: error conditionsWarning: warning conditionsNotice: normal but significant conditionInformational: informational messagesDebug: debug-level messages
    /// Allowed: 'alert', 'auto', 'critical', 'debug', 'emergency', …
    String? syslogSeverity,

    /// Timelog format for messages
    /// Allowed: 'bsd-syslog', 'iso8601'
    String? syslogTimeFormat,

    /// storage facility or target of log messagesdisk - logs are saved to the hard driveecho - logs are displayed on the console screenemail - logs are sent by emailmemory - logs are stored in local memory buffer or multiple seperate buffers (RAM files). remote - logs are sent to remote host
    /// Allowed: 'disk', 'echo', 'email', 'memory', 'remote', …
    String? target,

    /// Set VRF on which the remote logging is making outgoing connections, applicable only if target=remote. The setting is available since RouterOS version 7.19.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/logging/action', itemId, <String, String>{
      'add-topics-string': ?addTopicsString,
      'cef-event-delimiter': ?cefEventDelimiter,
      'check-certificate': ?checkCertificate,
      'comment': ?comment,
      'disk-file-count': ?diskFileCount,
      'disk-file-name': ?diskFileName,
      'disk-lines-per-file': ?diskLinesPerFile,
      'disk-stop-on-full': ?diskStopOnFull,
      'email-cc': ?emailCc,
      'email-start-tls': ?emailStartTls,
      'email-to': ?emailTo,
      'memory-lines': ?memoryLines,
      'memory-stop-on-full': ?memoryStopOnFull,
      'name': ?name,
      'numbers': ?numbers,
      'remember': ?remember,
      'remote': ?remote,
      'remote-log-format': ?remoteLogFormat,
      'remote-port': ?remotePort,
      'remote-protocol': ?remoteProtocol,
      'script': ?script,
      'src-address': ?srcAddress,
      'syslog-facility': ?syslogFacility,
      'syslog-severity': ?syslogSeverity,
      'syslog-time-format': ?syslogTimeFormat,
      'target': ?target,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/logging/action`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/logging/action', itemId);
  }

  /// Calls `POST /system/logging/action/comment` — comment.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/action/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/logging/action/edit` — edit.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> edit({
    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? number,

    /// Allowed: 'add-topics-string', 'cef-event-delimiter', 'check-certificate', 'comment', 'disk-file-count', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/action/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/logging/action/export` — export.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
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
      '/system/logging/action/export',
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

  /// Calls `POST /system/logging/action/find` — find.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/action/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/logging/action/print` — print.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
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

    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? from,

    /// Allowed: 'about', 'add-topics-string', 'cef-event-delimiter', 'check-certificate', 'comment', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'add-topics-string', 'cef-event-delimiter', 'check-certificate', 'comment', …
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
      '/system/logging/action/print',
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

  /// Calls `POST /system/logging/action/reset` — reset.
  ///
  /// See: [RouterOS Manual — Log](https://help.mikrotik.com/docs/spaces/ROS/pages/328094/Log)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? addTopicsString,

    /// option helps remote syslog to distinguish between individual events within sent batch (string value)
    String? cefEventDelimiter,

    /// Either to check server certificate when using TLS type of logging for remote action.
    /// Allowed: 'no', 'yes'
    String? checkCertificate,

    /// string value
    String? comment,

    /// specifies number of files used to store log messages, applicable only if action=disk
    String? diskFileCount,

    /// name of the file used to store log messages, applicable only if action=disk (string value)
    String? diskFileName,

    /// specifies maximum size of file in lines, applicable only if action=disk
    String? diskLinesPerFile,

    /// whether to stop to save log messages to disk after the specified disk-lines-per-file and disk-file-count number is reached, applicable only if action=disk
    /// Allowed: 'no', 'yes'
    String? diskStopOnFull,

    /// string value
    String? emailCc,

    /// Whether to use tls when sending email, applicable only if action=email
    /// Allowed: 'no', 'yes'
    String? emailStartTls,

    /// email address where logs are sent, applicable only if action=email (string value)
    String? emailTo,

    /// number of records in local memory buffer, applicable only if action=memory
    String? memoryLines,

    /// whether to stop to save log messages in local buffer after the specified memory-lines number is reached
    /// Allowed: 'no', 'yes'
    String? memoryStopOnFull,

    /// name of an action. When target=memory, this name also serves as the identifier for a specific memory buffer. Multiple actions with target=memory can be created, each storing logs in its own separate buffer. (string value)
    String? name,

    /// Allowed: 'disk', 'echo', 'memory', 'remote'
    String? numbers,

    /// whether to keep log messages, which have not yet been displayed in console, applicable if action=echo
    /// Allowed: 'no', 'yes'
    String? remember,

    /// see documentation
    String? remote,

    /// Format for logs to be sent to remote instance:cef - logs are sent in CEF format;default - logs are sent as it is;syslog - logs are sent in BSD-syslog format
    /// Allowed: 'cef', 'default', 'syslog'
    String? remoteLogFormat,

    /// remote logging server's IP/IPv6 address and UDP port, applicable if action=remote
    String? remotePort,

    /// protocol for remote logging messages, TCP and TLS only works with CEF remote-log-format, for syslog it will always use UDP, even if TCP / TLS is set
    /// Allowed: 'tcp', 'tls', 'udp'
    String? remoteProtocol,
    String? script,

    /// source address used when sending packets to remote server (see documentation)
    String? srcAddress,

    /// Allowed: 'auth', 'authpriv', 'cron', 'daemon', 'ftp', …
    String? syslogFacility,

    /// Severity level indicator defined in RFC 3164:Emergency: system is unusableAlert: action must be taken immediatelyCritical: critical conditionsError: error conditionsWarning: warning conditionsNotice: normal but significant conditionInformational: informational messagesDebug: debug-level messages
    /// Allowed: 'alert', 'auto', 'critical', 'debug', 'emergency', …
    String? syslogSeverity,

    /// Timelog format for messages
    /// Allowed: 'bsd-syslog', 'iso8601'
    String? syslogTimeFormat,

    /// storage facility or target of log messagesdisk - logs are saved to the hard driveecho - logs are displayed on the console screenemail - logs are sent by emailmemory - logs are stored in local memory buffer or multiple seperate buffers (RAM files). remote - logs are sent to remote host
    /// Allowed: 'disk', 'echo', 'email', 'memory', 'remote', …
    String? target,

    /// Set VRF on which the remote logging is making outgoing connections, applicable only if target=remote. The setting is available since RouterOS version 7.19.
    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/logging/action/reset',
      params: <String, String>{
        'add-topics-string': ?addTopicsString,
        'cef-event-delimiter': ?cefEventDelimiter,
        'check-certificate': ?checkCertificate,
        'comment': ?comment,
        'disk-file-count': ?diskFileCount,
        'disk-file-name': ?diskFileName,
        'disk-lines-per-file': ?diskLinesPerFile,
        'disk-stop-on-full': ?diskStopOnFull,
        'email-cc': ?emailCc,
        'email-start-tls': ?emailStartTls,
        'email-to': ?emailTo,
        'memory-lines': ?memoryLines,
        'memory-stop-on-full': ?memoryStopOnFull,
        'name': ?name,
        'numbers': ?numbers,
        'remember': ?remember,
        'remote': ?remote,
        'remote-log-format': ?remoteLogFormat,
        'remote-port': ?remotePort,
        'remote-protocol': ?remoteProtocol,
        'script': ?script,
        'src-address': ?srcAddress,
        'syslog-facility': ?syslogFacility,
        'syslog-severity': ?syslogSeverity,
        'syslog-time-format': ?syslogTimeFormat,
        'target': ?target,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/logging/action/clear`.
class SystemLoggingActionClearEndpoint {
  final MikrotikClient _client;
  const SystemLoggingActionClearEndpoint(this._client);
}

/// Typed endpoints for `/system/note`.
///
/// See: [RouterOS Manual — Note](https://help.mikrotik.com/docs/spaces/ROS/pages/40992863/Note)
class SystemNoteEndpoint {
  final MikrotikClient _client;
  const SystemNoteEndpoint(this._client);

  /// Lists all records from `/system/note`.
  ///
  /// Equivalent to `GET /system/note`.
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
    return _client.print('/system/note', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/note/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/note', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/note/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Note that will be displayed. (string value)
    String? note,

    /// Whether to show system note before telnet login prompt.
    /// Allowed: 'no', 'yes'
    String? showAtCliLogin,

    /// Whether to show system note on each login
    /// Allowed: 'no', 'yes'
    String? showAtLogin,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/note', itemId, <String, String>{
      'note': ?note,
      'show-at-cli-login': ?showAtCliLogin,
      'show-at-login': ?showAtLogin,
      ...extra,
    });
  }

  /// Calls `POST /system/note/edit` — edit.
  ///
  /// See: [RouterOS Manual — Note](https://help.mikrotik.com/docs/spaces/ROS/pages/40992863/Note)
  Future<RosResponse> edit({
    /// Allowed: 'note', 'show-at-cli-login', 'show-at-login'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/note/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/note/export` — export.
  ///
  /// See: [RouterOS Manual — Note](https://help.mikrotik.com/docs/spaces/ROS/pages/40992863/Note)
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
      '/system/note/export',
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

  /// Calls `POST /system/note/print` — print.
  ///
  /// See: [RouterOS Manual — Note](https://help.mikrotik.com/docs/spaces/ROS/pages/40992863/Note)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/note/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'oid': ?oid,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/note/reset` — reset.
  ///
  /// See: [RouterOS Manual — Note](https://help.mikrotik.com/docs/spaces/ROS/pages/40992863/Note)
  Future<RosResponse> reset({
    /// Note that will be displayed. (string value)
    String? note,

    /// Whether to show system note before telnet login prompt.
    /// Allowed: 'no', 'yes'
    String? showAtCliLogin,

    /// Whether to show system note on each login
    /// Allowed: 'no', 'yes'
    String? showAtLogin,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/note/reset',
      params: <String, String>{
        'note': ?note,
        'show-at-cli-login': ?showAtCliLogin,
        'show-at-login': ?showAtLogin,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/ntp`.
///
/// See: [RouterOS Manual — NTP](https://help.mikrotik.com/docs/spaces/ROS/pages/40992869/NTP)
class SystemNtpEndpoint {
  final MikrotikClient _client;
  const SystemNtpEndpoint(this._client);

  /// Calls `POST /system/ntp/export` — export.
  ///
  /// See: [RouterOS Manual — NTP](https://help.mikrotik.com/docs/spaces/ROS/pages/40992869/NTP)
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
      '/system/ntp/export',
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

/// Typed endpoints for `/system/ntp/client`.
class SystemNtpClientEndpoint {
  final MikrotikClient _client;
  const SystemNtpClientEndpoint(this._client);

  /// Lists all records from `/system/ntp/client`.
  ///
  /// Equivalent to `GET /system/ntp/client`.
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
    return _client.print('/system/ntp/client', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/ntp/client/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/ntp/client', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/ntp/client/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? enabled,

    /// Allowed: 'broadcast', 'manycast', 'multicast', 'unicast'
    String? mode,
    String? servers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/ntp/client', itemId, <String, String>{
      'enabled': ?enabled,
      'mode': ?mode,
      'servers': ?servers,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Calls `POST /system/ntp/client/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'enabled', 'mode', 'servers', 'vrf'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/ntp/client/export` — export.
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
      '/system/ntp/client/export',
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

  /// Calls `POST /system/ntp/client/print` — print.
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
      '/system/ntp/client/print',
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

  /// Calls `POST /system/ntp/client/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? enabled,

    /// Allowed: 'broadcast', 'manycast', 'multicast', 'unicast'
    String? mode,
    String? servers,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/reset',
      params: <String, String>{
        'enabled': ?enabled,
        'mode': ?mode,
        'servers': ?servers,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/ntp/client/reset-freq-drift`.
class SystemNtpClientResetFreqDriftEndpoint {
  final MikrotikClient _client;
  const SystemNtpClientResetFreqDriftEndpoint(this._client);
}

/// Typed endpoints for `/system/ntp/client/servers`.
class SystemNtpClientServersEndpoint {
  final MikrotikClient _client;
  const SystemNtpClientServersEndpoint(this._client);

  /// Lists all records from `/system/ntp/client/servers`.
  ///
  /// Equivalent to `GET /system/ntp/client/servers`.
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
      '/system/ntp/client/servers',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/ntp/client/servers/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/ntp/client/servers',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/system/ntp/client/servers`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? address,

    /// Allowed: 'none'
    String? authKey,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? iburst,
    String? maxPoll,
    String? minPoll,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/ntp/client/servers', <String, String>{
      'address': ?address,
      'auth-key': ?authKey,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'iburst': ?iburst,
      'max-poll': ?maxPoll,
      'min-poll': ?minPoll,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/ntp/client/servers/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? address,

    /// Allowed: 'none'
    String? authKey,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? iburst,
    String? maxPoll,
    String? minPoll,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/ntp/client/servers', itemId, <String, String>{
      'address': ?address,
      'auth-key': ?authKey,
      'comment': ?comment,
      'disabled': ?disabled,
      'iburst': ?iburst,
      'max-poll': ?maxPoll,
      'min-poll': ?minPoll,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/ntp/client/servers`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/ntp/client/servers', itemId);
  }

  /// Calls `POST /system/ntp/client/servers/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/servers/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/ntp/client/servers/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/servers/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/ntp/client/servers/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'auth-key', 'comment', 'iburst', 'max-poll', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/servers/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/ntp/client/servers/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/servers/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/ntp/client/servers/export` — export.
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
      '/system/ntp/client/servers/export',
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

  /// Calls `POST /system/ntp/client/servers/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/servers/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/ntp/client/servers/print` — print.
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

    /// Allowed: 'about', 'address', 'auth-key', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'auth-key', 'comment', 'disabled', …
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
      '/system/ntp/client/servers/print',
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

  /// Calls `POST /system/ntp/client/servers/reset` — reset.
  Future<RosResponse> reset({
    String? address,

    /// Allowed: 'none'
    String? authKey,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? iburst,
    String? maxPoll,
    String? minPoll,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/client/servers/reset',
      params: <String, String>{
        'address': ?address,
        'auth-key': ?authKey,
        'comment': ?comment,
        'disabled': ?disabled,
        'iburst': ?iburst,
        'max-poll': ?maxPoll,
        'min-poll': ?minPoll,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/ntp/key`.
class SystemNtpKeyEndpoint {
  final MikrotikClient _client;
  const SystemNtpKeyEndpoint(this._client);

  /// Lists all records from `/system/ntp/key`.
  ///
  /// Equivalent to `GET /system/ntp/key`.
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
    return _client.print('/system/ntp/key', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/ntp/key/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/ntp/key', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/ntp/key`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,
    String? keyId,

    /// string value
    String? keyVal,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/ntp/key', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'key-id': ?keyId,
      'key-val': ?keyVal,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/ntp/key/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,
    String? keyId,

    /// string value
    String? keyVal,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/ntp/key', itemId, <String, String>{
      'comment': ?comment,
      'key-id': ?keyId,
      'key-val': ?keyVal,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/ntp/key`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/ntp/key', itemId);
  }

  /// Calls `POST /system/ntp/key/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/key/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/ntp/key/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'key-id', 'key-val'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/key/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/ntp/key/export` — export.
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
      '/system/ntp/key/export',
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

  /// Calls `POST /system/ntp/key/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/key/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/ntp/key/print` — print.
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

    /// Allowed: 'about', 'comment', 'key-id', 'key-val'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'key-id', 'key-val'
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
      '/system/ntp/key/print',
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

  /// Calls `POST /system/ntp/key/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? keyId,

    /// string value
    String? keyVal,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/key/reset',
      params: <String, String>{
        'comment': ?comment,
        'key-id': ?keyId,
        'key-val': ?keyVal,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/ntp/monitor-peers`.
class SystemNtpMonitorPeersEndpoint {
  final MikrotikClient _client;
  const SystemNtpMonitorPeersEndpoint(this._client);
}

/// Typed endpoints for `/system/ntp/server`.
class SystemNtpServerEndpoint {
  final MikrotikClient _client;
  const SystemNtpServerEndpoint(this._client);

  /// Lists all records from `/system/ntp/server`.
  ///
  /// Equivalent to `GET /system/ntp/server`.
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
    return _client.print('/system/ntp/server', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/ntp/server/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/ntp/server', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/ntp/server/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'none'
    String? authKey,

    /// Allowed: 'no', 'yes'
    String? broadcast,

    /// A.B.C.D    (IP address)
    String? broadcastAddresses,

    /// Allowed: 'no', 'yes'
    String? enabled,
    String? localClockStratum,

    /// Allowed: 'no', 'yes'
    String? manycast,

    /// Allowed: 'no', 'yes'
    String? multicast,

    /// Allowed: 'no', 'yes'
    String? useLocalClock,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/ntp/server', itemId, <String, String>{
      'auth-key': ?authKey,
      'broadcast': ?broadcast,
      'broadcast-addresses': ?broadcastAddresses,
      'enabled': ?enabled,
      'local-clock-stratum': ?localClockStratum,
      'manycast': ?manycast,
      'multicast': ?multicast,
      'use-local-clock': ?useLocalClock,
      'vrf': ?vrf,
      ...extra,
    });
  }

  /// Calls `POST /system/ntp/server/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'auth-key', 'broadcast', 'broadcast-addresses', 'enabled', 'local-clock-stratum', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/server/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/ntp/server/export` — export.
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
      '/system/ntp/server/export',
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

  /// Calls `POST /system/ntp/server/print` — print.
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
      '/system/ntp/server/print',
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

  /// Calls `POST /system/ntp/server/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'none'
    String? authKey,

    /// Allowed: 'no', 'yes'
    String? broadcast,

    /// A.B.C.D    (IP address)
    String? broadcastAddresses,

    /// Allowed: 'no', 'yes'
    String? enabled,
    String? localClockStratum,

    /// Allowed: 'no', 'yes'
    String? manycast,

    /// Allowed: 'no', 'yes'
    String? multicast,

    /// Allowed: 'no', 'yes'
    String? useLocalClock,

    /// Allowed: 'main'
    String? vrf,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ntp/server/reset',
      params: <String, String>{
        'auth-key': ?authKey,
        'broadcast': ?broadcast,
        'broadcast-addresses': ?broadcastAddresses,
        'enabled': ?enabled,
        'local-clock-stratum': ?localClockStratum,
        'manycast': ?manycast,
        'multicast': ?multicast,
        'use-local-clock': ?useLocalClock,
        'vrf': ?vrf,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/package`.
class SystemPackageEndpoint {
  final MikrotikClient _client;
  const SystemPackageEndpoint(this._client);

  /// Lists all records from `/system/package`.
  ///
  /// Equivalent to `GET /system/package`.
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
    return _client.print('/system/package', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/package/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/package', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/package/update/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'development', 'long-term', 'stable', 'testing'
    String? channel,

    /// Allowed: 'no', 'yes', 'yes-without-crl'
    String? checkCertificate,

    /// Allowed: 'auto', 'ipv4', 'ipv6'
    String? ipVersion,

    /// Allowed: 'http', 'https'
    String? mode,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/package/update', itemId, <String, String>{
      'channel': ?channel,
      'check-certificate': ?checkCertificate,
      'ip-version': ?ipVersion,
      'mode': ?mode,
      ...extra,
    });
  }

  /// Calls `POST /system/package/disable` — disable.
  Future<RosResponse> disable({
    /// Allowed: 'calea', 'container', 'dude', 'gps', 'iot', …
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/package/enable` — enable.
  Future<RosResponse> enable({
    /// Allowed: 'calea', 'container', 'dude', 'gps', 'iot', …
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/package/export` — export.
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
      '/system/package/export',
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

  /// Calls `POST /system/package/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/package/print` — print.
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

    /// Allowed: 'calea', 'container', 'dude', 'gps', 'iot', …
    String? from,

    /// Allowed: 'about', 'available', 'build-time', 'bundle', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'available', 'build-time', 'bundle', 'disabled', …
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
      '/system/package/print',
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

  /// Calls `POST /system/package/update/cancel` — cancel.
  Future<RosResponse> updatecancel({
    String? asValue,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/update/cancel',
      params: <String, String>{'as-value': ?asValue, ...extra},
    );
  }

  /// Calls `POST /system/package/update/check-for-updates` — check-for-updates.
  Future<RosResponse> updatecheckForUpdates({
    String? append,
    String? asValue,
    String? do$,

    /// time interval
    String? duration,
    String? fetchChangelog,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? once,

    /// Allowed: 'changelog', 'channel', 'check-certificate', 'installed-version', 'ip-version', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/update/check-for-updates',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'fetch-changelog': ?fetchChangelog,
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

  /// Calls `POST /system/package/update/download` — download.
  Future<RosResponse> updatedownload({
    String? append,
    String? asValue,
    String? do$,

    /// time interval
    String? duration,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// Allowed: 'no', 'yes'
    String? ignoreMissing,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? once,

    /// Allowed: 'channel', 'check-certificate', 'installed-version', 'ip-version', 'latest-version', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/update/download',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'ignore-missing': ?ignoreMissing,
        'interval': ?interval,
        'once': ?once,
        'proplist': ?proplist,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/package/update/edit` — edit.
  Future<RosResponse> updateedit({
    /// Allowed: 'channel', 'check-certificate', 'ip-version', 'mode'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/update/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/package/update/export` — export.
  Future<RosResponse> updateexport({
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
      '/system/package/update/export',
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

  /// Calls `POST /system/package/update/install` — install.
  Future<RosResponse> updateinstall({
    String? append,
    String? asValue,
    String? do$,

    /// time interval
    String? duration,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// Allowed: 'no', 'yes'
    String? ignoreMissing,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? once,

    /// Allowed: 'channel', 'check-certificate', 'installed-version', 'ip-version', 'latest-version', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/update/install',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'do': ?do$,
        'duration': ?duration,
        'file': ?file,
        'freeze-frame-interval': ?freezeFrameInterval,
        'ignore-missing': ?ignoreMissing,
        'interval': ?interval,
        'once': ?once,
        'proplist': ?proplist,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/package/update/print` — print.
  Future<RosResponse> updateprint({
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
      '/system/package/update/print',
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

  /// Calls `POST /system/package/update/reset` — reset.
  Future<RosResponse> updatereset({
    /// Allowed: 'development', 'long-term', 'stable', 'testing'
    String? channel,

    /// Allowed: 'no', 'yes', 'yes-without-crl'
    String? checkCertificate,

    /// Allowed: 'auto', 'ipv4', 'ipv6'
    String? ipVersion,

    /// Allowed: 'http', 'https'
    String? mode,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/update/reset',
      params: <String, String>{
        'channel': ?channel,
        'check-certificate': ?checkCertificate,
        'ip-version': ?ipVersion,
        'mode': ?mode,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/package/apply-changes`.
class SystemPackageApplyChangesEndpoint {
  final MikrotikClient _client;
  const SystemPackageApplyChangesEndpoint(this._client);
}

/// Typed endpoints for `/system/package/downgrade`.
class SystemPackageDowngradeEndpoint {
  final MikrotikClient _client;
  const SystemPackageDowngradeEndpoint(this._client);
}

/// Typed endpoints for `/system/package/local-update`.
class SystemPackageLocalUpdateEndpoint {
  final MikrotikClient _client;
  const SystemPackageLocalUpdateEndpoint(this._client);

  /// Lists all records from `/system/package/local-update`.
  ///
  /// Equivalent to `GET /system/package/local-update`.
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
      '/system/package/local-update',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/package/local-update/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/package/local-update',
      itemId,
      proplist: proplist,
    );
  }

  /// Calls `POST /system/package/local-update/export` — export.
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
      '/system/package/local-update/export',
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

  /// Calls `POST /system/package/local-update/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/local-update/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/package/local-update/print` — print.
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

    /// Allowed: 'about', 'completed', 'download', 'name', 'source', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'completed', 'download', 'name', 'source', …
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
      '/system/package/local-update/print',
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

  /// Calls `POST /system/package/local-update/refresh` — refresh.
  Future<RosResponse> refresh([Map<String, String> params = const {}]) {
    return _client.command(
      '/system/package/local-update/refresh',
      params: params,
    );
  }
}

/// Typed endpoints for `/system/package/local-update/download`.
class SystemPackageLocalUpdateDownloadEndpoint {
  final MikrotikClient _client;
  const SystemPackageLocalUpdateDownloadEndpoint(this._client);
}

/// Typed endpoints for `/system/package/local-update/download-all`.
class SystemPackageLocalUpdateDownloadAllEndpoint {
  final MikrotikClient _client;
  const SystemPackageLocalUpdateDownloadAllEndpoint(this._client);
}

/// Typed endpoints for `/system/package/local-update/mirror`.
class SystemPackageLocalUpdateMirrorEndpoint {
  final MikrotikClient _client;
  const SystemPackageLocalUpdateMirrorEndpoint(this._client);

  /// Lists all records from `/system/package/local-update/mirror`.
  ///
  /// Equivalent to `GET /system/package/local-update/mirror`.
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
      '/system/package/local-update/mirror',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/package/local-update/mirror/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/package/local-update/mirror',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/system/package/local-update/mirror/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// 5m..7101w3d6h28m15s    (time interval)
    String? checkInterval,

    /// Allowed: 'no', 'yes'
    String? enabled,

    /// string value
    String? password,

    /// see documentation
    String? primaryServer,

    /// see documentation
    String? secondaryServer,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/system/package/local-update/mirror', itemId, <String, String>{
          'check-interval': ?checkInterval,
          'enabled': ?enabled,
          'password': ?password,
          'primary-server': ?primaryServer,
          'secondary-server': ?secondaryServer,
          'user': ?user,
          ...extra,
        });
  }

  /// Calls `POST /system/package/local-update/mirror/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'check-interval', 'enabled', 'password', 'primary-server', 'secondary-server', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/local-update/mirror/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/package/local-update/mirror/export` — export.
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
      '/system/package/local-update/mirror/export',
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

  /// Calls `POST /system/package/local-update/mirror/print` — print.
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
      '/system/package/local-update/mirror/print',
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

  /// Calls `POST /system/package/local-update/mirror/reset` — reset.
  Future<RosResponse> reset({
    /// 5m..7101w3d6h28m15s    (time interval)
    String? checkInterval,

    /// Allowed: 'no', 'yes'
    String? enabled,

    /// string value
    String? password,

    /// see documentation
    String? primaryServer,

    /// see documentation
    String? secondaryServer,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/local-update/mirror/reset',
      params: <String, String>{
        'check-interval': ?checkInterval,
        'enabled': ?enabled,
        'password': ?password,
        'primary-server': ?primaryServer,
        'secondary-server': ?secondaryServer,
        'user': ?user,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/package/local-update/mirror/force-check`.
class SystemPackageLocalUpdateMirrorForceCheckEndpoint {
  final MikrotikClient _client;
  const SystemPackageLocalUpdateMirrorForceCheckEndpoint(this._client);
}

/// Typed endpoints for `/system/package/local-update/update-package-source`.
class SystemPackageLocalUpdateUpdatePackageSourceEndpoint {
  final MikrotikClient _client;
  const SystemPackageLocalUpdateUpdatePackageSourceEndpoint(this._client);

  /// Lists all records from `/system/package/local-update/update-package-source`.
  ///
  /// Equivalent to `GET /system/package/local-update/update-package-source`.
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
      '/system/package/local-update/update-package-source',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/package/local-update/update-package-source/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/package/local-update/update-package-source',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/system/package/local-update/update-package-source`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// see documentation
    String? address,
    String? copyFrom,

    /// string value
    String? password,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.add(
      '/system/package/local-update/update-package-source',
      <String, String>{
        'address': ?address,
        'copy-from': ?copyFrom,
        'password': ?password,
        'user': ?user,
        ...extra,
      },
    );
  }

  /// Updates the record with [itemId] at `/system/package/local-update/update-package-source/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// see documentation
    String? address,
    String? numbers,

    /// string value
    String? password,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.set(
      '/system/package/local-update/update-package-source',
      itemId,
      <String, String>{
        'address': ?address,
        'numbers': ?numbers,
        'password': ?password,
        'user': ?user,
        ...extra,
      },
    );
  }

  /// Removes the record with [itemId] from `/system/package/local-update/update-package-source`.
  Future<void> remove(String itemId) {
    return _client.remove(
      '/system/package/local-update/update-package-source',
      itemId,
    );
  }

  /// Calls `POST /system/package/local-update/update-package-source/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'password', 'user'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/local-update/update-package-source/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/package/local-update/update-package-source/export` — export.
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
      '/system/package/local-update/update-package-source/export',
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

  /// Calls `POST /system/package/local-update/update-package-source/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/local-update/update-package-source/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/package/local-update/update-package-source/print` — print.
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

    /// Allowed: 'about', 'address', 'password', 'user'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'password', 'user'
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
      '/system/package/local-update/update-package-source/print',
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

  /// Calls `POST /system/package/local-update/update-package-source/reset` — reset.
  Future<RosResponse> reset({
    /// see documentation
    String? address,
    String? numbers,

    /// string value
    String? password,

    /// string value
    String? user,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/package/local-update/update-package-source/reset',
      params: <String, String>{
        'address': ?address,
        'numbers': ?numbers,
        'password': ?password,
        'user': ?user,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/package/uninstall`.
class SystemPackageUninstallEndpoint {
  final MikrotikClient _client;
  const SystemPackageUninstallEndpoint(this._client);
}

/// Typed endpoints for `/system/package/unschedule`.
class SystemPackageUnscheduleEndpoint {
  final MikrotikClient _client;
  const SystemPackageUnscheduleEndpoint(this._client);
}

/// Typed endpoints for `/system/reboot`.
class SystemRebootEndpoint {
  final MikrotikClient _client;
  const SystemRebootEndpoint(this._client);
}

/// Typed endpoints for `/system/recursive-print`.
class SystemRecursivePrintEndpoint {
  final MikrotikClient _client;
  const SystemRecursivePrintEndpoint(this._client);
}

/// Typed endpoints for `/system/regulatory`.
class SystemRegulatoryEndpoint {
  final MikrotikClient _client;
  const SystemRegulatoryEndpoint(this._client);

  /// Lists all records from `/system/regulatory`.
  ///
  /// Equivalent to `GET /system/regulatory`.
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
    return _client.print('/system/regulatory', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/regulatory/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/regulatory', itemId, proplist: proplist);
  }

  /// Calls `POST /system/regulatory/export` — export.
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
      '/system/regulatory/export',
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

  /// Calls `POST /system/regulatory/print` — print.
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
      '/system/regulatory/print',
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
}

/// Typed endpoints for `/system/reset-configuration`.
class SystemResetConfigurationEndpoint {
  final MikrotikClient _client;
  const SystemResetConfigurationEndpoint(this._client);
}

/// Typed endpoints for `/system/resource`.
///
/// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
class SystemResourceEndpoint {
  final MikrotikClient _client;
  const SystemResourceEndpoint(this._client);

  /// Lists all records from `/system/resource`.
  ///
  /// Equivalent to `GET /system/resource`.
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
    return _client.print('/system/resource', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/resource/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/resource', itemId, proplist: proplist);
  }

  /// Calls `POST /system/resource/export` — export.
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
      '/system/resource/export',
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

  /// Calls `POST /system/resource/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> monitor({
    String? append,
    String? asValue,
    String? do$,

    /// Power-off duration before re-enabling USB (time interval)
    String? duration,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,

    /// 00:00:00.020..00:00:05    (time interval)
    String? interval,
    String? once,

    /// Allowed: 'cpu-used', 'free-memory'
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/monitor',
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

  /// Calls `POST /system/resource/print` — print.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> print({
    String? asValue,
    String? comments,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/print',
      params: <String, String>{
        'as-value': ?asValue,
        'comments': ?comments,
        'file': ?file,
        'interval': ?interval,
        'oid': ?oid,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/resource/cpu`.
///
/// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
class SystemResourceCpuEndpoint {
  final MikrotikClient _client;
  const SystemResourceCpuEndpoint(this._client);

  /// Lists all records from `/system/resource/cpu`.
  ///
  /// Equivalent to `GET /system/resource/cpu`.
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
    return _client.print('/system/resource/cpu', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/resource/cpu/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/resource/cpu', itemId, proplist: proplist);
  }

  /// Calls `POST /system/resource/cpu/find` — find.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/cpu/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/resource/cpu/print` — print.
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

    /// Allowed: 'about', 'cpu', 'disk', 'irq', 'load'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'cpu', 'disk', 'irq', 'load'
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
      '/system/resource/cpu/print',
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
        'oid': ?oid,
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

/// Typed endpoints for `/system/resource/hardware`.
///
/// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
class SystemResourceHardwareEndpoint {
  final MikrotikClient _client;
  const SystemResourceHardwareEndpoint(this._client);

  /// Lists all records from `/system/resource/hardware`.
  ///
  /// Equivalent to `GET /system/resource/hardware`.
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
      '/system/resource/hardware',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/resource/hardware/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/resource/hardware', itemId, proplist: proplist);
  }

  /// Calls `POST /system/resource/hardware/export` — export.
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
      '/system/resource/hardware/export',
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

  /// Calls `POST /system/resource/hardware/find` — find.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/hardware/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/resource/hardware/print` — print.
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

    /// Allowed: '0000:00:00.0', '0000:00:01.0', '0000:00:01.1', '0000:00:01.3', '0000:00:02.0', …
    String? from,

    /// Allowed: 'about', 'category', 'device-id', 'device-path', 'inactive', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'category', 'device-id', 'device-path', 'inactive', …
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
      '/system/resource/hardware/print',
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

/// Typed endpoints for `/system/resource/hardware/authorize`.
class SystemResourceHardwareAuthorizeEndpoint {
  final MikrotikClient _client;
  const SystemResourceHardwareAuthorizeEndpoint(this._client);
}

/// Typed endpoints for `/system/resource/hardware/usb-power-reset`.
class SystemResourceHardwareUsbPowerResetEndpoint {
  final MikrotikClient _client;
  const SystemResourceHardwareUsbPowerResetEndpoint(this._client);
}

/// Typed endpoints for `/system/resource/hardware/usb-settings`.
///
/// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
class SystemResourceHardwareUsbSettingsEndpoint {
  final MikrotikClient _client;
  const SystemResourceHardwareUsbSettingsEndpoint(this._client);

  /// Lists all records from `/system/resource/hardware/usb-settings`.
  ///
  /// Equivalent to `GET /system/resource/hardware/usb-settings`.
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
      '/system/resource/hardware/usb-settings',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/resource/hardware/usb-settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/resource/hardware/usb-settings',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/system/resource/hardware/usb-settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Enable or disable USB device authorization
    /// Allowed: 'no', 'yes'
    String? authorization,
    Map<String, String> extra = const {},
  }) {
    return _client.set(
      '/system/resource/hardware/usb-settings',
      itemId,
      <String, String>{'authorization': ?authorization, ...extra},
    );
  }

  /// Calls `POST /system/resource/hardware/usb-settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> edit({
    /// Allowed: 'authorization'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/hardware/usb-settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/resource/hardware/usb-settings/export` — export.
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
      '/system/resource/hardware/usb-settings/export',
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

  /// Calls `POST /system/resource/hardware/usb-settings/print` — print.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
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
      '/system/resource/hardware/usb-settings/print',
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

  /// Calls `POST /system/resource/hardware/usb-settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> reset({
    /// Enable or disable USB device authorization
    /// Allowed: 'no', 'yes'
    String? authorization,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/hardware/usb-settings/reset',
      params: <String, String>{'authorization': ?authorization, ...extra},
    );
  }
}

/// Typed endpoints for `/system/resource/irq`.
///
/// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
class SystemResourceIrqEndpoint {
  final MikrotikClient _client;
  const SystemResourceIrqEndpoint(this._client);

  /// Lists all records from `/system/resource/irq`.
  ///
  /// Equivalent to `GET /system/resource/irq`.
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
    return _client.print('/system/resource/irq', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/resource/irq/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/resource/irq', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/resource/irq/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// CPU model that is on the board
    /// Allowed: 'auto'
    String? cpu,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/resource/irq', itemId, <String, String>{
      'cpu': ?cpu,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /system/resource/irq/edit` — edit.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'cpu'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/irq/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/resource/irq/export` — export.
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
      '/system/resource/irq/export',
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

  /// Calls `POST /system/resource/irq/find` — find.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/irq/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/resource/irq/print` — print.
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

    /// Allowed: 'about', 'active-cpu', 'count', 'cpu', 'irq', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,
    String? perCpuCount,

    /// Allowed: 'about', 'active-cpu', 'count', 'cpu', 'irq', …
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
      '/system/resource/irq/print',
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
        'per-cpu-count': ?perCpuCount,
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

  /// Calls `POST /system/resource/irq/reset` — reset.
  ///
  /// See: [RouterOS Manual — Resource](https://help.mikrotik.com/docs/spaces/ROS/pages/40992875/Resource)
  Future<RosResponse> reset({
    /// CPU model that is on the board
    /// Allowed: 'auto'
    String? cpu,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/resource/irq/reset',
      params: <String, String>{'cpu': ?cpu, 'numbers': ?numbers, ...extra},
    );
  }
}

/// Typed endpoints for `/system/rtrace`.
class SystemRtraceEndpoint {
  final MikrotikClient _client;
  const SystemRtraceEndpoint(this._client);

  /// Lists all records from `/system/rtrace`.
  ///
  /// Equivalent to `GET /system/rtrace`.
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
    return _client.print('/system/rtrace', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/rtrace/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/rtrace', itemId, proplist: proplist);
  }

  /// Calls `POST /system/rtrace/export` — export.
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
      '/system/rtrace/export',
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

  /// Calls `POST /system/rtrace/print` — print.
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
      '/system/rtrace/print',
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

  /// Calls `POST /system/rtrace/start` — start.
  Future<RosResponse> start([Map<String, String> params = const {}]) {
    return _client.command('/system/rtrace/start', params: params);
  }

  /// Calls `POST /system/rtrace/stop` — stop.
  Future<RosResponse> stop([Map<String, String> params = const {}]) {
    return _client.command('/system/rtrace/stop', params: params);
  }
}

/// Typed endpoints for `/system/scheduler`.
///
/// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
class SystemSchedulerEndpoint {
  final MikrotikClient _client;
  const SystemSchedulerEndpoint(this._client);

  /// Lists all records from `/system/scheduler`.
  ///
  /// Equivalent to `GET /system/scheduler`.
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
    return _client.print('/system/scheduler', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/scheduler/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/scheduler', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/scheduler`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? interval,

    /// string value
    String? name,

    /// string value
    String? onEvent,

    /// Allowed: 'api', 'ftp', 'local', 'password', 'policy', …
    String? policy,
    String? startDate,

    /// Allowed: 'startup'
    String? startTime,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/scheduler', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interval': ?interval,
      'name': ?name,
      'on-event': ?onEvent,
      'policy': ?policy,
      'start-date': ?startDate,
      'start-time': ?startTime,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/scheduler/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? interval,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? onEvent,

    /// Allowed: 'api', 'ftp', 'local', 'password', 'policy', …
    String? policy,
    String? startDate,

    /// Allowed: 'startup'
    String? startTime,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/scheduler', itemId, <String, String>{
      'comment': ?comment,
      'disabled': ?disabled,
      'interval': ?interval,
      'name': ?name,
      'numbers': ?numbers,
      'on-event': ?onEvent,
      'policy': ?policy,
      'start-date': ?startDate,
      'start-time': ?startTime,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/scheduler`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/scheduler', itemId);
  }

  /// Calls `POST /system/scheduler/comment` — comment.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/scheduler/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/scheduler/disable` — disable.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/scheduler/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/scheduler/edit` — edit.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'interval', 'name', 'on-event', 'policy', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/scheduler/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/scheduler/enable` — enable.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/scheduler/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/scheduler/export` — export.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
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
      '/system/scheduler/export',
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

  /// Calls `POST /system/scheduler/find` — find.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/scheduler/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/scheduler/print` — print.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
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

    /// Allowed: 'about', 'comment', 'disabled', 'interval', 'name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'disabled', 'interval', 'name', …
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
      '/system/scheduler/print',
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

  /// Calls `POST /system/scheduler/reset` — reset.
  ///
  /// See: [RouterOS Manual — Scheduler](https://help.mikrotik.com/docs/spaces/ROS/pages/40992881/Scheduler)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// time interval
    String? interval,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? onEvent,

    /// Allowed: 'api', 'ftp', 'local', 'password', 'policy', …
    String? policy,
    String? startDate,

    /// Allowed: 'startup'
    String? startTime,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/scheduler/reset',
      params: <String, String>{
        'comment': ?comment,
        'disabled': ?disabled,
        'interval': ?interval,
        'name': ?name,
        'numbers': ?numbers,
        'on-event': ?onEvent,
        'policy': ?policy,
        'start-date': ?startDate,
        'start-time': ?startTime,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/script`.
class SystemScriptEndpoint {
  final MikrotikClient _client;
  const SystemScriptEndpoint(this._client);

  /// Lists all records from `/system/script`.
  ///
  /// Equivalent to `GET /system/script`.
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
    return _client.print('/system/script', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/script/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/script', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/script`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? dontRequirePermissions,

    /// string value
    String? name,

    /// string value
    String? owner,

    /// Allowed: 'ftp', 'password', 'policy', 'read', 'reboot', …
    String? policy,

    /// string value
    String? source,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/script', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'dont-require-permissions': ?dontRequirePermissions,
      'name': ?name,
      'owner': ?owner,
      'policy': ?policy,
      'source': ?source,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/script/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? dontRequirePermissions,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? owner,

    /// Allowed: 'ftp', 'password', 'policy', 'read', 'reboot', …
    String? policy,

    /// string value
    String? source,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/script', itemId, <String, String>{
      'comment': ?comment,
      'dont-require-permissions': ?dontRequirePermissions,
      'name': ?name,
      'numbers': ?numbers,
      'owner': ?owner,
      'policy': ?policy,
      'source': ?source,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/script`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/script', itemId);
  }

  /// Calls `POST /system/script/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/script/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'dont-require-permissions', 'name', 'owner', 'policy', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/script/export` — export.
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
      '/system/script/export',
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

  /// Calls `POST /system/script/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/script/print` — print.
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

    /// Allowed: 'about', 'comment', 'dont-require-permissions', 'invalid', 'last-started', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'dont-require-permissions', 'invalid', 'last-started', …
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
      '/system/script/print',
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

  /// Calls `POST /system/script/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? dontRequirePermissions,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? owner,

    /// Allowed: 'ftp', 'password', 'policy', 'read', 'reboot', …
    String? policy,

    /// string value
    String? source,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/reset',
      params: <String, String>{
        'comment': ?comment,
        'dont-require-permissions': ?dontRequirePermissions,
        'name': ?name,
        'numbers': ?numbers,
        'owner': ?owner,
        'policy': ?policy,
        'source': ?source,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/script/run` — run.
  Future<RosResponse> run({
    String? number,
    String? useScriptPermissions,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/run',
      params: <String, String>{
        'number': ?number,
        'use-script-permissions': ?useScriptPermissions,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/script/environment`.
class SystemScriptEnvironmentEndpoint {
  final MikrotikClient _client;
  const SystemScriptEnvironmentEndpoint(this._client);

  /// Lists all records from `/system/script/environment`.
  ///
  /// Equivalent to `GET /system/script/environment`.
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
      '/system/script/environment',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/system/script/environment/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/system/script/environment',
      itemId,
      proplist: proplist,
    );
  }

  /// Updates the record with [itemId] at `/system/script/environment/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/script/environment', itemId, <String, String>{
      'comment': ?comment,
      'numbers': ?numbers,
      'value': ?value,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/script/environment`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/script/environment', itemId);
  }

  /// Calls `POST /system/script/environment/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/environment/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/script/environment/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'value'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/environment/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/script/environment/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/environment/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/script/environment/print` — print.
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

    /// Allowed: 'about', 'comment', 'name', 'value'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name', 'value'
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
      '/system/script/environment/print',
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

  /// Calls `POST /system/script/environment/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/environment/reset',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        'value': ?value,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/script/job`.
///
/// See: [RouterOS Manual — Scripting](https://help.mikrotik.com/docs/spaces/ROS/pages/47579229/Scripting)
class SystemScriptJobEndpoint {
  final MikrotikClient _client;
  const SystemScriptJobEndpoint(this._client);

  /// Lists all records from `/system/script/job`.
  ///
  /// Equivalent to `GET /system/script/job`.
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
    return _client.print('/system/script/job', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/script/job/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/script/job', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/script/job/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Descriptive comment for the script (string value)
    String? comment,

    /// see documentation
    /// Allowed: ''
    String? numbers,

    /// Local date and time when the script was started
    String? started,

    /// Allowed: 'api-login', 'command', 'login'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/script/job', itemId, <String, String>{
      'comment': ?comment,
      'numbers': ?numbers,
      'started': ?started,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/script/job`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/script/job', itemId);
  }

  /// Calls `POST /system/script/job/comment` — comment.
  ///
  /// See: [RouterOS Manual — Scripting](https://help.mikrotik.com/docs/spaces/ROS/pages/47579229/Scripting)
  Future<RosResponse> comment({
    /// Descriptive comment for the script (string value)
    String? comment,

    /// see documentation
    /// Allowed: ''
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/job/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/script/job/edit` — edit.
  ///
  /// See: [RouterOS Manual — Scripting](https://help.mikrotik.com/docs/spaces/ROS/pages/47579229/Scripting)
  Future<RosResponse> edit({
    /// Allowed: ''
    String? number,

    /// Allowed: 'comment', 'started', 'type'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/job/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/script/job/find` — find.
  ///
  /// See: [RouterOS Manual — Scripting](https://help.mikrotik.com/docs/spaces/ROS/pages/47579229/Scripting)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/job/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/script/job/print` — print.
  ///
  /// See: [RouterOS Manual — Scripting](https://help.mikrotik.com/docs/spaces/ROS/pages/47579229/Scripting)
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
    /// Allowed: ''
    String? from,

    /// Allowed: 'about', 'comment', 'owner', 'parent', 'policy', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'owner', 'parent', 'policy', …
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
      '/system/script/job/print',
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

  /// Calls `POST /system/script/job/reset` — reset.
  ///
  /// See: [RouterOS Manual — Scripting](https://help.mikrotik.com/docs/spaces/ROS/pages/47579229/Scripting)
  Future<RosResponse> reset({
    /// Descriptive comment for the script (string value)
    String? comment,

    /// see documentation
    /// Allowed: ''
    String? numbers,

    /// Local date and time when the script was started
    String? started,

    /// Allowed: 'api-login', 'command', 'login'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/script/job/reset',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        'started': ?started,
        'type': ?type,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/serial-terminal`.
class SystemSerialTerminalEndpoint {
  final MikrotikClient _client;
  const SystemSerialTerminalEndpoint(this._client);
}

/// Typed endpoints for `/system/shell`.
class SystemShellEndpoint {
  final MikrotikClient _client;
  const SystemShellEndpoint(this._client);
}

/// Typed endpoints for `/system/shutdown`.
class SystemShutdownEndpoint {
  final MikrotikClient _client;
  const SystemShutdownEndpoint(this._client);
}

/// Typed endpoints for `/system/ssh`.
///
/// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
class SystemSshEndpoint {
  final MikrotikClient _client;
  const SystemSshEndpoint(this._client);
}

/// Typed endpoints for `/system/ssh-exec`.
///
/// See: [RouterOS Manual — SSH](https://help.mikrotik.com/docs/spaces/ROS/pages/132350014/SSH)
class SystemSshExecEndpoint {
  final MikrotikClient _client;
  const SystemSshExecEndpoint(this._client);
}

/// Typed endpoints for `/system/sup-output`.
class SystemSupOutputEndpoint {
  final MikrotikClient _client;
  const SystemSupOutputEndpoint(this._client);
}

/// Typed endpoints for `/system/telnet`.
class SystemTelnetEndpoint {
  final MikrotikClient _client;
  const SystemTelnetEndpoint(this._client);
}

/// Typed endpoints for `/system/ups`.
///
/// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
class SystemUpsEndpoint {
  final MikrotikClient _client;
  const SystemUpsEndpoint(this._client);

  /// Lists all records from `/system/ups`.
  ///
  /// Equivalent to `GET /system/ups`.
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
    return _client.print('/system/ups', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/ups/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/ups', itemId, proplist: proplist);
  }

  /// Creates a new record at `/system/ups`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// UPS sound alarm setting:delayed - alarm is delayed to the on-battery eventimmediate - alarm immediately after the on-battery eventlow-battery - alarm only when the battery is lownone - do not alarm
    /// Allowed: 'delayed', 'immediate', 'low-battery', 'none'
    String? alarmSetting,

    /// Whether to check UPS capabilities before reading information. Disabling it can fix compatibility issues with some UPS models. (Applies to RouterOS version 6, implemented since v6.17)
    /// Allowed: 'no', 'yes'
    String? checkCapabilities,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Minimal run time remaining. After a 'utility' failure, the router will monitor the runtime-left value. When the value reaches the min-runtime value, the router will go to hibernate mode. never - the router will go to hibernate mode when the "battery low" signal is sent indicating that the battery power is below 10%0s - the router will continue to work as long as the battery is supplying sufficient voltage (time interval)
    /// Allowed: 'never'
    String? minRuntime,

    /// string value
    String? name,

    /// How long to work on batteries. The router waits that amount of time and then goes into hibernate mode until the UPS reports that the 'utility' power is back 0s - the router will go into hibernate mode according to the min-runtime setting. In this case, the router will wait until the UPS reports that the battery power is below 10% (time interval)
    String? offlineTime,

    /// Communication port of the router.
    /// Allowed: 'serial0'
    String? port,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/system/ups', <String, String>{
      'alarm-setting': ?alarmSetting,
      'check-capabilities': ?checkCapabilities,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'min-runtime': ?minRuntime,
      'name': ?name,
      'offline-time': ?offlineTime,
      'port': ?port,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/system/ups/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// UPS sound alarm setting:delayed - alarm is delayed to the on-battery eventimmediate - alarm immediately after the on-battery eventlow-battery - alarm only when the battery is lownone - do not alarm
    /// Allowed: 'delayed', 'immediate', 'low-battery', 'none'
    String? alarmSetting,

    /// Whether to check UPS capabilities before reading information. Disabling it can fix compatibility issues with some UPS models. (Applies to RouterOS version 6, implemented since v6.17)
    /// Allowed: 'no', 'yes'
    String? checkCapabilities,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Minimal run time remaining. After a 'utility' failure, the router will monitor the runtime-left value. When the value reaches the min-runtime value, the router will go to hibernate mode. never - the router will go to hibernate mode when the "battery low" signal is sent indicating that the battery power is below 10%0s - the router will continue to work as long as the battery is supplying sufficient voltage (time interval)
    /// Allowed: 'never'
    String? minRuntime,

    /// string value
    String? name,
    String? numbers,

    /// How long to work on batteries. The router waits that amount of time and then goes into hibernate mode until the UPS reports that the 'utility' power is back 0s - the router will go into hibernate mode according to the min-runtime setting. In this case, the router will wait until the UPS reports that the battery power is below 10% (time interval)
    String? offlineTime,

    /// Communication port of the router.
    /// Allowed: 'serial0'
    String? port,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/ups', itemId, <String, String>{
      'alarm-setting': ?alarmSetting,
      'check-capabilities': ?checkCapabilities,
      'comment': ?comment,
      'disabled': ?disabled,
      'min-runtime': ?minRuntime,
      'name': ?name,
      'numbers': ?numbers,
      'offline-time': ?offlineTime,
      'port': ?port,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/system/ups`.
  Future<void> remove(String itemId) {
    return _client.remove('/system/ups', itemId);
  }

  /// Calls `POST /system/ups/comment` — comment.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ups/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/ups/disable` — disable.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ups/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/ups/edit` — edit.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'alarm-setting', 'check-capabilities', 'comment', 'min-runtime', 'name', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ups/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /system/ups/enable` — enable.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ups/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /system/ups/export` — export.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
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
      '/system/ups/export',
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

  /// Calls `POST /system/ups/find` — find.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ups/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /system/ups/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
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

    /// Allowed: 'battery-charge', 'battery-voltage', 'frequency', 'hid-self-test', 'line-voltage', …
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ups/monitor',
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

  /// Calls `POST /system/ups/print` — print.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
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

    /// Allowed: 'about', 'alarm-setting', 'check-capabilities', 'comment', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'alarm-setting', 'check-capabilities', 'comment', 'disabled', …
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
      '/system/ups/print',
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
        'oid': ?oid,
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

  /// Calls `POST /system/ups/reset` — reset.
  ///
  /// See: [RouterOS Manual — UPS](https://help.mikrotik.com/docs/spaces/ROS/pages/120324130/UPS)
  Future<RosResponse> reset({
    /// UPS sound alarm setting:delayed - alarm is delayed to the on-battery eventimmediate - alarm immediately after the on-battery eventlow-battery - alarm only when the battery is lownone - do not alarm
    /// Allowed: 'delayed', 'immediate', 'low-battery', 'none'
    String? alarmSetting,

    /// Whether to check UPS capabilities before reading information. Disabling it can fix compatibility issues with some UPS models. (Applies to RouterOS version 6, implemented since v6.17)
    /// Allowed: 'no', 'yes'
    String? checkCapabilities,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Minimal run time remaining. After a 'utility' failure, the router will monitor the runtime-left value. When the value reaches the min-runtime value, the router will go to hibernate mode. never - the router will go to hibernate mode when the "battery low" signal is sent indicating that the battery power is below 10%0s - the router will continue to work as long as the battery is supplying sufficient voltage (time interval)
    /// Allowed: 'never'
    String? minRuntime,

    /// string value
    String? name,
    String? numbers,

    /// How long to work on batteries. The router waits that amount of time and then goes into hibernate mode until the UPS reports that the 'utility' power is back 0s - the router will go into hibernate mode according to the min-runtime setting. In this case, the router will wait until the UPS reports that the battery power is below 10% (time interval)
    String? offlineTime,

    /// Communication port of the router.
    /// Allowed: 'serial0'
    String? port,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/ups/reset',
      params: <String, String>{
        'alarm-setting': ?alarmSetting,
        'check-capabilities': ?checkCapabilities,
        'comment': ?comment,
        'disabled': ?disabled,
        'min-runtime': ?minRuntime,
        'name': ?name,
        'numbers': ?numbers,
        'offline-time': ?offlineTime,
        'port': ?port,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/system/ups/beep`.
class SystemUpsBeepEndpoint {
  final MikrotikClient _client;
  const SystemUpsBeepEndpoint(this._client);
}

/// Typed endpoints for `/system/ups/rtc`.
class SystemUpsRtcEndpoint {
  final MikrotikClient _client;
  const SystemUpsRtcEndpoint(this._client);
}

/// Typed endpoints for `/system/ups/self-test`.
class SystemUpsSelfTestEndpoint {
  final MikrotikClient _client;
  const SystemUpsSelfTestEndpoint(this._client);
}

/// Typed endpoints for `/system/watchdog`.
///
/// See: [RouterOS Manual — Watchdog](https://help.mikrotik.com/docs/spaces/ROS/pages/8978694/Watchdog)
class SystemWatchdogEndpoint {
  final MikrotikClient _client;
  const SystemWatchdogEndpoint(this._client);

  /// Lists all records from `/system/watchdog`.
  ///
  /// Equivalent to `GET /system/watchdog`.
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
    return _client.print('/system/watchdog', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/system/watchdog/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/system/watchdog', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/system/watchdog/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// After the support output file is automatically generated, it can be sent by email.
    /// Allowed: 'no', 'yes'
    String? autoSendSupout,

    /// When software failure happens, a file named "autosupout.rif" is generated automatically. The previous "autosupout.rif" file is renamed to "autosupout.old.rif".
    /// Allowed: 'no', 'yes'
    String? automaticSupout,

    /// time interval
    String? pingStartAfterBoot,

    /// Specifies the time interval in which the device will be pinged 6 times (after "no-ping-delay"). (10s..10m    (time interval))
    String? pingTimeout,

    /// The e-mail address to send the support output file from. If not set, the value set in /tool e-mail is used. (string value)
    String? sendEmailFrom,

    /// The e-mail address to send the support output file to. (string value)
    String? sendEmailTo,

    /// SMTP server address to send the support output file through. If not set, the value set in /tool e-mail is used. (A.B.C.D    (IP address))
    String? sendSmtpServer,

    /// The system will reboot, in case 6 sequential pings to the given IP address will fail. If set to none this feature is disabled. By default, the router will reboot every 6 minutes if the watch-address is set and not reachable. (none | A.B.C.D    (IP address))
    String? watchAddress,

    /// Whether to reboot if a system is unresponsive for a minute.
    /// Allowed: 'no', 'yes'
    String? watchdogTimer,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/system/watchdog', itemId, <String, String>{
      'auto-send-supout': ?autoSendSupout,
      'automatic-supout': ?automaticSupout,
      'ping-start-after-boot': ?pingStartAfterBoot,
      'ping-timeout': ?pingTimeout,
      'send-email-from': ?sendEmailFrom,
      'send-email-to': ?sendEmailTo,
      'send-smtp-server': ?sendSmtpServer,
      'watch-address': ?watchAddress,
      'watchdog-timer': ?watchdogTimer,
      ...extra,
    });
  }

  /// Calls `POST /system/watchdog/edit` — edit.
  ///
  /// See: [RouterOS Manual — Watchdog](https://help.mikrotik.com/docs/spaces/ROS/pages/8978694/Watchdog)
  Future<RosResponse> edit({
    /// Allowed: 'auto-send-supout', 'automatic-supout', 'ping-start-after-boot', 'ping-timeout', 'send-email-from', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/watchdog/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /system/watchdog/export` — export.
  ///
  /// See: [RouterOS Manual — Watchdog](https://help.mikrotik.com/docs/spaces/ROS/pages/8978694/Watchdog)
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
      '/system/watchdog/export',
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

  /// Calls `POST /system/watchdog/print` — print.
  ///
  /// See: [RouterOS Manual — Watchdog](https://help.mikrotik.com/docs/spaces/ROS/pages/8978694/Watchdog)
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
      '/system/watchdog/print',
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

  /// Calls `POST /system/watchdog/reset` — reset.
  ///
  /// See: [RouterOS Manual — Watchdog](https://help.mikrotik.com/docs/spaces/ROS/pages/8978694/Watchdog)
  Future<RosResponse> reset({
    /// After the support output file is automatically generated, it can be sent by email.
    /// Allowed: 'no', 'yes'
    String? autoSendSupout,

    /// When software failure happens, a file named "autosupout.rif" is generated automatically. The previous "autosupout.rif" file is renamed to "autosupout.old.rif".
    /// Allowed: 'no', 'yes'
    String? automaticSupout,

    /// time interval
    String? pingStartAfterBoot,

    /// Specifies the time interval in which the device will be pinged 6 times (after "no-ping-delay"). (10s..10m    (time interval))
    String? pingTimeout,

    /// The e-mail address to send the support output file from. If not set, the value set in /tool e-mail is used. (string value)
    String? sendEmailFrom,

    /// The e-mail address to send the support output file to. (string value)
    String? sendEmailTo,

    /// SMTP server address to send the support output file through. If not set, the value set in /tool e-mail is used. (A.B.C.D    (IP address))
    String? sendSmtpServer,

    /// The system will reboot, in case 6 sequential pings to the given IP address will fail. If set to none this feature is disabled. By default, the router will reboot every 6 minutes if the watch-address is set and not reachable. (none | A.B.C.D    (IP address))
    String? watchAddress,

    /// Whether to reboot if a system is unresponsive for a minute.
    /// Allowed: 'no', 'yes'
    String? watchdogTimer,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/system/watchdog/reset',
      params: <String, String>{
        'auto-send-supout': ?autoSendSupout,
        'automatic-supout': ?automaticSupout,
        'ping-start-after-boot': ?pingStartAfterBoot,
        'ping-timeout': ?pingTimeout,
        'send-email-from': ?sendEmailFrom,
        'send-email-to': ?sendEmailTo,
        'send-smtp-server': ?sendSmtpServer,
        'watch-address': ?watchAddress,
        'watchdog-timer': ?watchdogTimer,
        ...extra,
      },
    );
  }
}

/// Typed access to all `/system/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = System(client);
/// ros.system.list();
/// ros.systemCheckDisk.list();
/// ```
class System {
  final MikrotikClient _client;
  System(this._client);

  /// `/system` menu endpoints.
  late final SystemEndpoint system = SystemEndpoint(_client);

  /// `/system/check-disk` menu endpoints.
  late final SystemCheckDiskEndpoint systemCheckDisk = SystemCheckDiskEndpoint(
    _client,
  );

  /// `/system/check-installation` menu endpoints.
  late final SystemCheckInstallationEndpoint systemCheckInstallation =
      SystemCheckInstallationEndpoint(_client);

  /// `/system/clock` menu endpoints.
  late final SystemClockEndpoint systemClock = SystemClockEndpoint(_client);

  /// `/system/clock/manual` menu endpoints.
  late final SystemClockManualEndpoint systemClockManual =
      SystemClockManualEndpoint(_client);

  /// `/system/console` menu endpoints.
  late final SystemConsoleEndpoint systemConsole = SystemConsoleEndpoint(
    _client,
  );

  /// `/system/console/screen` menu endpoints.
  late final SystemConsoleScreenEndpoint systemConsoleScreen =
      SystemConsoleScreenEndpoint(_client);

  /// `/system/default-configuration` menu endpoints.
  late final SystemDefaultConfigurationEndpoint systemDefaultConfiguration =
      SystemDefaultConfigurationEndpoint(_client);

  /// `/system/default-configuration/caps-mode-script` menu endpoints.
  late final SystemDefaultConfigurationCapsModeScriptEndpoint
  systemDefaultConfigurationCapsModeScript =
      SystemDefaultConfigurationCapsModeScriptEndpoint(_client);

  /// `/system/default-configuration/custom-script` menu endpoints.
  late final SystemDefaultConfigurationCustomScriptEndpoint
  systemDefaultConfigurationCustomScript =
      SystemDefaultConfigurationCustomScriptEndpoint(_client);

  /// `/system/default-configuration/script` menu endpoints.
  late final SystemDefaultConfigurationScriptEndpoint
  systemDefaultConfigurationScript = SystemDefaultConfigurationScriptEndpoint(
    _client,
  );

  /// `/system/device-mode` menu endpoints.
  late final SystemDeviceModeEndpoint systemDeviceMode =
      SystemDeviceModeEndpoint(_client);

  /// `/system/gps` menu endpoints.
  late final SystemGpsEndpoint systemGps = SystemGpsEndpoint(_client);

  /// `/system/health` menu endpoints.
  late final SystemHealthEndpoint systemHealth = SystemHealthEndpoint(_client);

  /// `/system/history` menu endpoints.
  late final SystemHistoryEndpoint systemHistory = SystemHistoryEndpoint(
    _client,
  );

  /// `/system/identity` menu endpoints.
  late final SystemIdentityEndpoint systemIdentity = SystemIdentityEndpoint(
    _client,
  );

  /// `/system/leds` menu endpoints.
  late final SystemLedsEndpoint systemLeds = SystemLedsEndpoint(_client);

  /// `/system/leds/settings` menu endpoints.
  late final SystemLedsSettingsEndpoint systemLedsSettings =
      SystemLedsSettingsEndpoint(_client);

  /// `/system/license` menu endpoints.
  late final SystemLicenseEndpoint systemLicense = SystemLicenseEndpoint(
    _client,
  );

  /// `/system/license/generate-new-id` menu endpoints.
  late final SystemLicenseGenerateNewIdEndpoint systemLicenseGenerateNewId =
      SystemLicenseGenerateNewIdEndpoint(_client);

  /// `/system/logging` menu endpoints.
  late final SystemLoggingEndpoint systemLogging = SystemLoggingEndpoint(
    _client,
  );

  /// `/system/logging/action` menu endpoints.
  late final SystemLoggingActionEndpoint systemLoggingAction =
      SystemLoggingActionEndpoint(_client);

  /// `/system/logging/action/clear` menu endpoints.
  late final SystemLoggingActionClearEndpoint systemLoggingActionClear =
      SystemLoggingActionClearEndpoint(_client);

  /// `/system/note` menu endpoints.
  late final SystemNoteEndpoint systemNote = SystemNoteEndpoint(_client);

  /// `/system/ntp` menu endpoints.
  late final SystemNtpEndpoint systemNtp = SystemNtpEndpoint(_client);

  /// `/system/ntp/client` menu endpoints.
  late final SystemNtpClientEndpoint systemNtpClient = SystemNtpClientEndpoint(
    _client,
  );

  /// `/system/ntp/client/reset-freq-drift` menu endpoints.
  late final SystemNtpClientResetFreqDriftEndpoint
  systemNtpClientResetFreqDrift = SystemNtpClientResetFreqDriftEndpoint(
    _client,
  );

  /// `/system/ntp/client/servers` menu endpoints.
  late final SystemNtpClientServersEndpoint systemNtpClientServers =
      SystemNtpClientServersEndpoint(_client);

  /// `/system/ntp/key` menu endpoints.
  late final SystemNtpKeyEndpoint systemNtpKey = SystemNtpKeyEndpoint(_client);

  /// `/system/ntp/monitor-peers` menu endpoints.
  late final SystemNtpMonitorPeersEndpoint systemNtpMonitorPeers =
      SystemNtpMonitorPeersEndpoint(_client);

  /// `/system/ntp/server` menu endpoints.
  late final SystemNtpServerEndpoint systemNtpServer = SystemNtpServerEndpoint(
    _client,
  );

  /// `/system/package` menu endpoints.
  late final SystemPackageEndpoint systemPackage = SystemPackageEndpoint(
    _client,
  );

  /// `/system/package/apply-changes` menu endpoints.
  late final SystemPackageApplyChangesEndpoint systemPackageApplyChanges =
      SystemPackageApplyChangesEndpoint(_client);

  /// `/system/package/downgrade` menu endpoints.
  late final SystemPackageDowngradeEndpoint systemPackageDowngrade =
      SystemPackageDowngradeEndpoint(_client);

  /// `/system/package/local-update` menu endpoints.
  late final SystemPackageLocalUpdateEndpoint systemPackageLocalUpdate =
      SystemPackageLocalUpdateEndpoint(_client);

  /// `/system/package/local-update/download` menu endpoints.
  late final SystemPackageLocalUpdateDownloadEndpoint
  systemPackageLocalUpdateDownload = SystemPackageLocalUpdateDownloadEndpoint(
    _client,
  );

  /// `/system/package/local-update/download-all` menu endpoints.
  late final SystemPackageLocalUpdateDownloadAllEndpoint
  systemPackageLocalUpdateDownloadAll =
      SystemPackageLocalUpdateDownloadAllEndpoint(_client);

  /// `/system/package/local-update/mirror` menu endpoints.
  late final SystemPackageLocalUpdateMirrorEndpoint
  systemPackageLocalUpdateMirror = SystemPackageLocalUpdateMirrorEndpoint(
    _client,
  );

  /// `/system/package/local-update/mirror/force-check` menu endpoints.
  late final SystemPackageLocalUpdateMirrorForceCheckEndpoint
  systemPackageLocalUpdateMirrorForceCheck =
      SystemPackageLocalUpdateMirrorForceCheckEndpoint(_client);

  /// `/system/package/local-update/update-package-source` menu endpoints.
  late final SystemPackageLocalUpdateUpdatePackageSourceEndpoint
  systemPackageLocalUpdateUpdatePackageSource =
      SystemPackageLocalUpdateUpdatePackageSourceEndpoint(_client);

  /// `/system/package/uninstall` menu endpoints.
  late final SystemPackageUninstallEndpoint systemPackageUninstall =
      SystemPackageUninstallEndpoint(_client);

  /// `/system/package/unschedule` menu endpoints.
  late final SystemPackageUnscheduleEndpoint systemPackageUnschedule =
      SystemPackageUnscheduleEndpoint(_client);

  /// `/system/reboot` menu endpoints.
  late final SystemRebootEndpoint systemReboot = SystemRebootEndpoint(_client);

  /// `/system/recursive-print` menu endpoints.
  late final SystemRecursivePrintEndpoint systemRecursivePrint =
      SystemRecursivePrintEndpoint(_client);

  /// `/system/regulatory` menu endpoints.
  late final SystemRegulatoryEndpoint systemRegulatory =
      SystemRegulatoryEndpoint(_client);

  /// `/system/reset-configuration` menu endpoints.
  late final SystemResetConfigurationEndpoint systemResetConfiguration =
      SystemResetConfigurationEndpoint(_client);

  /// `/system/resource` menu endpoints.
  late final SystemResourceEndpoint systemResource = SystemResourceEndpoint(
    _client,
  );

  /// `/system/resource/cpu` menu endpoints.
  late final SystemResourceCpuEndpoint systemResourceCpu =
      SystemResourceCpuEndpoint(_client);

  /// `/system/resource/hardware` menu endpoints.
  late final SystemResourceHardwareEndpoint systemResourceHardware =
      SystemResourceHardwareEndpoint(_client);

  /// `/system/resource/hardware/authorize` menu endpoints.
  late final SystemResourceHardwareAuthorizeEndpoint
  systemResourceHardwareAuthorize = SystemResourceHardwareAuthorizeEndpoint(
    _client,
  );

  /// `/system/resource/hardware/usb-power-reset` menu endpoints.
  late final SystemResourceHardwareUsbPowerResetEndpoint
  systemResourceHardwareUsbPowerReset =
      SystemResourceHardwareUsbPowerResetEndpoint(_client);

  /// `/system/resource/hardware/usb-settings` menu endpoints.
  late final SystemResourceHardwareUsbSettingsEndpoint
  systemResourceHardwareUsbSettings = SystemResourceHardwareUsbSettingsEndpoint(
    _client,
  );

  /// `/system/resource/irq` menu endpoints.
  late final SystemResourceIrqEndpoint systemResourceIrq =
      SystemResourceIrqEndpoint(_client);

  /// `/system/rtrace` menu endpoints.
  late final SystemRtraceEndpoint systemRtrace = SystemRtraceEndpoint(_client);

  /// `/system/scheduler` menu endpoints.
  late final SystemSchedulerEndpoint systemScheduler = SystemSchedulerEndpoint(
    _client,
  );

  /// `/system/script` menu endpoints.
  late final SystemScriptEndpoint systemScript = SystemScriptEndpoint(_client);

  /// `/system/script/environment` menu endpoints.
  late final SystemScriptEnvironmentEndpoint systemScriptEnvironment =
      SystemScriptEnvironmentEndpoint(_client);

  /// `/system/script/job` menu endpoints.
  late final SystemScriptJobEndpoint systemScriptJob = SystemScriptJobEndpoint(
    _client,
  );

  /// `/system/serial-terminal` menu endpoints.
  late final SystemSerialTerminalEndpoint systemSerialTerminal =
      SystemSerialTerminalEndpoint(_client);

  /// `/system/shell` menu endpoints.
  late final SystemShellEndpoint systemShell = SystemShellEndpoint(_client);

  /// `/system/shutdown` menu endpoints.
  late final SystemShutdownEndpoint systemShutdown = SystemShutdownEndpoint(
    _client,
  );

  /// `/system/ssh` menu endpoints.
  late final SystemSshEndpoint systemSsh = SystemSshEndpoint(_client);

  /// `/system/ssh-exec` menu endpoints.
  late final SystemSshExecEndpoint systemSshExec = SystemSshExecEndpoint(
    _client,
  );

  /// `/system/sup-output` menu endpoints.
  late final SystemSupOutputEndpoint systemSupOutput = SystemSupOutputEndpoint(
    _client,
  );

  /// `/system/telnet` menu endpoints.
  late final SystemTelnetEndpoint systemTelnet = SystemTelnetEndpoint(_client);

  /// `/system/ups` menu endpoints.
  late final SystemUpsEndpoint systemUps = SystemUpsEndpoint(_client);

  /// `/system/ups/beep` menu endpoints.
  late final SystemUpsBeepEndpoint systemUpsBeep = SystemUpsBeepEndpoint(
    _client,
  );

  /// `/system/ups/rtc` menu endpoints.
  late final SystemUpsRtcEndpoint systemUpsRtc = SystemUpsRtcEndpoint(_client);

  /// `/system/ups/self-test` menu endpoints.
  late final SystemUpsSelfTestEndpoint systemUpsSelfTest =
      SystemUpsSelfTestEndpoint(_client);

  /// `/system/watchdog` menu endpoints.
  late final SystemWatchdogEndpoint systemWatchdog = SystemWatchdogEndpoint(
    _client,
  );
}
