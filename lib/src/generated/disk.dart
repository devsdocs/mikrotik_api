/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : disk
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/disk`.
///
/// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
class DiskEndpoint {
  final MikrotikClient _client;
  const DiskEndpoint(this._client);

  /// Lists all records from `/disk`.
  ///
  /// Equivalent to `GET /disk`.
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
    return _client.print('/disk', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/disk/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/disk', itemId, proplist: proplist);
  }

  /// Creates a new record at `/disk`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? compress,
    String? copyFrom,

    /// Allowed: 'none'
    String? cryptedBackend,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? encryptionKey,
    String? fileOffset,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? filePath,

    /// Allowed: 'auto'
    String? fileSize,

    /// A.B.C.D    (IP address)
    String? iscsiAddress,

    /// Allowed: 'no', 'yes'
    String? iscsiExport,

    /// string value
    String? iscsiIqn,
    String? iscsiPort,

    /// string value
    String? iscsiServerIqn,
    String? iscsiServerPort,

    /// Allowed: 'ether1', 'lo', 'none'
    String? mediaInterface,

    /// Allowed: 'no', 'yes'
    String? mediaSharing,

    /// Allowed: 'no', 'yes'
    String? mountFilesystem,

    /// Sets the mounting point for the file system. It is possible to set the mount point as the following parameters based on the disk:[slot] (default) - sets the mount point as the slot name.[model] - sets the mount point as the device's model name.[serial] - sets the mount point as the device serial[fw-version] - sets the mount point as the device's firmware version.[fs-label] - sets the mount point as the device's file system label.[fs-uuid] - sets the mount point as the device's UUID[fs] - sets the mount point as the device's file system /disk set nvme1 mount-point-template="[model]" Additionally, it is possible to combine multiple variables to create a single mount point: /disk set nvme1 mount-point-template="[model]-[fs]" (string value)
    String? mountPointTemplate,

    /// Sets the mounted disk in read only mode when set to yes.
    /// Allowed: 'no', 'yes'
    String? mountReadOnly,

    /// A.B.C.D    (IP address)
    String? nfsAddress,

    /// string value
    String? nfsShare,

    /// Allowed: 'no', 'yes'
    String? nfsSharing,

    /// A.B.C.D    (IP address)
    String? nvmeTcpAddress,

    /// Allowed: 'no', 'yes'
    String? nvmeTcpExport,

    /// string value
    String? nvmeTcpHostName,

    /// string value
    String? nvmeTcpNqn,

    /// string value
    String? nvmeTcpPassword,
    String? nvmeTcpPort,

    /// string value
    String? nvmeTcpServerAllowHostName,

    /// string value
    String? nvmeTcpServerNqn,

    /// string value
    String? nvmeTcpServerPassword,
    String? nvmeTcpServerPort,

    /// Allowed: ''
    String? parent,
    String? partitionNumber,

    /// Allowed: 'auto'
    String? partitionOffset,
    String? partitionSize,

    /// Allowed: '128K', '1M', '256K', '2M', '4M', …
    String? raidChunkSize,
    String? raidDeviceCount,

    /// Allowed: 'none'
    String? raidMaster,

    /// Allowed: 'none'
    String? raidMaxComponentSize,

    /// Allowed: 'no', 'yes'
    String? raidMemberFailed,

    /// Allowed: 'spare'
    String? raidRole,

    /// Allowed: '0', '1', '4', '5', '6', …
    String? raidType,
    String? ramdiskSize,

    /// string value
    String? selfEncryptionPassword,

    /// string value
    String? slot,

    /// A.B.C.D    (IP address)
    String? smbAddress,

    /// Allowed: 'no', 'yes'
    String? smbEncryption,

    /// string value
    String? smbPassword,

    /// Allowed: 'no', 'yes'
    String? smbServerEncryption,

    /// string value
    String? smbServerPassword,

    /// Allowed: 'guest'
    String? smbServerUser,

    /// string value
    String? smbShare,

    /// Allowed: 'no', 'yes'
    String? smbSharing,

    /// string value
    String? smbUser,

    /// string value
    String? sshfsAddress,

    /// string value
    String? sshfsPassword,

    /// string value
    String? sshfsPath,
    String? sshfsPort,

    /// string value
    String? sshfsUser,

    /// Allowed: 'no', 'yes'
    String? swap,
    String? tmpfsMaxSize,

    /// Allowed: 'crypted', 'file', 'hardware', 'iscsi', 'nfs', …
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/disk', <String, String>{
      'comment': ?comment,
      'compress': ?compress,
      'copy-from': ?copyFrom,
      'crypted-backend': ?cryptedBackend,
      'disabled': ?disabled,
      'encryption-key': ?encryptionKey,
      'file-offset': ?fileOffset,
      'file-path': ?filePath,
      'file-size': ?fileSize,
      'iscsi-address': ?iscsiAddress,
      'iscsi-export': ?iscsiExport,
      'iscsi-iqn': ?iscsiIqn,
      'iscsi-port': ?iscsiPort,
      'iscsi-server-iqn': ?iscsiServerIqn,
      'iscsi-server-port': ?iscsiServerPort,
      'media-interface': ?mediaInterface,
      'media-sharing': ?mediaSharing,
      'mount-filesystem': ?mountFilesystem,
      'mount-point-template': ?mountPointTemplate,
      'mount-read-only': ?mountReadOnly,
      'nfs-address': ?nfsAddress,
      'nfs-share': ?nfsShare,
      'nfs-sharing': ?nfsSharing,
      'nvme-tcp-address': ?nvmeTcpAddress,
      'nvme-tcp-export': ?nvmeTcpExport,
      'nvme-tcp-host-name': ?nvmeTcpHostName,
      'nvme-tcp-nqn': ?nvmeTcpNqn,
      'nvme-tcp-password': ?nvmeTcpPassword,
      'nvme-tcp-port': ?nvmeTcpPort,
      'nvme-tcp-server-allow-host-name': ?nvmeTcpServerAllowHostName,
      'nvme-tcp-server-nqn': ?nvmeTcpServerNqn,
      'nvme-tcp-server-password': ?nvmeTcpServerPassword,
      'nvme-tcp-server-port': ?nvmeTcpServerPort,
      'parent': ?parent,
      'partition-number': ?partitionNumber,
      'partition-offset': ?partitionOffset,
      'partition-size': ?partitionSize,
      'raid-chunk-size': ?raidChunkSize,
      'raid-device-count': ?raidDeviceCount,
      'raid-master': ?raidMaster,
      'raid-max-component-size': ?raidMaxComponentSize,
      'raid-member-failed': ?raidMemberFailed,
      'raid-role': ?raidRole,
      'raid-type': ?raidType,
      'ramdisk-size': ?ramdiskSize,
      'self-encryption-password': ?selfEncryptionPassword,
      'slot': ?slot,
      'smb-address': ?smbAddress,
      'smb-encryption': ?smbEncryption,
      'smb-password': ?smbPassword,
      'smb-server-encryption': ?smbServerEncryption,
      'smb-server-password': ?smbServerPassword,
      'smb-server-user': ?smbServerUser,
      'smb-share': ?smbShare,
      'smb-sharing': ?smbSharing,
      'smb-user': ?smbUser,
      'sshfs-address': ?sshfsAddress,
      'sshfs-password': ?sshfsPassword,
      'sshfs-path': ?sshfsPath,
      'sshfs-port': ?sshfsPort,
      'sshfs-user': ?sshfsUser,
      'swap': ?swap,
      'tmpfs-max-size': ?tmpfsMaxSize,
      'type': ?type,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/disk/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? compress,

    /// Allowed: 'none'
    String? cryptedBackend,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? encryptionKey,
    String? fileOffset,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? filePath,

    /// Allowed: 'auto'
    String? fileSize,

    /// A.B.C.D    (IP address)
    String? iscsiAddress,

    /// Allowed: 'no', 'yes'
    String? iscsiExport,

    /// string value
    String? iscsiIqn,
    String? iscsiPort,

    /// string value
    String? iscsiServerIqn,
    String? iscsiServerPort,

    /// Allowed: 'ether1', 'lo', 'none'
    String? mediaInterface,

    /// Allowed: 'no', 'yes'
    String? mediaSharing,

    /// Allowed: 'no', 'yes'
    String? mountFilesystem,

    /// Sets the mounting point for the file system. It is possible to set the mount point as the following parameters based on the disk:[slot] (default) - sets the mount point as the slot name.[model] - sets the mount point as the device's model name.[serial] - sets the mount point as the device serial[fw-version] - sets the mount point as the device's firmware version.[fs-label] - sets the mount point as the device's file system label.[fs-uuid] - sets the mount point as the device's UUID[fs] - sets the mount point as the device's file system /disk set nvme1 mount-point-template="[model]" Additionally, it is possible to combine multiple variables to create a single mount point: /disk set nvme1 mount-point-template="[model]-[fs]" (string value)
    String? mountPointTemplate,

    /// Sets the mounted disk in read only mode when set to yes.
    /// Allowed: 'no', 'yes'
    String? mountReadOnly,

    /// A.B.C.D    (IP address)
    String? nfsAddress,

    /// string value
    String? nfsShare,

    /// Allowed: 'no', 'yes'
    String? nfsSharing,
    String? numbers,

    /// A.B.C.D    (IP address)
    String? nvmeTcpAddress,

    /// Allowed: 'no', 'yes'
    String? nvmeTcpExport,

    /// string value
    String? nvmeTcpHostName,

    /// string value
    String? nvmeTcpNqn,

    /// string value
    String? nvmeTcpPassword,
    String? nvmeTcpPort,

    /// string value
    String? nvmeTcpServerAllowHostName,

    /// string value
    String? nvmeTcpServerNqn,

    /// string value
    String? nvmeTcpServerPassword,
    String? nvmeTcpServerPort,

    /// Allowed: ''
    String? parent,
    String? partitionNumber,

    /// Allowed: 'auto'
    String? partitionOffset,
    String? partitionSize,

    /// Allowed: '128K', '1M', '256K', '2M', '4M', …
    String? raidChunkSize,
    String? raidDeviceCount,

    /// Allowed: 'none'
    String? raidMaster,

    /// Allowed: 'none'
    String? raidMaxComponentSize,

    /// Allowed: 'no', 'yes'
    String? raidMemberFailed,

    /// Allowed: 'spare'
    String? raidRole,

    /// Allowed: '0', '1', '4', '5', '6', …
    String? raidType,
    String? ramdiskSize,

    /// string value
    String? selfEncryptionPassword,

    /// string value
    String? slot,

    /// A.B.C.D    (IP address)
    String? smbAddress,

    /// Allowed: 'no', 'yes'
    String? smbEncryption,

    /// string value
    String? smbPassword,

    /// Allowed: 'no', 'yes'
    String? smbServerEncryption,

    /// string value
    String? smbServerPassword,

    /// Allowed: 'guest'
    String? smbServerUser,

    /// string value
    String? smbShare,

    /// Allowed: 'no', 'yes'
    String? smbSharing,

    /// string value
    String? smbUser,

    /// string value
    String? sshfsAddress,

    /// string value
    String? sshfsPassword,

    /// string value
    String? sshfsPath,
    String? sshfsPort,

    /// string value
    String? sshfsUser,

    /// Allowed: 'no', 'yes'
    String? swap,
    String? tmpfsMaxSize,

    /// Allowed: 'crypted', 'file', 'hardware', 'iscsi', 'nfs', …
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/disk', itemId, <String, String>{
      'comment': ?comment,
      'compress': ?compress,
      'crypted-backend': ?cryptedBackend,
      'disabled': ?disabled,
      'encryption-key': ?encryptionKey,
      'file-offset': ?fileOffset,
      'file-path': ?filePath,
      'file-size': ?fileSize,
      'iscsi-address': ?iscsiAddress,
      'iscsi-export': ?iscsiExport,
      'iscsi-iqn': ?iscsiIqn,
      'iscsi-port': ?iscsiPort,
      'iscsi-server-iqn': ?iscsiServerIqn,
      'iscsi-server-port': ?iscsiServerPort,
      'media-interface': ?mediaInterface,
      'media-sharing': ?mediaSharing,
      'mount-filesystem': ?mountFilesystem,
      'mount-point-template': ?mountPointTemplate,
      'mount-read-only': ?mountReadOnly,
      'nfs-address': ?nfsAddress,
      'nfs-share': ?nfsShare,
      'nfs-sharing': ?nfsSharing,
      'numbers': ?numbers,
      'nvme-tcp-address': ?nvmeTcpAddress,
      'nvme-tcp-export': ?nvmeTcpExport,
      'nvme-tcp-host-name': ?nvmeTcpHostName,
      'nvme-tcp-nqn': ?nvmeTcpNqn,
      'nvme-tcp-password': ?nvmeTcpPassword,
      'nvme-tcp-port': ?nvmeTcpPort,
      'nvme-tcp-server-allow-host-name': ?nvmeTcpServerAllowHostName,
      'nvme-tcp-server-nqn': ?nvmeTcpServerNqn,
      'nvme-tcp-server-password': ?nvmeTcpServerPassword,
      'nvme-tcp-server-port': ?nvmeTcpServerPort,
      'parent': ?parent,
      'partition-number': ?partitionNumber,
      'partition-offset': ?partitionOffset,
      'partition-size': ?partitionSize,
      'raid-chunk-size': ?raidChunkSize,
      'raid-device-count': ?raidDeviceCount,
      'raid-master': ?raidMaster,
      'raid-max-component-size': ?raidMaxComponentSize,
      'raid-member-failed': ?raidMemberFailed,
      'raid-role': ?raidRole,
      'raid-type': ?raidType,
      'ramdisk-size': ?ramdiskSize,
      'self-encryption-password': ?selfEncryptionPassword,
      'slot': ?slot,
      'smb-address': ?smbAddress,
      'smb-encryption': ?smbEncryption,
      'smb-password': ?smbPassword,
      'smb-server-encryption': ?smbServerEncryption,
      'smb-server-password': ?smbServerPassword,
      'smb-server-user': ?smbServerUser,
      'smb-share': ?smbShare,
      'smb-sharing': ?smbSharing,
      'smb-user': ?smbUser,
      'sshfs-address': ?sshfsAddress,
      'sshfs-password': ?sshfsPassword,
      'sshfs-path': ?sshfsPath,
      'sshfs-port': ?sshfsPort,
      'sshfs-user': ?sshfsUser,
      'swap': ?swap,
      'tmpfs-max-size': ?tmpfsMaxSize,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/disk`.
  Future<void> remove(String itemId) {
    return _client.remove('/disk', itemId);
  }

  /// Calls `POST /disk/check` — check.
  Future<RosResponse> check({
    String? asValue,

    /// time interval
    String? duration,

    /// 00:00:00.020..00:00:30    (time interval)
    String? freezeFrameInterval,
    String? numbers,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/check',
      params: <String, String>{
        'as-value': ?asValue,
        'duration': ?duration,
        'freeze-frame-interval': ?freezeFrameInterval,
        'numbers': ?numbers,
        'without-paging': ?withoutPaging,
        ...extra,
      },
    );
  }

  /// Calls `POST /disk/comment` — comment.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /disk/disable` — disable.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /disk/edit` — edit.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'compress', 'crypted-backend', 'encryption-key', 'file-offset', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /disk/enable` — enable.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /disk/export` — export.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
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
      '/disk/export',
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

  /// Calls `POST /disk/find` — find.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /disk/print` — print.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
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

    /// Allowed: 'about', 'acquired', 'active-time', 'available-spare', 'available-spare-threshold', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,
    String? oid,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'acquired', 'active-time', 'available-spare', 'available-spare-threshold', …
    String? proplist,
    String? showIds,
    String? showSensitive,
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
      '/disk/print',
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
        'show-sensitive': ?showSensitive,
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

  /// Calls `POST /disk/reset` — reset.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? compress,

    /// Allowed: 'none'
    String? cryptedBackend,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? encryptionKey,
    String? fileOffset,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? filePath,

    /// Allowed: 'auto'
    String? fileSize,

    /// A.B.C.D    (IP address)
    String? iscsiAddress,

    /// Allowed: 'no', 'yes'
    String? iscsiExport,

    /// string value
    String? iscsiIqn,
    String? iscsiPort,

    /// string value
    String? iscsiServerIqn,
    String? iscsiServerPort,

    /// Allowed: 'ether1', 'lo', 'none'
    String? mediaInterface,

    /// Allowed: 'no', 'yes'
    String? mediaSharing,

    /// Allowed: 'no', 'yes'
    String? mountFilesystem,

    /// Sets the mounting point for the file system. It is possible to set the mount point as the following parameters based on the disk:[slot] (default) - sets the mount point as the slot name.[model] - sets the mount point as the device's model name.[serial] - sets the mount point as the device serial[fw-version] - sets the mount point as the device's firmware version.[fs-label] - sets the mount point as the device's file system label.[fs-uuid] - sets the mount point as the device's UUID[fs] - sets the mount point as the device's file system /disk set nvme1 mount-point-template="[model]" Additionally, it is possible to combine multiple variables to create a single mount point: /disk set nvme1 mount-point-template="[model]-[fs]" (string value)
    String? mountPointTemplate,

    /// Sets the mounted disk in read only mode when set to yes.
    /// Allowed: 'no', 'yes'
    String? mountReadOnly,

    /// A.B.C.D    (IP address)
    String? nfsAddress,

    /// string value
    String? nfsShare,

    /// Allowed: 'no', 'yes'
    String? nfsSharing,
    String? numbers,

    /// A.B.C.D    (IP address)
    String? nvmeTcpAddress,

    /// Allowed: 'no', 'yes'
    String? nvmeTcpExport,

    /// string value
    String? nvmeTcpHostName,

    /// string value
    String? nvmeTcpNqn,

    /// string value
    String? nvmeTcpPassword,
    String? nvmeTcpPort,

    /// string value
    String? nvmeTcpServerAllowHostName,

    /// string value
    String? nvmeTcpServerNqn,

    /// string value
    String? nvmeTcpServerPassword,
    String? nvmeTcpServerPort,

    /// Allowed: ''
    String? parent,
    String? partitionNumber,

    /// Allowed: 'auto'
    String? partitionOffset,
    String? partitionSize,

    /// Allowed: '128K', '1M', '256K', '2M', '4M', …
    String? raidChunkSize,
    String? raidDeviceCount,

    /// Allowed: 'none'
    String? raidMaster,

    /// Allowed: 'none'
    String? raidMaxComponentSize,

    /// Allowed: 'no', 'yes'
    String? raidMemberFailed,

    /// Allowed: 'spare'
    String? raidRole,

    /// Allowed: '0', '1', '4', '5', '6', …
    String? raidType,
    String? ramdiskSize,

    /// string value
    String? selfEncryptionPassword,

    /// string value
    String? slot,

    /// A.B.C.D    (IP address)
    String? smbAddress,

    /// Allowed: 'no', 'yes'
    String? smbEncryption,

    /// string value
    String? smbPassword,

    /// Allowed: 'no', 'yes'
    String? smbServerEncryption,

    /// string value
    String? smbServerPassword,

    /// Allowed: 'guest'
    String? smbServerUser,

    /// string value
    String? smbShare,

    /// Allowed: 'no', 'yes'
    String? smbSharing,

    /// string value
    String? smbUser,

    /// string value
    String? sshfsAddress,

    /// string value
    String? sshfsPassword,

    /// string value
    String? sshfsPath,
    String? sshfsPort,

    /// string value
    String? sshfsUser,

    /// Allowed: 'no', 'yes'
    String? swap,
    String? tmpfsMaxSize,

    /// Allowed: 'crypted', 'file', 'hardware', 'iscsi', 'nfs', …
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/reset',
      params: <String, String>{
        'comment': ?comment,
        'compress': ?compress,
        'crypted-backend': ?cryptedBackend,
        'disabled': ?disabled,
        'encryption-key': ?encryptionKey,
        'file-offset': ?fileOffset,
        'file-path': ?filePath,
        'file-size': ?fileSize,
        'iscsi-address': ?iscsiAddress,
        'iscsi-export': ?iscsiExport,
        'iscsi-iqn': ?iscsiIqn,
        'iscsi-port': ?iscsiPort,
        'iscsi-server-iqn': ?iscsiServerIqn,
        'iscsi-server-port': ?iscsiServerPort,
        'media-interface': ?mediaInterface,
        'media-sharing': ?mediaSharing,
        'mount-filesystem': ?mountFilesystem,
        'mount-point-template': ?mountPointTemplate,
        'mount-read-only': ?mountReadOnly,
        'nfs-address': ?nfsAddress,
        'nfs-share': ?nfsShare,
        'nfs-sharing': ?nfsSharing,
        'numbers': ?numbers,
        'nvme-tcp-address': ?nvmeTcpAddress,
        'nvme-tcp-export': ?nvmeTcpExport,
        'nvme-tcp-host-name': ?nvmeTcpHostName,
        'nvme-tcp-nqn': ?nvmeTcpNqn,
        'nvme-tcp-password': ?nvmeTcpPassword,
        'nvme-tcp-port': ?nvmeTcpPort,
        'nvme-tcp-server-allow-host-name': ?nvmeTcpServerAllowHostName,
        'nvme-tcp-server-nqn': ?nvmeTcpServerNqn,
        'nvme-tcp-server-password': ?nvmeTcpServerPassword,
        'nvme-tcp-server-port': ?nvmeTcpServerPort,
        'parent': ?parent,
        'partition-number': ?partitionNumber,
        'partition-offset': ?partitionOffset,
        'partition-size': ?partitionSize,
        'raid-chunk-size': ?raidChunkSize,
        'raid-device-count': ?raidDeviceCount,
        'raid-master': ?raidMaster,
        'raid-max-component-size': ?raidMaxComponentSize,
        'raid-member-failed': ?raidMemberFailed,
        'raid-role': ?raidRole,
        'raid-type': ?raidType,
        'ramdisk-size': ?ramdiskSize,
        'self-encryption-password': ?selfEncryptionPassword,
        'slot': ?slot,
        'smb-address': ?smbAddress,
        'smb-encryption': ?smbEncryption,
        'smb-password': ?smbPassword,
        'smb-server-encryption': ?smbServerEncryption,
        'smb-server-password': ?smbServerPassword,
        'smb-server-user': ?smbServerUser,
        'smb-share': ?smbShare,
        'smb-sharing': ?smbSharing,
        'smb-user': ?smbUser,
        'sshfs-address': ?sshfsAddress,
        'sshfs-password': ?sshfsPassword,
        'sshfs-path': ?sshfsPath,
        'sshfs-port': ?sshfsPort,
        'sshfs-user': ?sshfsUser,
        'swap': ?swap,
        'tmpfs-max-size': ?tmpfsMaxSize,
        'type': ?type,
        ...extra,
      },
    );
  }

  /// Calls `POST /disk/scan` — scan.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> scan({
    String? asValue,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/scan',
      params: <String, String>{'as-value': ?asValue, ...extra},
    );
  }

  /// Calls `POST /disk/unset` — unset.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'mount-point-template', 'self-encryption-password'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/disk/blink`.
class DiskBlinkEndpoint {
  final MikrotikClient _client;
  const DiskBlinkEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem`.
///
/// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
class DiskBtrfsFilesystemEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemEndpoint(this._client);

  /// Lists all records from `/disk/btrfs/filesystem`.
  ///
  /// Equivalent to `GET /disk/btrfs/filesystem`.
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
      '/disk/btrfs/filesystem',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/disk/btrfs/filesystem/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/disk/btrfs/filesystem', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/disk/btrfs/filesystem/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? defaultSubvolume,

    /// string value
    String? label,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/disk/btrfs/filesystem', itemId, <String, String>{
      'default-subvolume': ?defaultSubvolume,
      'label': ?label,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Calls `POST /disk/btrfs/filesystem/edit` — edit.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'default-subvolume', 'label'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/filesystem/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /disk/btrfs/filesystem/find` — find.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/filesystem/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /disk/btrfs/filesystem/print` — print.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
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

    /// Allowed: 'about', 'balance-status', 'balancing', 'corruption-errors', 'default-subvolume', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'balance-status', 'balancing', 'corruption-errors', 'default-subvolume', …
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
      '/disk/btrfs/filesystem/print',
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

  /// Calls `POST /disk/btrfs/filesystem/reset` — reset.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> reset({
    String? defaultSubvolume,

    /// string value
    String? label,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/filesystem/reset',
      params: <String, String>{
        'default-subvolume': ?defaultSubvolume,
        'label': ?label,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/disk/btrfs/filesystem/add-device`.
class DiskBtrfsFilesystemAddDeviceEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemAddDeviceEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/balance-cancel`.
class DiskBtrfsFilesystemBalanceCancelEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemBalanceCancelEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/balance-start`.
class DiskBtrfsFilesystemBalanceStartEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemBalanceStartEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/remove-device`.
class DiskBtrfsFilesystemRemoveDeviceEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemRemoveDeviceEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/replace-cancel`.
class DiskBtrfsFilesystemReplaceCancelEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemReplaceCancelEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/replace-device`.
class DiskBtrfsFilesystemReplaceDeviceEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemReplaceDeviceEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/reset-counters`.
///
/// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
class DiskBtrfsFilesystemResetCountersEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/scrub-cancel`.
class DiskBtrfsFilesystemScrubCancelEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemScrubCancelEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/filesystem/scrub-start`.
class DiskBtrfsFilesystemScrubStartEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsFilesystemScrubStartEndpoint(this._client);
}

/// Typed endpoints for `/disk/btrfs/subvolume`.
///
/// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
class DiskBtrfsSubvolumeEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsSubvolumeEndpoint(this._client);

  /// Lists all records from `/disk/btrfs/subvolume`.
  ///
  /// Equivalent to `GET /disk/btrfs/subvolume`.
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
      '/disk/btrfs/subvolume',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/disk/btrfs/subvolume/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/disk/btrfs/subvolume', itemId, proplist: proplist);
  }

  /// Creates a new record at `/disk/btrfs/subvolume`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,
    String? fs,

    /// Allowed: 'no', 'yes'
    String? mount,

    /// string value
    String? mountpoint,

    /// string value
    String? name,
    String? parent,

    /// Allowed: 'no', 'yes'
    String? readOnly,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/disk/btrfs/subvolume', <String, String>{
      'copy-from': ?copyFrom,
      'fs': ?fs,
      'mount': ?mount,
      'mountpoint': ?mountpoint,
      'name': ?name,
      'parent': ?parent,
      'read-only': ?readOnly,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/disk/btrfs/subvolume/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? fs,

    /// Allowed: 'no', 'yes'
    String? mount,

    /// string value
    String? mountpoint,

    /// string value
    String? name,
    String? numbers,
    String? parent,

    /// Allowed: 'no', 'yes'
    String? readOnly,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/disk/btrfs/subvolume', itemId, <String, String>{
      'fs': ?fs,
      'mount': ?mount,
      'mountpoint': ?mountpoint,
      'name': ?name,
      'numbers': ?numbers,
      'parent': ?parent,
      'read-only': ?readOnly,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/disk/btrfs/subvolume`.
  Future<void> remove(String itemId) {
    return _client.remove('/disk/btrfs/subvolume', itemId);
  }

  /// Calls `POST /disk/btrfs/subvolume/edit` — edit.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'fs', 'mount', 'mountpoint', 'name', 'parent', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/subvolume/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /disk/btrfs/subvolume/find` — find.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/subvolume/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /disk/btrfs/subvolume/print` — print.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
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

    /// Allowed: 'about', 'creation-time', 'dead', 'default', 'fs', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'creation-time', 'dead', 'default', 'fs', …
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
      '/disk/btrfs/subvolume/print',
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

  /// Calls `POST /disk/btrfs/subvolume/reset` — reset.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> reset({
    String? fs,

    /// Allowed: 'no', 'yes'
    String? mount,

    /// string value
    String? mountpoint,

    /// string value
    String? name,
    String? numbers,
    String? parent,

    /// Allowed: 'no', 'yes'
    String? readOnly,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/subvolume/reset',
      params: <String, String>{
        'fs': ?fs,
        'mount': ?mount,
        'mountpoint': ?mountpoint,
        'name': ?name,
        'numbers': ?numbers,
        'parent': ?parent,
        'read-only': ?readOnly,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/disk/btrfs/transfer`.
///
/// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
class DiskBtrfsTransferEndpoint {
  final MikrotikClient _client;
  const DiskBtrfsTransferEndpoint(this._client);

  /// Lists all records from `/disk/btrfs/transfer`.
  ///
  /// Equivalent to `GET /disk/btrfs/transfer`.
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
    return _client.print('/disk/btrfs/transfer', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/disk/btrfs/transfer/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/disk/btrfs/transfer', itemId, proplist: proplist);
  }

  /// Creates a new record at `/disk/btrfs/transfer`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? copyFrom,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? fs,
    String? sendParent,
    String? sendSubvolumes,

    /// string value
    String? sshAddress,
    String? sshPort,

    /// string value
    String? sshReceiveMount,

    /// string value
    String? sshUser,

    /// Allowed: 'receive', 'send'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/disk/btrfs/transfer', <String, String>{
      'copy-from': ?copyFrom,
      'file': ?file,
      'fs': ?fs,
      'send-parent': ?sendParent,
      'send-subvolumes': ?sendSubvolumes,
      'ssh-address': ?sshAddress,
      'ssh-port': ?sshPort,
      'ssh-receive-mount': ?sshReceiveMount,
      'ssh-user': ?sshUser,
      'type': ?type,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/disk/btrfs/transfer`.
  Future<void> remove(String itemId) {
    return _client.remove('/disk/btrfs/transfer', itemId);
  }

  /// Calls `POST /disk/btrfs/transfer/find` — find.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/transfer/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /disk/btrfs/transfer/print` — print.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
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

    /// Allowed: 'about', 'bytes', 'file', 'fs', 'send-parent', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'bytes', 'file', 'fs', 'send-parent', …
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
      '/disk/btrfs/transfer/print',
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

  /// Calls `POST /disk/btrfs/transfer/reset` — reset.
  ///
  /// See: [RouterOS Manual — Btrfs](https://help.mikrotik.com/docs/spaces/ROS/pages/295239711/Btrfs)
  Future<RosResponse> reset({
    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? fs,
    String? numbers,
    String? sendParent,
    String? sendSubvolumes,

    /// string value
    String? sshAddress,
    String? sshPort,

    /// string value
    String? sshReceiveMount,

    /// string value
    String? sshUser,

    /// Allowed: 'receive', 'send'
    String? type,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/btrfs/transfer/reset',
      params: <String, String>{
        'file': ?file,
        'fs': ?fs,
        'numbers': ?numbers,
        'send-parent': ?sendParent,
        'send-subvolumes': ?sendSubvolumes,
        'ssh-address': ?sshAddress,
        'ssh-port': ?sshPort,
        'ssh-receive-mount': ?sshReceiveMount,
        'ssh-user': ?sshUser,
        'type': ?type,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/disk/copy`.
class DiskCopyEndpoint {
  final MikrotikClient _client;
  const DiskCopyEndpoint(this._client);
}

/// Typed endpoints for `/disk/eject`.
class DiskEjectEndpoint {
  final MikrotikClient _client;
  const DiskEjectEndpoint(this._client);
}

/// Typed endpoints for `/disk/format`.
class DiskFormatEndpoint {
  final MikrotikClient _client;
  const DiskFormatEndpoint(this._client);
}

/// Typed endpoints for `/disk/monitor-traffic`.
class DiskMonitorTrafficEndpoint {
  final MikrotikClient _client;
  const DiskMonitorTrafficEndpoint(this._client);
}

/// Typed endpoints for `/disk/nvme-discover`.
class DiskNvmeDiscoverEndpoint {
  final MikrotikClient _client;
  const DiskNvmeDiscoverEndpoint(this._client);
}

/// Typed endpoints for `/disk/raid-scrub`.
class DiskRaidScrubEndpoint {
  final MikrotikClient _client;
  const DiskRaidScrubEndpoint(this._client);
}

/// Typed endpoints for `/disk/repair`.
class DiskRepairEndpoint {
  final MikrotikClient _client;
  const DiskRepairEndpoint(this._client);
}

/// Typed endpoints for `/disk/reset-counters`.
///
/// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
class DiskResetCountersEndpoint {
  final MikrotikClient _client;
  const DiskResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/disk/settings`.
///
/// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
class DiskSettingsEndpoint {
  final MikrotikClient _client;
  const DiskSettingsEndpoint(this._client);

  /// Lists all records from `/disk/settings`.
  ///
  /// Equivalent to `GET /disk/settings`.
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
    return _client.print('/disk/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/disk/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/disk/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/disk/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Interface that will be used in dynamic instance for ip/media when new disk/partition item is added in "/disk"
    /// Allowed: 'ether1', 'lo', 'none'
    String? autoMediaInterface,

    /// Allowed: 'no', 'yes'
    String? autoMediaSharing,

    /// Enables dynamic SMB shares when new disk/partition item is added in "/disk"
    /// Allowed: 'no', 'yes'
    String? autoSmbSharing,

    /// Default value for smb-sharing/smb-user setting, when new disk/partition item is added in "/disk"
    /// Allowed: 'guest'
    String? autoSmbUser,

    /// Sets the default mount point template for each item added in "/disk" (string value)
    String? defaultMountPointTemplate,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/disk/settings', itemId, <String, String>{
      'auto-media-interface': ?autoMediaInterface,
      'auto-media-sharing': ?autoMediaSharing,
      'auto-smb-sharing': ?autoSmbSharing,
      'auto-smb-user': ?autoSmbUser,
      'default-mount-point-template': ?defaultMountPointTemplate,
      ...extra,
    });
  }

  /// Calls `POST /disk/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> edit({
    /// Allowed: 'auto-media-interface', 'auto-media-sharing', 'auto-smb-sharing', 'auto-smb-user', 'default-mount-point-template'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /disk/settings/export` — export.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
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
      '/disk/settings/export',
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

  /// Calls `POST /disk/settings/print` — print.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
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
      '/disk/settings/print',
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

  /// Calls `POST /disk/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — Disks](https://help.mikrotik.com/docs/spaces/ROS/pages/91193346/Disks)
  Future<RosResponse> reset({
    /// Interface that will be used in dynamic instance for ip/media when new disk/partition item is added in "/disk"
    /// Allowed: 'ether1', 'lo', 'none'
    String? autoMediaInterface,

    /// Allowed: 'no', 'yes'
    String? autoMediaSharing,

    /// Enables dynamic SMB shares when new disk/partition item is added in "/disk"
    /// Allowed: 'no', 'yes'
    String? autoSmbSharing,

    /// Default value for smb-sharing/smb-user setting, when new disk/partition item is added in "/disk"
    /// Allowed: 'guest'
    String? autoSmbUser,

    /// Sets the default mount point template for each item added in "/disk" (string value)
    String? defaultMountPointTemplate,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/disk/settings/reset',
      params: <String, String>{
        'auto-media-interface': ?autoMediaInterface,
        'auto-media-sharing': ?autoMediaSharing,
        'auto-smb-sharing': ?autoSmbSharing,
        'auto-smb-user': ?autoSmbUser,
        'default-mount-point-template': ?defaultMountPointTemplate,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/disk/smart-info`.
class DiskSmartInfoEndpoint {
  final MikrotikClient _client;
  const DiskSmartInfoEndpoint(this._client);
}

/// Typed endpoints for `/disk/test`.
class DiskTestEndpoint {
  final MikrotikClient _client;
  const DiskTestEndpoint(this._client);
}

/// Typed endpoints for `/disk/trim`.
class DiskTrimEndpoint {
  final MikrotikClient _client;
  const DiskTrimEndpoint(this._client);
}

/// Typed access to all `/disk/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Disk(client);
/// ros.disk.list();
/// ros.diskBlink.list();
/// ```
class Disk {
  final MikrotikClient _client;
  Disk(this._client);

  /// `/disk` menu endpoints.
  late final DiskEndpoint disk = DiskEndpoint(_client);

  /// `/disk/blink` menu endpoints.
  late final DiskBlinkEndpoint diskBlink = DiskBlinkEndpoint(_client);

  /// `/disk/btrfs/filesystem` menu endpoints.
  late final DiskBtrfsFilesystemEndpoint diskBtrfsFilesystem =
      DiskBtrfsFilesystemEndpoint(_client);

  /// `/disk/btrfs/filesystem/add-device` menu endpoints.
  late final DiskBtrfsFilesystemAddDeviceEndpoint diskBtrfsFilesystemAddDevice =
      DiskBtrfsFilesystemAddDeviceEndpoint(_client);

  /// `/disk/btrfs/filesystem/balance-cancel` menu endpoints.
  late final DiskBtrfsFilesystemBalanceCancelEndpoint
  diskBtrfsFilesystemBalanceCancel = DiskBtrfsFilesystemBalanceCancelEndpoint(
    _client,
  );

  /// `/disk/btrfs/filesystem/balance-start` menu endpoints.
  late final DiskBtrfsFilesystemBalanceStartEndpoint
  diskBtrfsFilesystemBalanceStart = DiskBtrfsFilesystemBalanceStartEndpoint(
    _client,
  );

  /// `/disk/btrfs/filesystem/remove-device` menu endpoints.
  late final DiskBtrfsFilesystemRemoveDeviceEndpoint
  diskBtrfsFilesystemRemoveDevice = DiskBtrfsFilesystemRemoveDeviceEndpoint(
    _client,
  );

  /// `/disk/btrfs/filesystem/replace-cancel` menu endpoints.
  late final DiskBtrfsFilesystemReplaceCancelEndpoint
  diskBtrfsFilesystemReplaceCancel = DiskBtrfsFilesystemReplaceCancelEndpoint(
    _client,
  );

  /// `/disk/btrfs/filesystem/replace-device` menu endpoints.
  late final DiskBtrfsFilesystemReplaceDeviceEndpoint
  diskBtrfsFilesystemReplaceDevice = DiskBtrfsFilesystemReplaceDeviceEndpoint(
    _client,
  );

  /// `/disk/btrfs/filesystem/reset-counters` menu endpoints.
  late final DiskBtrfsFilesystemResetCountersEndpoint
  diskBtrfsFilesystemResetCounters = DiskBtrfsFilesystemResetCountersEndpoint(
    _client,
  );

  /// `/disk/btrfs/filesystem/scrub-cancel` menu endpoints.
  late final DiskBtrfsFilesystemScrubCancelEndpoint
  diskBtrfsFilesystemScrubCancel = DiskBtrfsFilesystemScrubCancelEndpoint(
    _client,
  );

  /// `/disk/btrfs/filesystem/scrub-start` menu endpoints.
  late final DiskBtrfsFilesystemScrubStartEndpoint
  diskBtrfsFilesystemScrubStart = DiskBtrfsFilesystemScrubStartEndpoint(
    _client,
  );

  /// `/disk/btrfs/subvolume` menu endpoints.
  late final DiskBtrfsSubvolumeEndpoint diskBtrfsSubvolume =
      DiskBtrfsSubvolumeEndpoint(_client);

  /// `/disk/btrfs/transfer` menu endpoints.
  late final DiskBtrfsTransferEndpoint diskBtrfsTransfer =
      DiskBtrfsTransferEndpoint(_client);

  /// `/disk/copy` menu endpoints.
  late final DiskCopyEndpoint diskCopy = DiskCopyEndpoint(_client);

  /// `/disk/eject` menu endpoints.
  late final DiskEjectEndpoint diskEject = DiskEjectEndpoint(_client);

  /// `/disk/format` menu endpoints.
  late final DiskFormatEndpoint diskFormat = DiskFormatEndpoint(_client);

  /// `/disk/monitor-traffic` menu endpoints.
  late final DiskMonitorTrafficEndpoint diskMonitorTraffic =
      DiskMonitorTrafficEndpoint(_client);

  /// `/disk/nvme-discover` menu endpoints.
  late final DiskNvmeDiscoverEndpoint diskNvmeDiscover =
      DiskNvmeDiscoverEndpoint(_client);

  /// `/disk/raid-scrub` menu endpoints.
  late final DiskRaidScrubEndpoint diskRaidScrub = DiskRaidScrubEndpoint(
    _client,
  );

  /// `/disk/repair` menu endpoints.
  late final DiskRepairEndpoint diskRepair = DiskRepairEndpoint(_client);

  /// `/disk/reset-counters` menu endpoints.
  late final DiskResetCountersEndpoint diskResetCounters =
      DiskResetCountersEndpoint(_client);

  /// `/disk/settings` menu endpoints.
  late final DiskSettingsEndpoint diskSettings = DiskSettingsEndpoint(_client);

  /// `/disk/smart-info` menu endpoints.
  late final DiskSmartInfoEndpoint diskSmartInfo = DiskSmartInfoEndpoint(
    _client,
  );

  /// `/disk/test` menu endpoints.
  late final DiskTestEndpoint diskTest = DiskTestEndpoint(_client);

  /// `/disk/trim` menu endpoints.
  late final DiskTrimEndpoint diskTrim = DiskTrimEndpoint(_client);
}
