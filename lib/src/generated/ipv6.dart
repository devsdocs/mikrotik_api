/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : ipv6
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/ipv6`.
///
/// See: [RouterOS Manual — IPv6 PD over PPP](https://help.mikrotik.com/docs/spaces/ROS/pages/132350040/IPv6%2BPD%2Bover%2BPPP)
class Ipv6Endpoint {
  final MikrotikClient _client;
  const Ipv6Endpoint(this._client);

  /// Calls `POST /ipv6/export` — export.
  ///
  /// See: [RouterOS Manual — IPv6 PD over PPP](https://help.mikrotik.com/docs/spaces/ROS/pages/132350040/IPv6%2BPD%2Bover%2BPPP)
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
      '/ipv6/export',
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

/// Typed endpoints for `/ipv6/address`.
///
/// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
class Ipv6AddressEndpoint {
  final MikrotikClient _client;
  const Ipv6AddressEndpoint(this._client);

  /// Lists all records from `/ipv6/address`.
  ///
  /// Equivalent to `GET /ipv6/address`.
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
    return _client.print('/ipv6/address', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/address/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/address', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/address`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// IPv4 address with a netmask. (see documentation)
    String? address,

    /// Whether to enable stateless address configuration. The prefix of that address is automatically advertised three times to hosts using ICMPv6 protocol. The option is set by default for addresses with prefix length 64. If address is removed or changed, then old prefix will be deprecated by automatically advertising the old prefix with lifetime set to "0s" three times to hosts using ICMPv6 protocol
    /// Allowed: 'no', 'yes'
    String? advertise,

    /// If newly created address is manual link-local address this setting allows to override dynamically created IPv6 link-local address.
    /// Allowed: 'no', 'yes'
    String? autoLinkLocal,

    /// Descriptive name of an item. (string value)
    String? comment,
    String? copyFrom,

    /// Whether address is disabled or not. By default it is not disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Whether to calculate EUI-64 address and use it as last 64 bits of the IPv6 address.
    /// Allowed: 'no', 'yes'
    String? eui64,

    /// Name of the pool from which prefix will be taken to construct IPv6 address taking last part of the address from address property.
    String? fromPool,

    /// Specify how to acquire prefix from pool, if "from-pool" option is selected. Recommended option will use "address" as a postfix and subnet-id, if subnet-id is provided. Strict will use "address" as a strict postfix and "without-acquire" will not allocate a prefix from a pool and will allow other services to use the exact same prefix. The "without-acquire" option should be mainly used to create SLAAC address on a router which at the same time will be a DHCPv6 server providing addresses to client from the same subnet.
    /// Allowed: 'recommended', 'strict', 'without-acquire'
    String? fromPoolPolicy,

    /// Specifies the interface on which the IPv4 address is configured. You can select it from the pool of interfaces available on the router.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// If enabled (yes) - disables Duplicate Address Detection (DAD) for IPv6 addresses on an interface. This can be useful in scenarios where you want to assign static IPv6 addresses to devices and avoid the delay caused by DAD.
    /// Allowed: 'no', 'yes'
    String? noDad,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/address', <String, String>{
      'address': ?address,
      'advertise': ?advertise,
      'auto-link-local': ?autoLinkLocal,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'eui-64': ?eui64,
      'from-pool': ?fromPool,
      'from-pool-policy': ?fromPoolPolicy,
      'interface': ?interface$,
      'no-dad': ?noDad,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/address/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IPv4 address with a netmask. (see documentation)
    String? address,

    /// Whether to enable stateless address configuration. The prefix of that address is automatically advertised three times to hosts using ICMPv6 protocol. The option is set by default for addresses with prefix length 64. If address is removed or changed, then old prefix will be deprecated by automatically advertising the old prefix with lifetime set to "0s" three times to hosts using ICMPv6 protocol
    /// Allowed: 'no', 'yes'
    String? advertise,

    /// If newly created address is manual link-local address this setting allows to override dynamically created IPv6 link-local address.
    /// Allowed: 'no', 'yes'
    String? autoLinkLocal,

    /// Descriptive name of an item. (string value)
    String? comment,

    /// Whether address is disabled or not. By default it is not disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Whether to calculate EUI-64 address and use it as last 64 bits of the IPv6 address.
    /// Allowed: 'no', 'yes'
    String? eui64,

    /// Name of the pool from which prefix will be taken to construct IPv6 address taking last part of the address from address property.
    String? fromPool,

    /// Specify how to acquire prefix from pool, if "from-pool" option is selected. Recommended option will use "address" as a postfix and subnet-id, if subnet-id is provided. Strict will use "address" as a strict postfix and "without-acquire" will not allocate a prefix from a pool and will allow other services to use the exact same prefix. The "without-acquire" option should be mainly used to create SLAAC address on a router which at the same time will be a DHCPv6 server providing addresses to client from the same subnet.
    /// Allowed: 'recommended', 'strict', 'without-acquire'
    String? fromPoolPolicy,

    /// Specifies the interface on which the IPv4 address is configured. You can select it from the pool of interfaces available on the router.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// If enabled (yes) - disables Duplicate Address Detection (DAD) for IPv6 addresses on an interface. This can be useful in scenarios where you want to assign static IPv6 addresses to devices and avoid the delay caused by DAD.
    /// Allowed: 'no', 'yes'
    String? noDad,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/address', itemId, <String, String>{
      'address': ?address,
      'advertise': ?advertise,
      'auto-link-local': ?autoLinkLocal,
      'comment': ?comment,
      'disabled': ?disabled,
      'eui-64': ?eui64,
      'from-pool': ?fromPool,
      'from-pool-policy': ?fromPoolPolicy,
      'interface': ?interface$,
      'no-dad': ?noDad,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/address`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/address', itemId);
  }

  /// Calls `POST /ipv6/address/comment` — comment.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> comment({
    /// Descriptive name of an item. (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/address/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/address/disable` — disable.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/address/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/address/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'advertise', 'auto-link-local', 'comment', 'eui-64', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/address/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/address/enable` — enable.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/address/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/address/export` — export.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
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
      '/ipv6/address/export',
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

  /// Calls `POST /ipv6/address/find` — find.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/address/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/address/print` — print.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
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

    /// Allowed: 'about', 'actual-interface', 'address', 'advertise', 'auto-link-local', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'actual-interface', 'address', 'advertise', 'auto-link-local', …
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
      '/ipv6/address/print',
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

  /// Calls `POST /ipv6/address/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Addressing](https://help.mikrotik.com/docs/spaces/ROS/pages/328247/IP%2BAddressing)
  Future<RosResponse> reset({
    /// IPv4 address with a netmask. (see documentation)
    String? address,

    /// Whether to enable stateless address configuration. The prefix of that address is automatically advertised three times to hosts using ICMPv6 protocol. The option is set by default for addresses with prefix length 64. If address is removed or changed, then old prefix will be deprecated by automatically advertising the old prefix with lifetime set to "0s" three times to hosts using ICMPv6 protocol
    /// Allowed: 'no', 'yes'
    String? advertise,

    /// If newly created address is manual link-local address this setting allows to override dynamically created IPv6 link-local address.
    /// Allowed: 'no', 'yes'
    String? autoLinkLocal,

    /// Descriptive name of an item. (string value)
    String? comment,

    /// Whether address is disabled or not. By default it is not disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Whether to calculate EUI-64 address and use it as last 64 bits of the IPv6 address.
    /// Allowed: 'no', 'yes'
    String? eui64,

    /// Name of the pool from which prefix will be taken to construct IPv6 address taking last part of the address from address property.
    String? fromPool,

    /// Specify how to acquire prefix from pool, if "from-pool" option is selected. Recommended option will use "address" as a postfix and subnet-id, if subnet-id is provided. Strict will use "address" as a strict postfix and "without-acquire" will not allocate a prefix from a pool and will allow other services to use the exact same prefix. The "without-acquire" option should be mainly used to create SLAAC address on a router which at the same time will be a DHCPv6 server providing addresses to client from the same subnet.
    /// Allowed: 'recommended', 'strict', 'without-acquire'
    String? fromPoolPolicy,

    /// Specifies the interface on which the IPv4 address is configured. You can select it from the pool of interfaces available on the router.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// If enabled (yes) - disables Duplicate Address Detection (DAD) for IPv6 addresses on an interface. This can be useful in scenarios where you want to assign static IPv6 addresses to devices and avoid the delay caused by DAD.
    /// Allowed: 'no', 'yes'
    String? noDad,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/address/reset',
      params: <String, String>{
        'address': ?address,
        'advertise': ?advertise,
        'auto-link-local': ?autoLinkLocal,
        'comment': ?comment,
        'disabled': ?disabled,
        'eui-64': ?eui64,
        'from-pool': ?fromPool,
        'from-pool-policy': ?fromPoolPolicy,
        'interface': ?interface$,
        'no-dad': ?noDad,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-client`.
///
/// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
class Ipv6DhcpClientEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpClientEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-client`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-client`.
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
    return _client.print('/ipv6/dhcp-client', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-client/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-client', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/dhcp-client`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'yes'
    String? acceptPrefixWithoutAddress,

    /// Whether to install default route in routing table received from DHCP server. By default, the RouterOS client complies with RFC and ignores option 3 if classless option 121 is received. To force the client not to ignore option 3 set special-classless. This parameter is available in v6rc12+yes - adds classless route if received, if not then add default route (old behavior)special-classless - adds both classless routes if received and a default route (MS style)
    /// Allowed: 'no', 'yes'
    String? addDefaultRoute,

    /// Allows to receive Reconfigure (forcerenew) message from DHCP server. For changes in existing dhcp-client, renew the lease.
    /// Allowed: 'no', 'yes'
    String? allowReconfigure,

    /// Method on how to check route gateway reachability.
    /// Allowed: 'arp', 'bfd', 'none', 'ping'
    String? checkGateway,

    /// Short description of the client (string value)
    String? comment,
    String? copyFrom,

    /// Allow to specify custom DUID. (hexadecimal string value)
    String? customDuid,

    /// Allow to specify custom IANA ID.
    String? customIanaId,

    /// Allow to specify custom IAPD ID.
    String? customIapdId,

    /// Default route distance.
    String? defaultRouteDistance,

    /// List of routing tables to which default route must be added. Table name can be proceeded with ":x" where x would be the distance for the route to be installed with.
    /// Allowed: 'default', 'main', ':', ','
    String? defaultRouteTables,

    /// A list of DHCPv6 options to be inserted by the relay into forwarded DHCPv6 packets. By default, relay inserts option 79.
    String? dhcpOptions,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Name of the IPv6 pool in which received IPv6 prefix will be added (string value)
    String? poolName,

    /// Prefix length parameter that will be set for IPv6 pool in which received IPv6 prefix is added. Prefix length must be greater or equal as the length of received prefix. If value is unset, then prefix will be added with the length as received from the server.
    String? poolPrefixLength,

    /// Names of the firewall address lists to which received prefix will be added. (string value)
    String? prefixAddressLists,

    /// Include a preferred prefix length. (IPv6/0..128    (IPv6 prefix))
    String? prefixHint,

    /// Allowed: 'no', 'yes'
    String? rapidCommit,

    /// to choose if the DHCPv6 request will ask for the address or the IPv6 prefix, or both. (info|address|prefix[,Request*])
    /// Allowed: 'info', 'address', 'prefix'
    String? request,

    /// Execute script when DHCP client obtains a new lease or loses an existing one, received gateway address or DNS server list is changed.Variables that are accessible for the event script:bound - 1 - lease is added/changed; 0 - lease is removedserver-address - server addresslease-address - lease address provided by a serverinterface - name of the interface on which the client is configuredgateway-address - gateway address provided by a servervendor-specific - stores value of option 43 received from DHCP serverlease-options - an array of received options Example &gt;&gt; (string value)
    String? script,

    /// According to RFC DHCPv6 client generate DUID based on the router first interface MAC address, not the interface on which client is configured. With this option enabled you will override this requirement and MAC address from "interface" specified on client will be used.
    /// Allowed: 'no', 'yes'
    String? useInterfaceDuid,

    /// Whether to accept the DNS settings advertised by DHCP Server. (Will override the settings put in the /ip dns submenu.
    /// Allowed: 'no', 'yes'
    String? usePeerDns,

    /// Allow to ignore incorrectly formed DUID provided by DHCPv6 server. Still checks that minimal DUID length is correct.
    /// Allowed: 'no', 'yes'
    String? validateServerDuid,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-client', <String, String>{
      'accept-prefix-without-address': ?acceptPrefixWithoutAddress,
      'add-default-route': ?addDefaultRoute,
      'allow-reconfigure': ?allowReconfigure,
      'check-gateway': ?checkGateway,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'custom-duid': ?customDuid,
      'custom-iana-id': ?customIanaId,
      'custom-iapd-id': ?customIapdId,
      'default-route-distance': ?defaultRouteDistance,
      'default-route-tables': ?defaultRouteTables,
      'dhcp-options': ?dhcpOptions,
      'disabled': ?disabled,
      'interface': ?interface$,
      'pool-name': ?poolName,
      'pool-prefix-length': ?poolPrefixLength,
      'prefix-address-lists': ?prefixAddressLists,
      'prefix-hint': ?prefixHint,
      'rapid-commit': ?rapidCommit,
      'request': ?request,
      'script': ?script,
      'use-interface-duid': ?useInterfaceDuid,
      'use-peer-dns': ?usePeerDns,
      'validate-server-duid': ?validateServerDuid,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-client/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? acceptPrefixWithoutAddress,

    /// Whether to install default route in routing table received from DHCP server. By default, the RouterOS client complies with RFC and ignores option 3 if classless option 121 is received. To force the client not to ignore option 3 set special-classless. This parameter is available in v6rc12+yes - adds classless route if received, if not then add default route (old behavior)special-classless - adds both classless routes if received and a default route (MS style)
    /// Allowed: 'no', 'yes'
    String? addDefaultRoute,

    /// Allows to receive Reconfigure (forcerenew) message from DHCP server. For changes in existing dhcp-client, renew the lease.
    /// Allowed: 'no', 'yes'
    String? allowReconfigure,

    /// Method on how to check route gateway reachability.
    /// Allowed: 'arp', 'bfd', 'none', 'ping'
    String? checkGateway,

    /// Short description of the client (string value)
    String? comment,

    /// Allow to specify custom DUID. (hexadecimal string value)
    String? customDuid,

    /// Allow to specify custom IANA ID.
    String? customIanaId,

    /// Allow to specify custom IAPD ID.
    String? customIapdId,

    /// Default route distance.
    String? defaultRouteDistance,

    /// List of routing tables to which default route must be added. Table name can be proceeded with ":x" where x would be the distance for the route to be installed with.
    /// Allowed: 'default', 'main', ':', ','
    String? defaultRouteTables,

    /// A list of DHCPv6 options to be inserted by the relay into forwarded DHCPv6 packets. By default, relay inserts option 79.
    String? dhcpOptions,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,

    /// Name of the IPv6 pool in which received IPv6 prefix will be added (string value)
    String? poolName,

    /// Prefix length parameter that will be set for IPv6 pool in which received IPv6 prefix is added. Prefix length must be greater or equal as the length of received prefix. If value is unset, then prefix will be added with the length as received from the server.
    String? poolPrefixLength,

    /// Names of the firewall address lists to which received prefix will be added. (string value)
    String? prefixAddressLists,

    /// Include a preferred prefix length. (IPv6/0..128    (IPv6 prefix))
    String? prefixHint,

    /// Allowed: 'no', 'yes'
    String? rapidCommit,

    /// to choose if the DHCPv6 request will ask for the address or the IPv6 prefix, or both. (info|address|prefix[,Request*])
    /// Allowed: 'info', 'address', 'prefix'
    String? request,

    /// Execute script when DHCP client obtains a new lease or loses an existing one, received gateway address or DNS server list is changed.Variables that are accessible for the event script:bound - 1 - lease is added/changed; 0 - lease is removedserver-address - server addresslease-address - lease address provided by a serverinterface - name of the interface on which the client is configuredgateway-address - gateway address provided by a servervendor-specific - stores value of option 43 received from DHCP serverlease-options - an array of received options Example &gt;&gt; (string value)
    String? script,

    /// According to RFC DHCPv6 client generate DUID based on the router first interface MAC address, not the interface on which client is configured. With this option enabled you will override this requirement and MAC address from "interface" specified on client will be used.
    /// Allowed: 'no', 'yes'
    String? useInterfaceDuid,

    /// Whether to accept the DNS settings advertised by DHCP Server. (Will override the settings put in the /ip dns submenu.
    /// Allowed: 'no', 'yes'
    String? usePeerDns,

    /// Allow to ignore incorrectly formed DUID provided by DHCPv6 server. Still checks that minimal DUID length is correct.
    /// Allowed: 'no', 'yes'
    String? validateServerDuid,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/dhcp-client', itemId, <String, String>{
      'accept-prefix-without-address': ?acceptPrefixWithoutAddress,
      'add-default-route': ?addDefaultRoute,
      'allow-reconfigure': ?allowReconfigure,
      'check-gateway': ?checkGateway,
      'comment': ?comment,
      'custom-duid': ?customDuid,
      'custom-iana-id': ?customIanaId,
      'custom-iapd-id': ?customIapdId,
      'default-route-distance': ?defaultRouteDistance,
      'default-route-tables': ?defaultRouteTables,
      'dhcp-options': ?dhcpOptions,
      'disabled': ?disabled,
      'interface': ?interface$,
      'numbers': ?numbers,
      'pool-name': ?poolName,
      'pool-prefix-length': ?poolPrefixLength,
      'prefix-address-lists': ?prefixAddressLists,
      'prefix-hint': ?prefixHint,
      'rapid-commit': ?rapidCommit,
      'request': ?request,
      'script': ?script,
      'use-interface-duid': ?useInterfaceDuid,
      'use-peer-dns': ?usePeerDns,
      'validate-server-duid': ?validateServerDuid,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-client`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-client', itemId);
  }

  /// Calls `POST /ipv6/dhcp-client/comment` — comment.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> comment({
    /// Short description of the client (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-client/disable` — disable.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-client/edit` — edit.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'accept-prefix-without-address', 'add-default-route', 'allow-reconfigure', 'check-gateway', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-client/enable` — enable.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-client/export` — export.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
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
      '/ipv6/dhcp-client/export',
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

  /// Calls `POST /ipv6/dhcp-client/find` — find.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-client/print` — print.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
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

    /// Allowed: 'about', 'accept-prefix-without-address', 'add-default-route', 'address', 'allow-reconfigure', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'accept-prefix-without-address', 'add-default-route', 'address', 'allow-reconfigure', …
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
      '/ipv6/dhcp-client/print',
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

  /// Calls `POST /ipv6/dhcp-client/release` — release.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> release({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/release',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-client/renew` — renew.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> renew({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/renew',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-client/reset` — reset.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? acceptPrefixWithoutAddress,

    /// Whether to install default route in routing table received from DHCP server. By default, the RouterOS client complies with RFC and ignores option 3 if classless option 121 is received. To force the client not to ignore option 3 set special-classless. This parameter is available in v6rc12+yes - adds classless route if received, if not then add default route (old behavior)special-classless - adds both classless routes if received and a default route (MS style)
    /// Allowed: 'no', 'yes'
    String? addDefaultRoute,

    /// Allows to receive Reconfigure (forcerenew) message from DHCP server. For changes in existing dhcp-client, renew the lease.
    /// Allowed: 'no', 'yes'
    String? allowReconfigure,

    /// Method on how to check route gateway reachability.
    /// Allowed: 'arp', 'bfd', 'none', 'ping'
    String? checkGateway,

    /// Short description of the client (string value)
    String? comment,

    /// Allow to specify custom DUID. (hexadecimal string value)
    String? customDuid,

    /// Allow to specify custom IANA ID.
    String? customIanaId,

    /// Allow to specify custom IAPD ID.
    String? customIapdId,

    /// Default route distance.
    String? defaultRouteDistance,

    /// List of routing tables to which default route must be added. Table name can be proceeded with ":x" where x would be the distance for the route to be installed with.
    /// Allowed: 'default', 'main', ':', ','
    String? defaultRouteTables,

    /// A list of DHCPv6 options to be inserted by the relay into forwarded DHCPv6 packets. By default, relay inserts option 79.
    String? dhcpOptions,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,

    /// Name of the IPv6 pool in which received IPv6 prefix will be added (string value)
    String? poolName,

    /// Prefix length parameter that will be set for IPv6 pool in which received IPv6 prefix is added. Prefix length must be greater or equal as the length of received prefix. If value is unset, then prefix will be added with the length as received from the server.
    String? poolPrefixLength,

    /// Names of the firewall address lists to which received prefix will be added. (string value)
    String? prefixAddressLists,

    /// Include a preferred prefix length. (IPv6/0..128    (IPv6 prefix))
    String? prefixHint,

    /// Allowed: 'no', 'yes'
    String? rapidCommit,

    /// to choose if the DHCPv6 request will ask for the address or the IPv6 prefix, or both. (info|address|prefix[,Request*])
    /// Allowed: 'info', 'address', 'prefix'
    String? request,

    /// Execute script when DHCP client obtains a new lease or loses an existing one, received gateway address or DNS server list is changed.Variables that are accessible for the event script:bound - 1 - lease is added/changed; 0 - lease is removedserver-address - server addresslease-address - lease address provided by a serverinterface - name of the interface on which the client is configuredgateway-address - gateway address provided by a servervendor-specific - stores value of option 43 received from DHCP serverlease-options - an array of received options Example &gt;&gt; (string value)
    String? script,

    /// According to RFC DHCPv6 client generate DUID based on the router first interface MAC address, not the interface on which client is configured. With this option enabled you will override this requirement and MAC address from "interface" specified on client will be used.
    /// Allowed: 'no', 'yes'
    String? useInterfaceDuid,

    /// Whether to accept the DNS settings advertised by DHCP Server. (Will override the settings put in the /ip dns submenu.
    /// Allowed: 'no', 'yes'
    String? usePeerDns,

    /// Allow to ignore incorrectly formed DUID provided by DHCPv6 server. Still checks that minimal DUID length is correct.
    /// Allowed: 'no', 'yes'
    String? validateServerDuid,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/reset',
      params: <String, String>{
        'accept-prefix-without-address': ?acceptPrefixWithoutAddress,
        'add-default-route': ?addDefaultRoute,
        'allow-reconfigure': ?allowReconfigure,
        'check-gateway': ?checkGateway,
        'comment': ?comment,
        'custom-duid': ?customDuid,
        'custom-iana-id': ?customIanaId,
        'custom-iapd-id': ?customIapdId,
        'default-route-distance': ?defaultRouteDistance,
        'default-route-tables': ?defaultRouteTables,
        'dhcp-options': ?dhcpOptions,
        'disabled': ?disabled,
        'interface': ?interface$,
        'numbers': ?numbers,
        'pool-name': ?poolName,
        'pool-prefix-length': ?poolPrefixLength,
        'prefix-address-lists': ?prefixAddressLists,
        'prefix-hint': ?prefixHint,
        'rapid-commit': ?rapidCommit,
        'request': ?request,
        'script': ?script,
        'use-interface-duid': ?useInterfaceDuid,
        'use-peer-dns': ?usePeerDns,
        'validate-server-duid': ?validateServerDuid,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-client/unset` — unset.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'custom-iana-id', 'custom-iapd-id', 'pool-prefix-length'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-client/option`.
class Ipv6DhcpClientOptionEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpClientOptionEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-client/option`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-client/option`.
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
      '/ipv6/dhcp-client/option',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-client/option/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-client/option', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/dhcp-client/option`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? code,

    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-client/option', <String, String>{
      'code': ?code,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      'value': ?value,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-client/option/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? code,

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/dhcp-client/option', itemId, <String, String>{
      'code': ?code,
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      'value': ?value,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-client/option`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-client/option', itemId);
  }

  /// Calls `POST /ipv6/dhcp-client/option/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/option/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-client/option/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'code', 'comment', 'name', 'value'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/option/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-client/option/export` — export.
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
      '/ipv6/dhcp-client/option/export',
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

  /// Calls `POST /ipv6/dhcp-client/option/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/option/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-client/option/print` — print.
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

    /// Allowed: 'about', 'code', 'comment', 'default', 'name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'code', 'comment', 'default', 'name', …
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
      '/ipv6/dhcp-client/option/print',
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

  /// Calls `POST /ipv6/dhcp-client/option/reset` — reset.
  Future<RosResponse> reset({
    String? code,

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-client/option/reset',
      params: <String, String>{
        'code': ?code,
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        'value': ?value,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-relay`.
///
/// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
class Ipv6DhcpRelayEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpRelayEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-relay`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-relay`.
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
    return _client.print('/ipv6/dhcp-relay', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-relay/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-relay', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/dhcp-relay`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Short description of the client (string value)
    String? comment,
    String? copyFrom,

    /// If the sec's field in the DHCP packet is smaller than the delay threshold, then this packet is ignored. If set to none - there is no threshold (all DHCP packets are processed) (time interval)
    /// Allowed: 'none'
    String? delayThreshold,

    /// A list of DHCPv6 options to be inserted by the relay into forwarded DHCPv6 packets. By default, relay inserts option 79.
    /// Allowed: 'client_mac', ','
    String? dhcpOptions,

    /// The IP address of the DHCP server. (see documentation)
    String? dhcpServer,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// An IPv6 address that may be used by the server to identify the link on which the client is located. (see documentation)
    String? linkAddress,

    /// name of the DHCP client, generated by RouterOS if not specified. (string value)
    String? name,

    /// Inspects relayed DHCP advertisements and stores assigned prefixes. Should be used, for example, to avoid loss of routing information on relay reboot. By default, it is disabled.
    /// Allowed: 'no', 'yes'
    String? storeRelayedBindings,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-relay', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'delay-threshold': ?delayThreshold,
      'dhcp-options': ?dhcpOptions,
      'dhcp-server': ?dhcpServer,
      'disabled': ?disabled,
      'interface': ?interface$,
      'link-address': ?linkAddress,
      'name': ?name,
      'store-relayed-bindings': ?storeRelayedBindings,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-relay/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Short description of the client (string value)
    String? comment,

    /// If the sec's field in the DHCP packet is smaller than the delay threshold, then this packet is ignored. If set to none - there is no threshold (all DHCP packets are processed) (time interval)
    /// Allowed: 'none'
    String? delayThreshold,

    /// A list of DHCPv6 options to be inserted by the relay into forwarded DHCPv6 packets. By default, relay inserts option 79.
    /// Allowed: 'client_mac', ','
    String? dhcpOptions,

    /// The IP address of the DHCP server. (see documentation)
    String? dhcpServer,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// An IPv6 address that may be used by the server to identify the link on which the client is located. (see documentation)
    String? linkAddress,

    /// name of the DHCP client, generated by RouterOS if not specified. (string value)
    String? name,
    String? numbers,

    /// Inspects relayed DHCP advertisements and stores assigned prefixes. Should be used, for example, to avoid loss of routing information on relay reboot. By default, it is disabled.
    /// Allowed: 'no', 'yes'
    String? storeRelayedBindings,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/dhcp-relay', itemId, <String, String>{
      'comment': ?comment,
      'delay-threshold': ?delayThreshold,
      'dhcp-options': ?dhcpOptions,
      'dhcp-server': ?dhcpServer,
      'disabled': ?disabled,
      'interface': ?interface$,
      'link-address': ?linkAddress,
      'name': ?name,
      'numbers': ?numbers,
      'store-relayed-bindings': ?storeRelayedBindings,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-relay`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-relay', itemId);
  }

  /// Calls `POST /ipv6/dhcp-relay/comment` — comment.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> comment({
    /// Short description of the client (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/disable` — disable.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/edit` — edit.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'delay-threshold', 'dhcp-options', 'dhcp-server', 'interface', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/enable` — enable.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/export` — export.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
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
      '/ipv6/dhcp-relay/export',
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

  /// Calls `POST /ipv6/dhcp-relay/find` — find.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/monitor` — monitor.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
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

    /// Allowed: 'requests', 'responses'
    String? proplist,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/monitor',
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

  /// Calls `POST /ipv6/dhcp-relay/print` — print.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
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

    /// Allowed: 'about', 'comment', 'delay-threshold', 'dhcp-options', 'dhcp-server', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'delay-threshold', 'dhcp-options', 'dhcp-server', …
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
      '/ipv6/dhcp-relay/print',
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

  /// Calls `POST /ipv6/dhcp-relay/reset` — reset.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> reset({
    /// Short description of the client (string value)
    String? comment,

    /// If the sec's field in the DHCP packet is smaller than the delay threshold, then this packet is ignored. If set to none - there is no threshold (all DHCP packets are processed) (time interval)
    /// Allowed: 'none'
    String? delayThreshold,

    /// A list of DHCPv6 options to be inserted by the relay into forwarded DHCPv6 packets. By default, relay inserts option 79.
    /// Allowed: 'client_mac', ','
    String? dhcpOptions,

    /// The IP address of the DHCP server. (see documentation)
    String? dhcpServer,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// An IPv6 address that may be used by the server to identify the link on which the client is located. (see documentation)
    String? linkAddress,

    /// name of the DHCP client, generated by RouterOS if not specified. (string value)
    String? name,
    String? numbers,

    /// Inspects relayed DHCP advertisements and stores assigned prefixes. Should be used, for example, to avoid loss of routing information on relay reboot. By default, it is disabled.
    /// Allowed: 'no', 'yes'
    String? storeRelayedBindings,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/reset',
      params: <String, String>{
        'comment': ?comment,
        'delay-threshold': ?delayThreshold,
        'dhcp-options': ?dhcpOptions,
        'dhcp-server': ?dhcpServer,
        'disabled': ?disabled,
        'interface': ?interface$,
        'link-address': ?linkAddress,
        'name': ?name,
        'numbers': ?numbers,
        'store-relayed-bindings': ?storeRelayedBindings,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-relay/option`.
class Ipv6DhcpRelayOptionEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpRelayOptionEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-relay/option`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-relay/option`.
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
      '/ipv6/dhcp-relay/option',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-relay/option/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-relay/option', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/dhcp-relay/option`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? code,

    /// string value
    String? comment,

    /// Allowed: 'client_mac'
    String? copyFrom,

    /// string value
    String? name,

    /// Allowed: 'no', 'yes'
    String? onlyIfMacAvailable,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-relay/option', <String, String>{
      'code': ?code,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      'only-if-mac-available': ?onlyIfMacAvailable,
      'value': ?value,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-relay/option/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? code,

    /// string value
    String? comment,

    /// string value
    String? name,

    /// see documentation
    /// Allowed: 'client_mac'
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? onlyIfMacAvailable,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/dhcp-relay/option', itemId, <String, String>{
      'code': ?code,
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      'only-if-mac-available': ?onlyIfMacAvailable,
      'value': ?value,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-relay/option`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-relay/option', itemId);
  }

  /// Calls `POST /ipv6/dhcp-relay/option/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,

    /// see documentation
    /// Allowed: 'client_mac'
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/option/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/option/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'client_mac'
    String? number,

    /// Allowed: 'code', 'comment', 'name', 'only-if-mac-available', 'value'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/option/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/option/export` — export.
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
      '/ipv6/dhcp-relay/option/export',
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

  /// Calls `POST /ipv6/dhcp-relay/option/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/option/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/option/print` — print.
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
    /// Allowed: 'client_mac'
    String? from,

    /// Allowed: 'about', 'code', 'comment', 'default', 'name', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'code', 'comment', 'default', 'name', …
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
      '/ipv6/dhcp-relay/option/print',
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

  /// Calls `POST /ipv6/dhcp-relay/option/reset` — reset.
  Future<RosResponse> reset({
    String? code,

    /// string value
    String? comment,

    /// string value
    String? name,

    /// see documentation
    /// Allowed: 'client_mac'
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? onlyIfMacAvailable,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/option/reset',
      params: <String, String>{
        'code': ?code,
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        'only-if-mac-available': ?onlyIfMacAvailable,
        'value': ?value,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-relay/reset-counters`.
///
/// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
class Ipv6DhcpRelayResetCountersEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpRelayResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/dhcp-relay/routes`.
class Ipv6DhcpRelayRoutesEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpRelayRoutesEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-relay/routes`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-relay/routes`.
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
      '/ipv6/dhcp-relay/routes',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-relay/routes/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-relay/routes', itemId, proplist: proplist);
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-relay/routes`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-relay/routes', itemId);
  }

  /// Calls `POST /ipv6/dhcp-relay/routes/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-relay/routes/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-relay/routes/print` — print.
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

    /// Allowed: 'about', 'last-seen', 'life-time', 'peer-address', 'prefix', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'last-seen', 'life-time', 'peer-address', 'prefix', …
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
      '/ipv6/dhcp-relay/routes/print',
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

/// Typed endpoints for `/ipv6/dhcp-server`.
///
/// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
class Ipv6DhcpServerEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpServerEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-server`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-server`.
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
    return _client.print('/ipv6/dhcp-server', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-server/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-server', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/dhcp-server`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Comma seperated list of address-lists. Address or prefix issued by the server will be added to these lists. (string value)
    String? addressLists,

    /// IP pool, from which to take IP addresses for the clients. If set to static-only, then only the clients that have a static lease (added in the lease submenu) will be allowed.
    /// Allowed: 'static-only'
    String? addressPool,

    /// Creates a single simple queue entry for both IPv4 and IPv6 addresses, and uses the MAC address and DUID for identification. Requires IPv6 DHCP Server to have this option enabled as well to work properly.
    /// Allowed: 'no', 'yes'
    String? allowDualStackQueue,

    /// A script that will be executed after binding is assigned or de-assigned. Internal "global" variables that can be used in the script:bindingBound - set to "1" if bound, otherwise set to "0"bindingServerName - dhcp server namebindingDUID - DUIDbindingAddress - active addressbindingPrefix - active prefix (string value)
    String? bindingScript,

    /// Short description of the client (string value)
    String? comment,
    String? copyFrom,

    /// Add additional DHCP options from option list.
    String? dhcpOption,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Do not reply to DHCPv6 address requests and process only prefixes. Without this setting even if server does not have address-pool configured, it has to respond to client that there is no address available for the client. That can lead up to the situation when DHCPv6 client requests address and prefix in a loop.
    /// Allowed: 'no', 'yes'
    String? ignoreIaNaBindings,

    /// Specify where to place dynamic simple queue entries for static DHCP leases with a rate-limit parameter set.
    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// The time that a client may use the assigned address. The client will try to renew this address after half of this time and will request a new address after the time limit expires. (time interval)
    String? leaseTime,

    /// name of the DHCP client, generated by RouterOS if not specified. (string value)
    String? name,

    /// A dynamically created queue for this lease will be configured as a child queue of the specified parent queue.
    /// Allowed: 'none'
    String? parentQueue,

    /// Defines server priority level in client selection when multiple servers respond.
    String? preference,

    /// Prefix pool that is being advertised to the DHCPv6 Client.
    /// Allowed: 'static-only'
    String? prefixPool,

    /// Allowed: 'no', 'yes'
    String? rapidCommit,

    /// Specify distance to set for dynamically installed routes towards DHCPv6 clients.
    String? routeDistance,

    /// Whether to use RADIUS server:no - do not use RADIUS;yes - use RADIUS for accounting and lease;accounting - use RADIUS for accounting only.
    /// Allowed: 'accounting', 'no', 'yes'
    String? useRadius,

    /// Allow the server to send Reconfigure (forcerenew) messages to clients, prompting them to renew configuration without waiting for their lease to expire.
    /// Allowed: 'no', 'yes'
    String? useReconfigure,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-server', <String, String>{
      'address-lists': ?addressLists,
      'address-pool': ?addressPool,
      'allow-dual-stack-queue': ?allowDualStackQueue,
      'binding-script': ?bindingScript,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'dhcp-option': ?dhcpOption,
      'disabled': ?disabled,
      'ignore-ia-na-bindings': ?ignoreIaNaBindings,
      'insert-queue-before': ?insertQueueBefore,
      'interface': ?interface$,
      'lease-time': ?leaseTime,
      'name': ?name,
      'parent-queue': ?parentQueue,
      'preference': ?preference,
      'prefix-pool': ?prefixPool,
      'rapid-commit': ?rapidCommit,
      'route-distance': ?routeDistance,
      'use-radius': ?useRadius,
      'use-reconfigure': ?useReconfigure,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-server/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Comma seperated list of address-lists. Address or prefix issued by the server will be added to these lists. (string value)
    String? addressLists,

    /// IP pool, from which to take IP addresses for the clients. If set to static-only, then only the clients that have a static lease (added in the lease submenu) will be allowed.
    /// Allowed: 'static-only'
    String? addressPool,

    /// Creates a single simple queue entry for both IPv4 and IPv6 addresses, and uses the MAC address and DUID for identification. Requires IPv6 DHCP Server to have this option enabled as well to work properly.
    /// Allowed: 'no', 'yes'
    String? allowDualStackQueue,

    /// A script that will be executed after binding is assigned or de-assigned. Internal "global" variables that can be used in the script:bindingBound - set to "1" if bound, otherwise set to "0"bindingServerName - dhcp server namebindingDUID - DUIDbindingAddress - active addressbindingPrefix - active prefix (string value)
    String? bindingScript,

    /// Short description of the client (string value)
    String? comment,

    /// Add additional DHCP options from option list.
    String? dhcpOption,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Do not reply to DHCPv6 address requests and process only prefixes. Without this setting even if server does not have address-pool configured, it has to respond to client that there is no address available for the client. That can lead up to the situation when DHCPv6 client requests address and prefix in a loop.
    /// Allowed: 'no', 'yes'
    String? ignoreIaNaBindings,

    /// Specify where to place dynamic simple queue entries for static DHCP leases with a rate-limit parameter set.
    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// The time that a client may use the assigned address. The client will try to renew this address after half of this time and will request a new address after the time limit expires. (time interval)
    String? leaseTime,

    /// name of the DHCP client, generated by RouterOS if not specified. (string value)
    String? name,
    String? numbers,

    /// A dynamically created queue for this lease will be configured as a child queue of the specified parent queue.
    /// Allowed: 'none'
    String? parentQueue,

    /// Defines server priority level in client selection when multiple servers respond.
    String? preference,

    /// Prefix pool that is being advertised to the DHCPv6 Client.
    /// Allowed: 'static-only'
    String? prefixPool,

    /// Allowed: 'no', 'yes'
    String? rapidCommit,

    /// Specify distance to set for dynamically installed routes towards DHCPv6 clients.
    String? routeDistance,

    /// Whether to use RADIUS server:no - do not use RADIUS;yes - use RADIUS for accounting and lease;accounting - use RADIUS for accounting only.
    /// Allowed: 'accounting', 'no', 'yes'
    String? useRadius,

    /// Allow the server to send Reconfigure (forcerenew) messages to clients, prompting them to renew configuration without waiting for their lease to expire.
    /// Allowed: 'no', 'yes'
    String? useReconfigure,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/dhcp-server', itemId, <String, String>{
      'address-lists': ?addressLists,
      'address-pool': ?addressPool,
      'allow-dual-stack-queue': ?allowDualStackQueue,
      'binding-script': ?bindingScript,
      'comment': ?comment,
      'dhcp-option': ?dhcpOption,
      'disabled': ?disabled,
      'ignore-ia-na-bindings': ?ignoreIaNaBindings,
      'insert-queue-before': ?insertQueueBefore,
      'interface': ?interface$,
      'lease-time': ?leaseTime,
      'name': ?name,
      'numbers': ?numbers,
      'parent-queue': ?parentQueue,
      'preference': ?preference,
      'prefix-pool': ?prefixPool,
      'rapid-commit': ?rapidCommit,
      'route-distance': ?routeDistance,
      'use-radius': ?useRadius,
      'use-reconfigure': ?useReconfigure,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-server`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-server', itemId);
  }

  /// Calls `POST /ipv6/dhcp-server/comment` — comment.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> comment({
    /// Short description of the client (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/disable` — disable.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/edit` — edit.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address-lists', 'address-pool', 'allow-dual-stack-queue', 'binding-script', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/enable` — enable.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/export` — export.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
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
      '/ipv6/dhcp-server/export',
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

  /// Calls `POST /ipv6/dhcp-server/find` — find.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/print` — print.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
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

    /// Allowed: 'about', 'address-lists', 'address-pool', 'allow-dual-stack-queue', 'binding-script', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address-lists', 'address-pool', 'allow-dual-stack-queue', 'binding-script', …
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
      '/ipv6/dhcp-server/print',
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

  /// Calls `POST /ipv6/dhcp-server/reset` — reset.
  ///
  /// See: [RouterOS Manual — DHCP](https://help.mikrotik.com/docs/spaces/ROS/pages/24805500/DHCP)
  Future<RosResponse> reset({
    /// Comma seperated list of address-lists. Address or prefix issued by the server will be added to these lists. (string value)
    String? addressLists,

    /// IP pool, from which to take IP addresses for the clients. If set to static-only, then only the clients that have a static lease (added in the lease submenu) will be allowed.
    /// Allowed: 'static-only'
    String? addressPool,

    /// Creates a single simple queue entry for both IPv4 and IPv6 addresses, and uses the MAC address and DUID for identification. Requires IPv6 DHCP Server to have this option enabled as well to work properly.
    /// Allowed: 'no', 'yes'
    String? allowDualStackQueue,

    /// A script that will be executed after binding is assigned or de-assigned. Internal "global" variables that can be used in the script:bindingBound - set to "1" if bound, otherwise set to "0"bindingServerName - dhcp server namebindingDUID - DUIDbindingAddress - active addressbindingPrefix - active prefix (string value)
    String? bindingScript,

    /// Short description of the client (string value)
    String? comment,

    /// Add additional DHCP options from option list.
    String? dhcpOption,

    /// Whether client is disabled.
    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Do not reply to DHCPv6 address requests and process only prefixes. Without this setting even if server does not have address-pool configured, it has to respond to client that there is no address available for the client. That can lead up to the situation when DHCPv6 client requests address and prefix in a loop.
    /// Allowed: 'no', 'yes'
    String? ignoreIaNaBindings,

    /// Specify where to place dynamic simple queue entries for static DHCP leases with a rate-limit parameter set.
    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// The interface on which the DHCP client will be running.
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// The time that a client may use the assigned address. The client will try to renew this address after half of this time and will request a new address after the time limit expires. (time interval)
    String? leaseTime,

    /// name of the DHCP client, generated by RouterOS if not specified. (string value)
    String? name,
    String? numbers,

    /// A dynamically created queue for this lease will be configured as a child queue of the specified parent queue.
    /// Allowed: 'none'
    String? parentQueue,

    /// Defines server priority level in client selection when multiple servers respond.
    String? preference,

    /// Prefix pool that is being advertised to the DHCPv6 Client.
    /// Allowed: 'static-only'
    String? prefixPool,

    /// Allowed: 'no', 'yes'
    String? rapidCommit,

    /// Specify distance to set for dynamically installed routes towards DHCPv6 clients.
    String? routeDistance,

    /// Whether to use RADIUS server:no - do not use RADIUS;yes - use RADIUS for accounting and lease;accounting - use RADIUS for accounting only.
    /// Allowed: 'accounting', 'no', 'yes'
    String? useRadius,

    /// Allow the server to send Reconfigure (forcerenew) messages to clients, prompting them to renew configuration without waiting for their lease to expire.
    /// Allowed: 'no', 'yes'
    String? useReconfigure,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/reset',
      params: <String, String>{
        'address-lists': ?addressLists,
        'address-pool': ?addressPool,
        'allow-dual-stack-queue': ?allowDualStackQueue,
        'binding-script': ?bindingScript,
        'comment': ?comment,
        'dhcp-option': ?dhcpOption,
        'disabled': ?disabled,
        'ignore-ia-na-bindings': ?ignoreIaNaBindings,
        'insert-queue-before': ?insertQueueBefore,
        'interface': ?interface$,
        'lease-time': ?leaseTime,
        'name': ?name,
        'numbers': ?numbers,
        'parent-queue': ?parentQueue,
        'preference': ?preference,
        'prefix-pool': ?prefixPool,
        'rapid-commit': ?rapidCommit,
        'route-distance': ?routeDistance,
        'use-radius': ?useRadius,
        'use-reconfigure': ?useReconfigure,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-server/binding`.
class Ipv6DhcpServerBindingEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpServerBindingEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-server/binding`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-server/binding`.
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
      '/ipv6/dhcp-server/binding',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-server/binding/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-server/binding', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/dhcp-server/binding`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// IPv6/0..128    (IPv6 prefix)
    String? address,

    /// string value
    String? addressLists,

    /// Allowed: 'no', 'yes'
    String? allowDualStackQueue,

    /// string value
    String? comment,
    String? copyFrom,
    String? dhcpOption,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? duid,

    /// Allowed: 'na', 'pd'
    String? iaType,
    String? iaid,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// time interval
    String? lifeTime,

    /// Allowed: 'none'
    String? parentQueue,
    String? prefixPool,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queueType,

    /// string value
    String? rateLimit,

    /// Allowed: 'all'
    String? server,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-server/binding', <String, String>{
      'address': ?address,
      'address-lists': ?addressLists,
      'allow-dual-stack-queue': ?allowDualStackQueue,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'dhcp-option': ?dhcpOption,
      'disabled': ?disabled,
      'duid': ?duid,
      'ia-type': ?iaType,
      'iaid': ?iaid,
      'insert-queue-before': ?insertQueueBefore,
      'life-time': ?lifeTime,
      'parent-queue': ?parentQueue,
      'prefix-pool': ?prefixPool,
      'queue-type': ?queueType,
      'rate-limit': ?rateLimit,
      'server': ?server,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-server/binding/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IPv6/0..128    (IPv6 prefix)
    String? address,

    /// string value
    String? addressLists,

    /// Allowed: 'no', 'yes'
    String? allowDualStackQueue,

    /// string value
    String? comment,
    String? dhcpOption,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? duid,

    /// Allowed: 'na', 'pd'
    String? iaType,
    String? iaid,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// time interval
    String? lifeTime,
    String? numbers,

    /// Allowed: 'none'
    String? parentQueue,
    String? prefixPool,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queueType,

    /// string value
    String? rateLimit,

    /// Allowed: 'all'
    String? server,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/dhcp-server/binding', itemId, <String, String>{
      'address': ?address,
      'address-lists': ?addressLists,
      'allow-dual-stack-queue': ?allowDualStackQueue,
      'comment': ?comment,
      'dhcp-option': ?dhcpOption,
      'disabled': ?disabled,
      'duid': ?duid,
      'ia-type': ?iaType,
      'iaid': ?iaid,
      'insert-queue-before': ?insertQueueBefore,
      'life-time': ?lifeTime,
      'numbers': ?numbers,
      'parent-queue': ?parentQueue,
      'prefix-pool': ?prefixPool,
      'queue-type': ?queueType,
      'rate-limit': ?rateLimit,
      'server': ?server,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-server/binding`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-server/binding', itemId);
  }

  /// Calls `POST /ipv6/dhcp-server/binding/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/binding/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/binding/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/binding/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/binding/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'address-lists', 'allow-dual-stack-queue', 'comment', 'dhcp-option', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/binding/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/binding/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/binding/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/binding/export` — export.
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
      '/ipv6/dhcp-server/binding/export',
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

  /// Calls `POST /ipv6/dhcp-server/binding/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/binding/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/binding/print` — print.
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

    /// Allowed: 'about', 'active-server', 'address', 'address-lists', 'allow-dual-stack-queue', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active-server', 'address', 'address-lists', 'allow-dual-stack-queue', …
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
      '/ipv6/dhcp-server/binding/print',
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

  /// Calls `POST /ipv6/dhcp-server/binding/reset` — reset.
  Future<RosResponse> reset({
    /// IPv6/0..128    (IPv6 prefix)
    String? address,

    /// string value
    String? addressLists,

    /// Allowed: 'no', 'yes'
    String? allowDualStackQueue,

    /// string value
    String? comment,
    String? dhcpOption,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// string value
    String? duid,

    /// Allowed: 'na', 'pd'
    String? iaType,
    String? iaid,

    /// Allowed: 'bottom', 'first'
    String? insertQueueBefore,

    /// time interval
    String? lifeTime,
    String? numbers,

    /// Allowed: 'none'
    String? parentQueue,
    String? prefixPool,

    /// Allowed: 'default', 'default-small', 'ethernet-default', 'hotspot-default', 'multi-queue-ethernet-default', …
    String? queueType,

    /// string value
    String? rateLimit,

    /// Allowed: 'all'
    String? server,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/binding/reset',
      params: <String, String>{
        'address': ?address,
        'address-lists': ?addressLists,
        'allow-dual-stack-queue': ?allowDualStackQueue,
        'comment': ?comment,
        'dhcp-option': ?dhcpOption,
        'disabled': ?disabled,
        'duid': ?duid,
        'ia-type': ?iaType,
        'iaid': ?iaid,
        'insert-queue-before': ?insertQueueBefore,
        'life-time': ?lifeTime,
        'numbers': ?numbers,
        'parent-queue': ?parentQueue,
        'prefix-pool': ?prefixPool,
        'queue-type': ?queueType,
        'rate-limit': ?rateLimit,
        'server': ?server,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/binding/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'allow-dual-stack-queue', 'insert-queue-before', 'parent-queue', 'queue-type'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/binding/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-server/binding/make-static`.
class Ipv6DhcpServerBindingMakeStaticEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpServerBindingMakeStaticEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/dhcp-server/binding/send-reconfigure`.
class Ipv6DhcpServerBindingSendReconfigureEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpServerBindingSendReconfigureEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/dhcp-server/option`.
class Ipv6DhcpServerOptionEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpServerOptionEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-server/option`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-server/option`.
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
      '/ipv6/dhcp-server/option',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-server/option/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/dhcp-server/option', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/dhcp-server/option`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? code,

    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-server/option', <String, String>{
      'code': ?code,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      'value': ?value,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-server/option/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? code,

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/dhcp-server/option', itemId, <String, String>{
      'code': ?code,
      'comment': ?comment,
      'name': ?name,
      'numbers': ?numbers,
      'value': ?value,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-server/option`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-server/option', itemId);
  }

  /// Calls `POST /ipv6/dhcp-server/option/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/option/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'code', 'comment', 'name', 'value'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/option/export` — export.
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
      '/ipv6/dhcp-server/option/export',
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

  /// Calls `POST /ipv6/dhcp-server/option/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/option/print` — print.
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

    /// Allowed: 'about', 'code', 'comment', 'name', 'raw-value', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'code', 'comment', 'name', 'raw-value', …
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
      '/ipv6/dhcp-server/option/print',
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

  /// Calls `POST /ipv6/dhcp-server/option/reset` — reset.
  Future<RosResponse> reset({
    String? code,

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,

    /// string value
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/reset',
      params: <String, String>{
        'code': ?code,
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        'value': ?value,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/dhcp-server/option/sets`.
class Ipv6DhcpServerOptionSetsEndpoint {
  final MikrotikClient _client;
  const Ipv6DhcpServerOptionSetsEndpoint(this._client);

  /// Lists all records from `/ipv6/dhcp-server/option/sets`.
  ///
  /// Equivalent to `GET /ipv6/dhcp-server/option/sets`.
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
      '/ipv6/dhcp-server/option/sets',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/dhcp-server/option/sets/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/ipv6/dhcp-server/option/sets',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/ipv6/dhcp-server/option/sets`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// string value
    String? comment,
    String? copyFrom,

    /// string value
    String? name,
    String? options,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/dhcp-server/option/sets', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'name': ?name,
      'options': ?options,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/dhcp-server/option/sets/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    String? options,
    Map<String, String> extra = const {},
  }) {
    return _client
        .set('/ipv6/dhcp-server/option/sets', itemId, <String, String>{
          'comment': ?comment,
          'name': ?name,
          'numbers': ?numbers,
          'options': ?options,
          ...extra,
        });
  }

  /// Removes the record with [itemId] from `/ipv6/dhcp-server/option/sets`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/dhcp-server/option/sets', itemId);
  }

  /// Calls `POST /ipv6/dhcp-server/option/sets/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/sets/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/option/sets/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'name', 'options'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/sets/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/dhcp-server/option/sets/export` — export.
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
      '/ipv6/dhcp-server/option/sets/export',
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

  /// Calls `POST /ipv6/dhcp-server/option/sets/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/sets/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/dhcp-server/option/sets/print` — print.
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

    /// Allowed: 'about', 'comment', 'name', 'options'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'comment', 'name', 'options'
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
      '/ipv6/dhcp-server/option/sets/print',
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

  /// Calls `POST /ipv6/dhcp-server/option/sets/reset` — reset.
  Future<RosResponse> reset({
    /// string value
    String? comment,

    /// string value
    String? name,
    String? numbers,
    String? options,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/dhcp-server/option/sets/reset',
      params: <String, String>{
        'comment': ?comment,
        'name': ?name,
        'numbers': ?numbers,
        'options': ?options,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/firewall`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallEndpoint(this._client);

  /// Calls `POST /ipv6/firewall/export` — export.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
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
      '/ipv6/firewall/export',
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

/// Typed endpoints for `/ipv6/firewall/address-list`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallAddressListEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallAddressListEndpoint(this._client);

  /// Lists all records from `/ipv6/firewall/address-list`.
  ///
  /// Equivalent to `GET /ipv6/firewall/address-list`.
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
      '/ipv6/firewall/address-list',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/firewall/address-list/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get(
      '/ipv6/firewall/address-list',
      itemId,
      proplist: proplist,
    );
  }

  /// Creates a new record at `/ipv6/firewall/address-list`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// IPv6/0..128    (IPv6 prefix)
    String? address,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? dynamic$,
    String? list,

    /// time interval
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/firewall/address-list', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dynamic': ?dynamic$,
      'list': ?list,
      'timeout': ?timeout,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/firewall/address-list/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// IPv6/0..128    (IPv6 prefix)
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? dynamic$,
    String? list,
    String? numbers,

    /// time interval
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/firewall/address-list', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'disabled': ?disabled,
      'dynamic': ?dynamic$,
      'list': ?list,
      'numbers': ?numbers,
      'timeout': ?timeout,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/firewall/address-list`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/firewall/address-list', itemId);
  }

  /// Calls `POST /ipv6/firewall/address-list/comment` — comment.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/address-list/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/address-list/disable` — disable.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/address-list/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/address-list/edit` — edit.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'comment', 'dynamic', 'list', 'timeout'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/address-list/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/address-list/enable` — enable.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/address-list/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/address-list/export` — export.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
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
      '/ipv6/firewall/address-list/export',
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

  /// Calls `POST /ipv6/firewall/address-list/find` — find.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/address-list/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/address-list/print` — print.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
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

    /// Allowed: 'about', 'address', 'comment', 'creation-time', 'disabled', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'comment', 'creation-time', 'disabled', …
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
      '/ipv6/firewall/address-list/print',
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

  /// Calls `POST /ipv6/firewall/address-list/reset` — reset.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> reset({
    /// IPv6/0..128    (IPv6 prefix)
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'no', 'yes'
    String? dynamic$,
    String? list,
    String? numbers,

    /// time interval
    String? timeout,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/address-list/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'disabled': ?disabled,
        'dynamic': ?dynamic$,
        'list': ?list,
        'numbers': ?numbers,
        'timeout': ?timeout,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/firewall/connection`.
///
/// See: [RouterOS Manual — Connection tracking](https://help.mikrotik.com/docs/spaces/ROS/pages/130220087/Connection%2Btracking)
class Ipv6FirewallConnectionEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallConnectionEndpoint(this._client);

  /// Lists all records from `/ipv6/firewall/connection`.
  ///
  /// Equivalent to `GET /ipv6/firewall/connection`.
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
      '/ipv6/firewall/connection',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/firewall/connection/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/firewall/connection', itemId, proplist: proplist);
  }

  /// Removes the record with [itemId] from `/ipv6/firewall/connection`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/firewall/connection', itemId);
  }

  /// Calls `POST /ipv6/firewall/connection/find` — find.
  ///
  /// See: [RouterOS Manual — Connection tracking](https://help.mikrotik.com/docs/spaces/ROS/pages/130220087/Connection%2Btracking)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/connection/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/connection/print` — print.
  ///
  /// See: [RouterOS Manual — Connection tracking](https://help.mikrotik.com/docs/spaces/ROS/pages/130220087/Connection%2Btracking)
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

    /// Allowed: 'about', 'assured', 'confirmed', 'connection-mark', 'connection-type', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'assured', 'confirmed', 'connection-mark', 'connection-type', …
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
      '/ipv6/firewall/connection/print',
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

/// Typed endpoints for `/ipv6/firewall/filter`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallFilterEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallFilterEndpoint(this._client);

  /// Lists all records from `/ipv6/firewall/filter`.
  ///
  /// Equivalent to `GET /ipv6/firewall/filter`.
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
      '/ipv6/firewall/filter',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/firewall/filter/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/firewall/filter', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/firewall/filter`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'drop', 'fasttrack-connection', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'forward', 'input', 'output'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!', 'srcnat', 'dstnat'
    String? connectionNatState,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'forward', 'input', 'output'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,
    String? placeBefore,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: 'icmp-address-unreachable', 'icmp-admin-prohibited', 'icmp-err-src-routing-header', 'icmp-headers-too-long', 'icmp-no-route', …
    String? rejectWith,

    /// Allowed: '!', 'main'
    String? routingMark,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/firewall/filter', <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'connection-bytes': ?connectionBytes,
      'connection-limit': ?connectionLimit,
      'connection-mark': ?connectionMark,
      'connection-nat-state': ?connectionNatState,
      'connection-rate': ?connectionRate,
      'connection-state': ?connectionState,
      'connection-type': ?connectionType,
      'content': ?content,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'nth': ?nth,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'per-connection-classifier': ?perConnectionClassifier,
      'place-before': ?placeBefore,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'reject-with': ?rejectWith,
      'routing-mark': ?routingMark,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'tls-host': ?tlsHost,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/firewall/filter/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'drop', 'fasttrack-connection', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'forward', 'input', 'output'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!', 'srcnat', 'dstnat'
    String? connectionNatState,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'forward', 'input', 'output'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: 'icmp-address-unreachable', 'icmp-admin-prohibited', 'icmp-err-src-routing-header', 'icmp-headers-too-long', 'icmp-no-route', …
    String? rejectWith,

    /// Allowed: '!', 'main'
    String? routingMark,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/firewall/filter', itemId, <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'connection-bytes': ?connectionBytes,
      'connection-limit': ?connectionLimit,
      'connection-mark': ?connectionMark,
      'connection-nat-state': ?connectionNatState,
      'connection-rate': ?connectionRate,
      'connection-state': ?connectionState,
      'connection-type': ?connectionType,
      'content': ?content,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'nth': ?nth,
      'numbers': ?numbers,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'per-connection-classifier': ?perConnectionClassifier,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'reject-with': ?rejectWith,
      'routing-mark': ?routingMark,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'tls-host': ?tlsHost,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/firewall/filter`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/firewall/filter', itemId);
  }

  /// Calls `POST /ipv6/firewall/filter/comment` — comment.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/filter/disable` — disable.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/filter/edit` — edit.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'address-list', 'address-list-timeout', 'chain', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/filter/enable` — enable.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/filter/export` — export.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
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
      '/ipv6/firewall/filter/export',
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

  /// Calls `POST /ipv6/firewall/filter/find` — find.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/filter/move` — move.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/filter/print` — print.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> print({
    String? append,
    String? asValue,

    /// Allowed: 'forward', 'input', 'output'
    String? chain,
    String? comments,
    String? countOnly,
    String? detail,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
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
      '/ipv6/firewall/filter/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'chain': ?chain,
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

  /// Calls `POST /ipv6/firewall/filter/reset` — reset.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> reset({
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'drop', 'fasttrack-connection', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'forward', 'input', 'output'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!', 'srcnat', 'dstnat'
    String? connectionNatState,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'forward', 'input', 'output'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: 'icmp-address-unreachable', 'icmp-admin-prohibited', 'icmp-err-src-routing-header', 'icmp-headers-too-long', 'icmp-no-route', …
    String? rejectWith,

    /// Allowed: '!', 'main'
    String? routingMark,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/reset',
      params: <String, String>{
        'action': ?action,
        'address-list': ?addressList,
        'address-list-timeout': ?addressListTimeout,
        'chain': ?chain,
        'comment': ?comment,
        'connection-bytes': ?connectionBytes,
        'connection-limit': ?connectionLimit,
        'connection-mark': ?connectionMark,
        'connection-nat-state': ?connectionNatState,
        'connection-rate': ?connectionRate,
        'connection-state': ?connectionState,
        'connection-type': ?connectionType,
        'content': ?content,
        'disabled': ?disabled,
        'dscp': ?dscp,
        'dst-address': ?dstAddress,
        'dst-address-list': ?dstAddressList,
        'dst-address-type': ?dstAddressType,
        'dst-limit': ?dstLimit,
        'dst-port': ?dstPort,
        'headers': ?headers,
        'hop-limit': ?hopLimit,
        'icmp-options': ?icmpOptions,
        'in-bridge-port': ?inBridgePort,
        'in-bridge-port-list': ?inBridgePortList,
        'in-interface': ?inInterface,
        'in-interface-list': ?inInterfaceList,
        'ingress-priority': ?ingressPriority,
        'ipsec-policy': ?ipsecPolicy,
        'jump-target': ?jumpTarget,
        'limit': ?limit,
        'log': ?log,
        'log-prefix': ?logPrefix,
        'nth': ?nth,
        'numbers': ?numbers,
        'out-bridge-port': ?outBridgePort,
        'out-bridge-port-list': ?outBridgePortList,
        'out-interface': ?outInterface,
        'out-interface-list': ?outInterfaceList,
        'packet-mark': ?packetMark,
        'packet-size': ?packetSize,
        'per-connection-classifier': ?perConnectionClassifier,
        'port': ?port,
        'priority': ?priority,
        'protocol': ?protocol,
        'random': ?random,
        'reject-with': ?rejectWith,
        'routing-mark': ?routingMark,
        'src-address': ?srcAddress,
        'src-address-list': ?srcAddressList,
        'src-address-type': ?srcAddressType,
        'src-mac-address': ?srcMacAddress,
        'src-port': ?srcPort,
        'tcp-flags': ?tcpFlags,
        'tcp-mss': ?tcpMss,
        'time': ?time,
        'tls-host': ?tlsHost,
        'tos': ?tos,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/filter/unset` — unset.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'connection-bytes', 'connection-limit', 'connection-mark', 'connection-nat-state', 'connection-rate', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/filter/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/firewall/filter/reset-counters`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallFilterResetCountersEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallFilterResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/firewall/filter/reset-counters-all`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallFilterResetCountersAllEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallFilterResetCountersAllEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/firewall/mangle`.
///
/// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
class Ipv6FirewallMangleEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallMangleEndpoint(this._client);

  /// Lists all records from `/ipv6/firewall/mangle`.
  ///
  /// Equivalent to `GET /ipv6/firewall/mangle`.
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
      '/ipv6/firewall/mangle',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/firewall/mangle/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/firewall/mangle', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/firewall/mangle`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// change-dscp - change the Differentiated Services Code Point (DSCP) field value specified by the new-dscp parameter change-mss - change the Maximum Segment Size field value of the packet to a value specified by the new-mss parameterchange-ttl - change the Time to Live field value of the packet to a value specified by the new-ttl parameterclear-df - clear 'Do Not Fragment' Flagfasttrack-connection - shows fasttrack counters, useful for statistics. After a packet is matched it is passed to the next rule in the list, similar as passthroughmark-connection - place a mark specified by the new-connection-mark parameter on the entire connection that matches the rulemark-packet - place a mark specified by the new-packet-mark parameter on a packet that matches the rulemark-routing - place a mark specified by the new-routing-mark parameter on a packet. This kind of mark is used for policy routing purposes only. Do not apply any other routing marks besides "main" for the packets processed by FastTrack, since FastTrack can only work in the main routing table.route - forces packets to a specific gateway IP by ignoring normal routing decisions (prerouting chain only)set-priority - set priority specified by the new-priority parameter on the packets sent out through a link that is capable of transporting priority (VLAN or WMM-enabled wireless interface). Read moresniff-pc - send a packet to a remote RouterOS CALEA server. After a packet is matched it is passed to the next rule in the list, similar as passthroughsniff-tzsp - send a packet to a remote TZSP compatible system (such as Wireshark). Set remote target with sniff-target and sniff-target-port parameters (Wireshark recommends port 37008). After a packet is matched it is passed to the next rule in the list, similar as passthroughstrip-ipv4-options - strip IPv4 option fields from IP header, the action does not actually remove IPv4 options but rather replaces all option octets with NOP, further matcher with ipv4-options=any will still match the packet.
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'change-dscp', 'change-hop-limit', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'forward', 'input', 'output', 'postrouting', 'prerouting'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!', 'srcnat', 'dstnat'
    String? connectionNatState,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// IPv6/0..128    (IPv6 prefix)
    String? dstPrefix,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'forward', 'input', 'output', 'postrouting', 'prerouting'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: 'no-mark'
    String? newConnectionMark,

    /// Sets a new DSCP value for a packet
    String? newDscp,

    /// Allowed: 'decrement', 'increment', 'set'
    String? newHopLimit,

    /// Sets a new MSS for a packet.Clamp-to-pmtu feature sets (DF) bit in the IP header to dynamically discover the PMTU of a path. Host sends all datagrams on that path with the DF bit set until receives ICMP Destination Unreachable messages with a code meaning "fragmentation needed and DF set". Upon receipt of such a message, the source host reduces its assumed PMTU for the path.
    /// Allowed: 'clamp-to-pmtu'
    String? newMss,

    /// Sets a new packet-mark value
    /// Allowed: 'no-mark'
    String? newPacketMark,

    /// Sets a new priority for a packet. This can be the VLAN, WMM, DSCP or MPLS EXP priority Read more. This property can also be used to set an internal priority.
    /// Allowed: 'from-dscp', 'from-dscp-high-3-bits', 'from-ingress'
    String? newPriority,

    /// Sets a new routing-mark value (in RouterOS v7 routing mark must be created before as a new Routing table)
    /// Allowed: 'main'
    String? newRoutingMark,

    /// Allowed: '!'
    String? nth,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Whether passthrough is enabled for the rule
    /// Allowed: 'no', 'yes'
    String? passthrough,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,
    String? placeBefore,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!', 'main'
    String? routingMark,
    String? sniffId,

    /// A.B.C.D    (IP address)
    String? sniffTarget,
    String? sniffTargetPort,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// IPv6/0..128    (IPv6 prefix)
    String? srcPrefix,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/firewall/mangle', <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'connection-bytes': ?connectionBytes,
      'connection-limit': ?connectionLimit,
      'connection-mark': ?connectionMark,
      'connection-nat-state': ?connectionNatState,
      'connection-rate': ?connectionRate,
      'connection-state': ?connectionState,
      'connection-type': ?connectionType,
      'content': ?content,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'dst-prefix': ?dstPrefix,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'new-connection-mark': ?newConnectionMark,
      'new-dscp': ?newDscp,
      'new-hop-limit': ?newHopLimit,
      'new-mss': ?newMss,
      'new-packet-mark': ?newPacketMark,
      'new-priority': ?newPriority,
      'new-routing-mark': ?newRoutingMark,
      'nth': ?nth,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'passthrough': ?passthrough,
      'per-connection-classifier': ?perConnectionClassifier,
      'place-before': ?placeBefore,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'routing-mark': ?routingMark,
      'sniff-id': ?sniffId,
      'sniff-target': ?sniffTarget,
      'sniff-target-port': ?sniffTargetPort,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'src-prefix': ?srcPrefix,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'tls-host': ?tlsHost,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/firewall/mangle/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// change-dscp - change the Differentiated Services Code Point (DSCP) field value specified by the new-dscp parameter change-mss - change the Maximum Segment Size field value of the packet to a value specified by the new-mss parameterchange-ttl - change the Time to Live field value of the packet to a value specified by the new-ttl parameterclear-df - clear 'Do Not Fragment' Flagfasttrack-connection - shows fasttrack counters, useful for statistics. After a packet is matched it is passed to the next rule in the list, similar as passthroughmark-connection - place a mark specified by the new-connection-mark parameter on the entire connection that matches the rulemark-packet - place a mark specified by the new-packet-mark parameter on a packet that matches the rulemark-routing - place a mark specified by the new-routing-mark parameter on a packet. This kind of mark is used for policy routing purposes only. Do not apply any other routing marks besides "main" for the packets processed by FastTrack, since FastTrack can only work in the main routing table.route - forces packets to a specific gateway IP by ignoring normal routing decisions (prerouting chain only)set-priority - set priority specified by the new-priority parameter on the packets sent out through a link that is capable of transporting priority (VLAN or WMM-enabled wireless interface). Read moresniff-pc - send a packet to a remote RouterOS CALEA server. After a packet is matched it is passed to the next rule in the list, similar as passthroughsniff-tzsp - send a packet to a remote TZSP compatible system (such as Wireshark). Set remote target with sniff-target and sniff-target-port parameters (Wireshark recommends port 37008). After a packet is matched it is passed to the next rule in the list, similar as passthroughstrip-ipv4-options - strip IPv4 option fields from IP header, the action does not actually remove IPv4 options but rather replaces all option octets with NOP, further matcher with ipv4-options=any will still match the packet.
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'change-dscp', 'change-hop-limit', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'forward', 'input', 'output', 'postrouting', 'prerouting'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!', 'srcnat', 'dstnat'
    String? connectionNatState,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// IPv6/0..128    (IPv6 prefix)
    String? dstPrefix,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'forward', 'input', 'output', 'postrouting', 'prerouting'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: 'no-mark'
    String? newConnectionMark,

    /// Sets a new DSCP value for a packet
    String? newDscp,

    /// Allowed: 'decrement', 'increment', 'set'
    String? newHopLimit,

    /// Sets a new MSS for a packet.Clamp-to-pmtu feature sets (DF) bit in the IP header to dynamically discover the PMTU of a path. Host sends all datagrams on that path with the DF bit set until receives ICMP Destination Unreachable messages with a code meaning "fragmentation needed and DF set". Upon receipt of such a message, the source host reduces its assumed PMTU for the path.
    /// Allowed: 'clamp-to-pmtu'
    String? newMss,

    /// Sets a new packet-mark value
    /// Allowed: 'no-mark'
    String? newPacketMark,

    /// Sets a new priority for a packet. This can be the VLAN, WMM, DSCP or MPLS EXP priority Read more. This property can also be used to set an internal priority.
    /// Allowed: 'from-dscp', 'from-dscp-high-3-bits', 'from-ingress'
    String? newPriority,

    /// Sets a new routing-mark value (in RouterOS v7 routing mark must be created before as a new Routing table)
    /// Allowed: 'main'
    String? newRoutingMark,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Whether passthrough is enabled for the rule
    /// Allowed: 'no', 'yes'
    String? passthrough,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!', 'main'
    String? routingMark,
    String? sniffId,

    /// A.B.C.D    (IP address)
    String? sniffTarget,
    String? sniffTargetPort,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// IPv6/0..128    (IPv6 prefix)
    String? srcPrefix,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/firewall/mangle', itemId, <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'connection-bytes': ?connectionBytes,
      'connection-limit': ?connectionLimit,
      'connection-mark': ?connectionMark,
      'connection-nat-state': ?connectionNatState,
      'connection-rate': ?connectionRate,
      'connection-state': ?connectionState,
      'connection-type': ?connectionType,
      'content': ?content,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'dst-prefix': ?dstPrefix,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'new-connection-mark': ?newConnectionMark,
      'new-dscp': ?newDscp,
      'new-hop-limit': ?newHopLimit,
      'new-mss': ?newMss,
      'new-packet-mark': ?newPacketMark,
      'new-priority': ?newPriority,
      'new-routing-mark': ?newRoutingMark,
      'nth': ?nth,
      'numbers': ?numbers,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'passthrough': ?passthrough,
      'per-connection-classifier': ?perConnectionClassifier,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'routing-mark': ?routingMark,
      'sniff-id': ?sniffId,
      'sniff-target': ?sniffTarget,
      'sniff-target-port': ?sniffTargetPort,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'src-prefix': ?srcPrefix,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'tls-host': ?tlsHost,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/firewall/mangle`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/firewall/mangle', itemId);
  }

  /// Calls `POST /ipv6/firewall/mangle/comment` — comment.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/mangle/disable` — disable.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/mangle/edit` — edit.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'address-list', 'address-list-timeout', 'chain', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/mangle/enable` — enable.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/mangle/export` — export.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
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
      '/ipv6/firewall/mangle/export',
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

  /// Calls `POST /ipv6/firewall/mangle/find` — find.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/mangle/move` — move.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/mangle/print` — print.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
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

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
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
      '/ipv6/firewall/mangle/print',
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

  /// Calls `POST /ipv6/firewall/mangle/reset` — reset.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> reset({
    /// change-dscp - change the Differentiated Services Code Point (DSCP) field value specified by the new-dscp parameter change-mss - change the Maximum Segment Size field value of the packet to a value specified by the new-mss parameterchange-ttl - change the Time to Live field value of the packet to a value specified by the new-ttl parameterclear-df - clear 'Do Not Fragment' Flagfasttrack-connection - shows fasttrack counters, useful for statistics. After a packet is matched it is passed to the next rule in the list, similar as passthroughmark-connection - place a mark specified by the new-connection-mark parameter on the entire connection that matches the rulemark-packet - place a mark specified by the new-packet-mark parameter on a packet that matches the rulemark-routing - place a mark specified by the new-routing-mark parameter on a packet. This kind of mark is used for policy routing purposes only. Do not apply any other routing marks besides "main" for the packets processed by FastTrack, since FastTrack can only work in the main routing table.route - forces packets to a specific gateway IP by ignoring normal routing decisions (prerouting chain only)set-priority - set priority specified by the new-priority parameter on the packets sent out through a link that is capable of transporting priority (VLAN or WMM-enabled wireless interface). Read moresniff-pc - send a packet to a remote RouterOS CALEA server. After a packet is matched it is passed to the next rule in the list, similar as passthroughsniff-tzsp - send a packet to a remote TZSP compatible system (such as Wireshark). Set remote target with sniff-target and sniff-target-port parameters (Wireshark recommends port 37008). After a packet is matched it is passed to the next rule in the list, similar as passthroughstrip-ipv4-options - strip IPv4 option fields from IP header, the action does not actually remove IPv4 options but rather replaces all option octets with NOP, further matcher with ipv4-options=any will still match the packet.
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'change-dscp', 'change-hop-limit', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'forward', 'input', 'output', 'postrouting', 'prerouting'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!', 'srcnat', 'dstnat'
    String? connectionNatState,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// IPv6/0..128    (IPv6 prefix)
    String? dstPrefix,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'forward', 'input', 'output', 'postrouting', 'prerouting'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: 'no-mark'
    String? newConnectionMark,

    /// Sets a new DSCP value for a packet
    String? newDscp,

    /// Allowed: 'decrement', 'increment', 'set'
    String? newHopLimit,

    /// Sets a new MSS for a packet.Clamp-to-pmtu feature sets (DF) bit in the IP header to dynamically discover the PMTU of a path. Host sends all datagrams on that path with the DF bit set until receives ICMP Destination Unreachable messages with a code meaning "fragmentation needed and DF set". Upon receipt of such a message, the source host reduces its assumed PMTU for the path.
    /// Allowed: 'clamp-to-pmtu'
    String? newMss,

    /// Sets a new packet-mark value
    /// Allowed: 'no-mark'
    String? newPacketMark,

    /// Sets a new priority for a packet. This can be the VLAN, WMM, DSCP or MPLS EXP priority Read more. This property can also be used to set an internal priority.
    /// Allowed: 'from-dscp', 'from-dscp-high-3-bits', 'from-ingress'
    String? newPriority,

    /// Sets a new routing-mark value (in RouterOS v7 routing mark must be created before as a new Routing table)
    /// Allowed: 'main'
    String? newRoutingMark,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Whether passthrough is enabled for the rule
    /// Allowed: 'no', 'yes'
    String? passthrough,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!', 'main'
    String? routingMark,
    String? sniffId,

    /// A.B.C.D    (IP address)
    String? sniffTarget,
    String? sniffTargetPort,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// IPv6/0..128    (IPv6 prefix)
    String? srcPrefix,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/reset',
      params: <String, String>{
        'action': ?action,
        'address-list': ?addressList,
        'address-list-timeout': ?addressListTimeout,
        'chain': ?chain,
        'comment': ?comment,
        'connection-bytes': ?connectionBytes,
        'connection-limit': ?connectionLimit,
        'connection-mark': ?connectionMark,
        'connection-nat-state': ?connectionNatState,
        'connection-rate': ?connectionRate,
        'connection-state': ?connectionState,
        'connection-type': ?connectionType,
        'content': ?content,
        'disabled': ?disabled,
        'dscp': ?dscp,
        'dst-address': ?dstAddress,
        'dst-address-list': ?dstAddressList,
        'dst-address-type': ?dstAddressType,
        'dst-limit': ?dstLimit,
        'dst-port': ?dstPort,
        'dst-prefix': ?dstPrefix,
        'headers': ?headers,
        'hop-limit': ?hopLimit,
        'icmp-options': ?icmpOptions,
        'in-bridge-port': ?inBridgePort,
        'in-bridge-port-list': ?inBridgePortList,
        'in-interface': ?inInterface,
        'in-interface-list': ?inInterfaceList,
        'ingress-priority': ?ingressPriority,
        'ipsec-policy': ?ipsecPolicy,
        'jump-target': ?jumpTarget,
        'limit': ?limit,
        'log': ?log,
        'log-prefix': ?logPrefix,
        'new-connection-mark': ?newConnectionMark,
        'new-dscp': ?newDscp,
        'new-hop-limit': ?newHopLimit,
        'new-mss': ?newMss,
        'new-packet-mark': ?newPacketMark,
        'new-priority': ?newPriority,
        'new-routing-mark': ?newRoutingMark,
        'nth': ?nth,
        'numbers': ?numbers,
        'out-bridge-port': ?outBridgePort,
        'out-bridge-port-list': ?outBridgePortList,
        'out-interface': ?outInterface,
        'out-interface-list': ?outInterfaceList,
        'packet-mark': ?packetMark,
        'packet-size': ?packetSize,
        'passthrough': ?passthrough,
        'per-connection-classifier': ?perConnectionClassifier,
        'port': ?port,
        'priority': ?priority,
        'protocol': ?protocol,
        'random': ?random,
        'routing-mark': ?routingMark,
        'sniff-id': ?sniffId,
        'sniff-target': ?sniffTarget,
        'sniff-target-port': ?sniffTargetPort,
        'src-address': ?srcAddress,
        'src-address-list': ?srcAddressList,
        'src-address-type': ?srcAddressType,
        'src-mac-address': ?srcMacAddress,
        'src-port': ?srcPort,
        'src-prefix': ?srcPrefix,
        'tcp-flags': ?tcpFlags,
        'tcp-mss': ?tcpMss,
        'time': ?time,
        'tls-host': ?tlsHost,
        'tos': ?tos,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/mangle/unset` — unset.
  ///
  /// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'connection-bytes', 'connection-limit', 'connection-mark', 'connection-nat-state', 'connection-rate', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/mangle/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/firewall/mangle/reset-counters`.
///
/// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
class Ipv6FirewallMangleResetCountersEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallMangleResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/firewall/mangle/reset-counters-all`.
///
/// See: [RouterOS Manual — Mangle](https://help.mikrotik.com/docs/spaces/ROS/pages/48660587/Mangle)
class Ipv6FirewallMangleResetCountersAllEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallMangleResetCountersAllEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/firewall/nat`.
///
/// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
class Ipv6FirewallNatEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallNatEndpoint(this._client);

  /// Lists all records from `/ipv6/firewall/nat`.
  ///
  /// Equivalent to `GET /ipv6/firewall/nat`.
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
    return _client.print('/ipv6/firewall/nat', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/firewall/nat/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/firewall/nat', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/firewall/nat`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// dst-nat - replaces the destination address and/or port of an IP packet with values specified by to-addresses and to-ports parametersmasquerade - replaces the source port of an IP packet with one specified by to-ports parameter and replace the source address of an IP packet to the IP determined by the routing facility. netmap - creates a static 1:1 mapping of one set of IP addresses to another one. Often used to distribute public IP addresses to hosts on private networksredirect - replaces the destination port of an IP packet with one specified by to-ports parameter and destination address to the address of the virtual or physical incoming interface (interface that recieved the packet).same - gives a particular client the same source/destination IP address from a supplied range for each connection. This is most frequently used for services that expect the same client address for multiple connections from the same client. IPv4 onlysrc-nat - replaces the source address of an IP packet with values specified by to-addresses and to-ports parametersendpoint-independent-nat - uses endpoint-independent mapping and filtering. Works only with UDP protocol. IPv4 only.socksify - routes traffic specified by firewall rules through SOCKS proxy server. Requires socks5-server and socks5-port parameters or socksify-service parameter.(relevant socksify information)
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'dst-nat', 'jump', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'dstnat', 'input', 'output', 'srcnat'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'dstnat', 'input', 'output', 'srcnat'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,
    String? placeBefore,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!', 'main'
    String? routingMark,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// IPv6/0..128    (IPv6 prefix)
    String? toAddress,

    /// Replace the original port with the specified one. Applicable if action is dst-nat, redirect, masquerade, netmap, same, src-nat
    String? toPorts,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/firewall/nat', <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'connection-bytes': ?connectionBytes,
      'connection-limit': ?connectionLimit,
      'connection-mark': ?connectionMark,
      'connection-rate': ?connectionRate,
      'connection-state': ?connectionState,
      'connection-type': ?connectionType,
      'content': ?content,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'nth': ?nth,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'per-connection-classifier': ?perConnectionClassifier,
      'place-before': ?placeBefore,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'routing-mark': ?routingMark,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'to-address': ?toAddress,
      'to-ports': ?toPorts,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/firewall/nat/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// dst-nat - replaces the destination address and/or port of an IP packet with values specified by to-addresses and to-ports parametersmasquerade - replaces the source port of an IP packet with one specified by to-ports parameter and replace the source address of an IP packet to the IP determined by the routing facility. netmap - creates a static 1:1 mapping of one set of IP addresses to another one. Often used to distribute public IP addresses to hosts on private networksredirect - replaces the destination port of an IP packet with one specified by to-ports parameter and destination address to the address of the virtual or physical incoming interface (interface that recieved the packet).same - gives a particular client the same source/destination IP address from a supplied range for each connection. This is most frequently used for services that expect the same client address for multiple connections from the same client. IPv4 onlysrc-nat - replaces the source address of an IP packet with values specified by to-addresses and to-ports parametersendpoint-independent-nat - uses endpoint-independent mapping and filtering. Works only with UDP protocol. IPv4 only.socksify - routes traffic specified by firewall rules through SOCKS proxy server. Requires socks5-server and socks5-port parameters or socksify-service parameter.(relevant socksify information)
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'dst-nat', 'jump', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'dstnat', 'input', 'output', 'srcnat'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'dstnat', 'input', 'output', 'srcnat'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!', 'main'
    String? routingMark,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// IPv6/0..128    (IPv6 prefix)
    String? toAddress,

    /// Replace the original port with the specified one. Applicable if action is dst-nat, redirect, masquerade, netmap, same, src-nat
    String? toPorts,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/firewall/nat', itemId, <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'connection-bytes': ?connectionBytes,
      'connection-limit': ?connectionLimit,
      'connection-mark': ?connectionMark,
      'connection-rate': ?connectionRate,
      'connection-state': ?connectionState,
      'connection-type': ?connectionType,
      'content': ?content,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'nth': ?nth,
      'numbers': ?numbers,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'per-connection-classifier': ?perConnectionClassifier,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'routing-mark': ?routingMark,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'to-address': ?toAddress,
      'to-ports': ?toPorts,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/firewall/nat`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/firewall/nat', itemId);
  }

  /// Calls `POST /ipv6/firewall/nat/comment` — comment.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/nat/disable` — disable.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/nat/edit` — edit.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'address-list', 'address-list-timeout', 'chain', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/nat/enable` — enable.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/nat/export` — export.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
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
      '/ipv6/firewall/nat/export',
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

  /// Calls `POST /ipv6/firewall/nat/find` — find.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/nat/move` — move.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/nat/print` — print.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> print({
    String? append,
    String? asValue,
    String? comments,
    String? countOnly,
    String? detail,
    String? dynamic$,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? follow,
    String? followOnly,
    String? from,

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
    String? proplist,
    String? showIds,
    String? static$,
    String? stats,
    String? terse,
    String? timestamp,
    String? valueList,
    String? where,
    String? withoutPaging,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/print',
      params: <String, String>{
        'append': ?append,
        'as-value': ?asValue,
        'comments': ?comments,
        'count-only': ?countOnly,
        'detail': ?detail,
        'dynamic': ?dynamic$,
        'file': ?file,
        'follow': ?follow,
        'follow-only': ?followOnly,
        'from': ?from,
        'group-by': ?groupBy,
        'interval': ?interval,
        'on-event': ?onEvent,
        'proplist': ?proplist,
        'show-ids': ?showIds,
        'static': ?static$,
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

  /// Calls `POST /ipv6/firewall/nat/reset` — reset.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> reset({
    /// dst-nat - replaces the destination address and/or port of an IP packet with values specified by to-addresses and to-ports parametersmasquerade - replaces the source port of an IP packet with one specified by to-ports parameter and replace the source address of an IP packet to the IP determined by the routing facility. netmap - creates a static 1:1 mapping of one set of IP addresses to another one. Often used to distribute public IP addresses to hosts on private networksredirect - replaces the destination port of an IP packet with one specified by to-ports parameter and destination address to the address of the virtual or physical incoming interface (interface that recieved the packet).same - gives a particular client the same source/destination IP address from a supplied range for each connection. This is most frequently used for services that expect the same client address for multiple connections from the same client. IPv4 onlysrc-nat - replaces the source address of an IP packet with values specified by to-addresses and to-ports parametersendpoint-independent-nat - uses endpoint-independent mapping and filtering. Works only with UDP protocol. IPv4 only.socksify - routes traffic specified by firewall rules through SOCKS proxy server. Requires socks5-server and socks5-port parameters or socksify-service parameter.(relevant socksify information)
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'dst-nat', 'jump', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'dstnat', 'input', 'output', 'srcnat'
    String? chain,

    /// string value
    String? comment,
    String? connectionBytes,

    /// Allowed: '!'
    String? connectionLimit,

    /// Allowed: '!', 'no-mark'
    String? connectionMark,

    /// Allowed: '!'
    String? connectionRate,

    /// Allowed: '!', 'invalid', 'established', 'related', 'new', …
    String? connectionState,

    /// Allowed: '!', 'ftp', 'h323', 'irc', 'pptp', …
    String? connectionType,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'dstnat', 'input', 'output', 'srcnat'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!', 'main'
    String? routingMark,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// IPv6/0..128    (IPv6 prefix)
    String? toAddress,

    /// Replace the original port with the specified one. Applicable if action is dst-nat, redirect, masquerade, netmap, same, src-nat
    String? toPorts,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/reset',
      params: <String, String>{
        'action': ?action,
        'address-list': ?addressList,
        'address-list-timeout': ?addressListTimeout,
        'chain': ?chain,
        'comment': ?comment,
        'connection-bytes': ?connectionBytes,
        'connection-limit': ?connectionLimit,
        'connection-mark': ?connectionMark,
        'connection-rate': ?connectionRate,
        'connection-state': ?connectionState,
        'connection-type': ?connectionType,
        'content': ?content,
        'disabled': ?disabled,
        'dscp': ?dscp,
        'dst-address': ?dstAddress,
        'dst-address-list': ?dstAddressList,
        'dst-address-type': ?dstAddressType,
        'dst-limit': ?dstLimit,
        'dst-port': ?dstPort,
        'headers': ?headers,
        'hop-limit': ?hopLimit,
        'icmp-options': ?icmpOptions,
        'in-bridge-port': ?inBridgePort,
        'in-bridge-port-list': ?inBridgePortList,
        'in-interface': ?inInterface,
        'in-interface-list': ?inInterfaceList,
        'ingress-priority': ?ingressPriority,
        'ipsec-policy': ?ipsecPolicy,
        'jump-target': ?jumpTarget,
        'limit': ?limit,
        'log': ?log,
        'log-prefix': ?logPrefix,
        'nth': ?nth,
        'numbers': ?numbers,
        'out-bridge-port': ?outBridgePort,
        'out-bridge-port-list': ?outBridgePortList,
        'out-interface': ?outInterface,
        'out-interface-list': ?outInterfaceList,
        'packet-mark': ?packetMark,
        'packet-size': ?packetSize,
        'per-connection-classifier': ?perConnectionClassifier,
        'port': ?port,
        'priority': ?priority,
        'protocol': ?protocol,
        'random': ?random,
        'routing-mark': ?routingMark,
        'src-address': ?srcAddress,
        'src-address-list': ?srcAddressList,
        'src-address-type': ?srcAddressType,
        'src-mac-address': ?srcMacAddress,
        'src-port': ?srcPort,
        'tcp-flags': ?tcpFlags,
        'tcp-mss': ?tcpMss,
        'time': ?time,
        'to-address': ?toAddress,
        'to-ports': ?toPorts,
        'tos': ?tos,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/nat/unset` — unset.
  ///
  /// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'connection-bytes', 'connection-limit', 'connection-mark', 'connection-rate', 'connection-state', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/nat/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/firewall/nat/reset-counters`.
///
/// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
class Ipv6FirewallNatResetCountersEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallNatResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/firewall/nat/reset-counters-all`.
///
/// See: [RouterOS Manual — NAT](https://help.mikrotik.com/docs/spaces/ROS/pages/3211299/NAT)
class Ipv6FirewallNatResetCountersAllEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallNatResetCountersAllEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/firewall/raw`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallRawEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallRawEndpoint(this._client);

  /// Lists all records from `/ipv6/firewall/raw`.
  ///
  /// Equivalent to `GET /ipv6/firewall/raw`.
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
    return _client.print('/ipv6/firewall/raw', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/firewall/raw/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/firewall/raw', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/firewall/raw`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'drop', 'jump', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'output', 'prerouting'
    String? chain,

    /// string value
    String? comment,

    /// Allowed: '!'
    String? content,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'output', 'prerouting'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,
    String? placeBefore,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/firewall/raw', <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'content': ?content,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'nth': ?nth,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'per-connection-classifier': ?perConnectionClassifier,
      'place-before': ?placeBefore,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'tls-host': ?tlsHost,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/firewall/raw/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'drop', 'jump', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'output', 'prerouting'
    String? chain,

    /// string value
    String? comment,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'output', 'prerouting'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/firewall/raw', itemId, <String, String>{
      'action': ?action,
      'address-list': ?addressList,
      'address-list-timeout': ?addressListTimeout,
      'chain': ?chain,
      'comment': ?comment,
      'content': ?content,
      'disabled': ?disabled,
      'dscp': ?dscp,
      'dst-address': ?dstAddress,
      'dst-address-list': ?dstAddressList,
      'dst-address-type': ?dstAddressType,
      'dst-limit': ?dstLimit,
      'dst-port': ?dstPort,
      'headers': ?headers,
      'hop-limit': ?hopLimit,
      'icmp-options': ?icmpOptions,
      'in-bridge-port': ?inBridgePort,
      'in-bridge-port-list': ?inBridgePortList,
      'in-interface': ?inInterface,
      'in-interface-list': ?inInterfaceList,
      'ingress-priority': ?ingressPriority,
      'ipsec-policy': ?ipsecPolicy,
      'jump-target': ?jumpTarget,
      'limit': ?limit,
      'log': ?log,
      'log-prefix': ?logPrefix,
      'nth': ?nth,
      'numbers': ?numbers,
      'out-bridge-port': ?outBridgePort,
      'out-bridge-port-list': ?outBridgePortList,
      'out-interface': ?outInterface,
      'out-interface-list': ?outInterfaceList,
      'packet-mark': ?packetMark,
      'packet-size': ?packetSize,
      'per-connection-classifier': ?perConnectionClassifier,
      'port': ?port,
      'priority': ?priority,
      'protocol': ?protocol,
      'random': ?random,
      'src-address': ?srcAddress,
      'src-address-list': ?srcAddressList,
      'src-address-type': ?srcAddressType,
      'src-mac-address': ?srcMacAddress,
      'src-port': ?srcPort,
      'tcp-flags': ?tcpFlags,
      'tcp-mss': ?tcpMss,
      'time': ?time,
      'tls-host': ?tlsHost,
      'tos': ?tos,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/firewall/raw`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/firewall/raw', itemId);
  }

  /// Calls `POST /ipv6/firewall/raw/comment` — comment.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/raw/disable` — disable.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/raw/edit` — edit.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'action', 'address-list', 'address-list-timeout', 'chain', 'comment', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/raw/enable` — enable.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/raw/export` — export.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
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
      '/ipv6/firewall/raw/export',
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

  /// Calls `POST /ipv6/firewall/raw/find` — find.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/firewall/raw/move` — move.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> move({
    String? destination,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/move',
      params: <String, String>{
        'destination': ?destination,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/raw/print` — print.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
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

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'action', 'address-list', 'address-list-timeout', 'bytes', …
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
      '/ipv6/firewall/raw/print',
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

  /// Calls `POST /ipv6/firewall/raw/reset` — reset.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> reset({
    /// Allowed: 'accept', 'add-dst-to-address-list', 'add-src-to-address-list', 'drop', 'jump', …
    String? action,
    String? addressList,

    /// 0s..35w3d13h13m56s    (time interval)
    /// Allowed: 'none-dynamic', 'none-static'
    String? addressListTimeout,

    /// Allowed: 'output', 'prerouting'
    String? chain,

    /// string value
    String? comment,

    /// Allowed: '!'
    String? content,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: '!'
    String? dscp,

    /// Allowed: '!'
    String? dstAddress,

    /// Allowed: '!'
    String? dstAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? dstAddressType,
    String? dstLimit,

    /// Allowed: '!'
    String? dstPort,

    /// Allowed: '!', 'hop', 'dst', 'route', 'frag', …
    String? headers,

    /// Allowed: 'equal', 'greater-than', 'less-than', 'not-equal'
    String? hopLimit,

    /// Allowed: '!'
    String? icmpOptions,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? inBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? inInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? inInterfaceList,

    /// Allowed: '!'
    String? ingressPriority,

    /// Allowed: 'in', 'out'
    String? ipsecPolicy,

    /// Allowed: 'output', 'prerouting'
    String? jumpTarget,

    /// Allowed: '!'
    String? limit,

    /// Allowed: 'no', 'yes'
    String? log,

    /// string value, max length 31
    String? logPrefix,

    /// Allowed: '!'
    String? nth,
    String? numbers,

    /// Allowed: '!', 'ether1', 'all-ethernet', 'all-ppp', 'all-vlan', …
    String? outBridgePort,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outBridgePortList,

    /// Allowed: '!', 'ether1', 'lo', 'all-ethernet', 'all-ppp', …
    String? outInterface,

    /// Allowed: '!', 'all', 'dynamic', 'none', 'static'
    String? outInterfaceList,

    /// Allowed: '!', 'no-mark'
    String? packetMark,

    /// Allowed: '!'
    String? packetSize,

    /// Allowed: '!', 'both-addresses', 'both-addresses-and-ports', 'both-ports', 'dst-address', …
    String? perConnectionClassifier,

    /// Allowed: '!'
    String? port,

    /// Allowed: '!'
    String? priority,

    /// Allowed: '!', 'icmpv6', 'dccp', 'ddp', 'egp', …
    String? protocol,
    String? random,

    /// Allowed: '!'
    String? srcAddress,

    /// Allowed: '!'
    String? srcAddressList,

    /// Allowed: '!', 'unicast', 'local', 'anycast', 'multicast', …
    String? srcAddressType,

    /// Allowed: '!'
    String? srcMacAddress,

    /// Allowed: '!'
    String? srcPort,

    /// Allowed: '!,', '!', 'ack', 'cwr', 'ece', …
    String? tcpFlags,

    /// Allowed: '!'
    String? tcpMss,

    /// Allowed: '!'
    String? time,

    /// Allowed: '!'
    String? tlsHost,

    /// Allowed: '!'
    String? tos,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/reset',
      params: <String, String>{
        'action': ?action,
        'address-list': ?addressList,
        'address-list-timeout': ?addressListTimeout,
        'chain': ?chain,
        'comment': ?comment,
        'content': ?content,
        'disabled': ?disabled,
        'dscp': ?dscp,
        'dst-address': ?dstAddress,
        'dst-address-list': ?dstAddressList,
        'dst-address-type': ?dstAddressType,
        'dst-limit': ?dstLimit,
        'dst-port': ?dstPort,
        'headers': ?headers,
        'hop-limit': ?hopLimit,
        'icmp-options': ?icmpOptions,
        'in-bridge-port': ?inBridgePort,
        'in-bridge-port-list': ?inBridgePortList,
        'in-interface': ?inInterface,
        'in-interface-list': ?inInterfaceList,
        'ingress-priority': ?ingressPriority,
        'ipsec-policy': ?ipsecPolicy,
        'jump-target': ?jumpTarget,
        'limit': ?limit,
        'log': ?log,
        'log-prefix': ?logPrefix,
        'nth': ?nth,
        'numbers': ?numbers,
        'out-bridge-port': ?outBridgePort,
        'out-bridge-port-list': ?outBridgePortList,
        'out-interface': ?outInterface,
        'out-interface-list': ?outInterfaceList,
        'packet-mark': ?packetMark,
        'packet-size': ?packetSize,
        'per-connection-classifier': ?perConnectionClassifier,
        'port': ?port,
        'priority': ?priority,
        'protocol': ?protocol,
        'random': ?random,
        'src-address': ?srcAddress,
        'src-address-list': ?srcAddressList,
        'src-address-type': ?srcAddressType,
        'src-mac-address': ?srcMacAddress,
        'src-port': ?srcPort,
        'tcp-flags': ?tcpFlags,
        'tcp-mss': ?tcpMss,
        'time': ?time,
        'tls-host': ?tlsHost,
        'tos': ?tos,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/firewall/raw/unset` — unset.
  ///
  /// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'content', 'dscp', 'dst-address', 'dst-address-list', 'dst-address-type', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/firewall/raw/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/firewall/raw/reset-counters`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallRawResetCountersEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallRawResetCountersEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/firewall/raw/reset-counters-all`.
///
/// See: [RouterOS Manual — Building Advanced Firewall](https://help.mikrotik.com/docs/spaces/ROS/pages/328513/Building%2BAdvanced%2BFirewall)
class Ipv6FirewallRawResetCountersAllEndpoint {
  final MikrotikClient _client;
  const Ipv6FirewallRawResetCountersAllEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/nd`.
class Ipv6NdEndpoint {
  final MikrotikClient _client;
  const Ipv6NdEndpoint(this._client);

  /// Lists all records from `/ipv6/nd`.
  ///
  /// Equivalent to `GET /ipv6/nd`.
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
    return _client.print('/ipv6/nd', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/nd/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/nd', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/nd`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'no', 'self', 'yes'
    String? advertiseDns,

    /// Allowed: 'no', 'yes'
    String? advertiseMacAddress,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? dns,

    /// Allowed: 'unspecified'
    String? hopLimit,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,

    /// Allowed: 'no', 'yes'
    String? managedAddressConfiguration,

    /// Allowed: 'unspecified'
    String? mtu,

    /// Allowed: 'no', 'yes'
    String? otherConfiguration,

    /// IPv6/0..128    (IPv6 prefix)
    String? pref64,

    /// time interval
    String? raDelay,

    /// 3s..20m50s    (time interval)
    String? raInterval,

    /// 0s..2h30m    (time interval)
    /// Allowed: 'none'
    String? raLifetime,

    /// Allowed: 'high', 'low', 'medium'
    String? raPreference,

    /// 0s..1h    (time interval)
    /// Allowed: 'unspecified'
    String? reachableTime,

    /// time interval
    /// Allowed: 'unspecified'
    String? retransmitInterval,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/nd', <String, String>{
      'advertise-dns': ?advertiseDns,
      'advertise-mac-address': ?advertiseMacAddress,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'dns': ?dns,
      'hop-limit': ?hopLimit,
      'interface': ?interface$,
      'managed-address-configuration': ?managedAddressConfiguration,
      'mtu': ?mtu,
      'other-configuration': ?otherConfiguration,
      'pref64': ?pref64,
      'ra-delay': ?raDelay,
      'ra-interval': ?raInterval,
      'ra-lifetime': ?raLifetime,
      'ra-preference': ?raPreference,
      'reachable-time': ?reachableTime,
      'retransmit-interval': ?retransmitInterval,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/nd/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'self', 'yes'
    String? advertiseDns,

    /// Allowed: 'no', 'yes'
    String? advertiseMacAddress,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? dns,

    /// Allowed: 'unspecified'
    String? hopLimit,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,

    /// Allowed: 'no', 'yes'
    String? managedAddressConfiguration,

    /// Allowed: 'unspecified'
    String? mtu,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? otherConfiguration,

    /// IPv6/0..128    (IPv6 prefix)
    String? pref64,

    /// time interval
    String? raDelay,

    /// 3s..20m50s    (time interval)
    String? raInterval,

    /// 0s..2h30m    (time interval)
    /// Allowed: 'none'
    String? raLifetime,

    /// Allowed: 'high', 'low', 'medium'
    String? raPreference,

    /// 0s..1h    (time interval)
    /// Allowed: 'unspecified'
    String? reachableTime,

    /// time interval
    /// Allowed: 'unspecified'
    String? retransmitInterval,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/nd', itemId, <String, String>{
      'advertise-dns': ?advertiseDns,
      'advertise-mac-address': ?advertiseMacAddress,
      'comment': ?comment,
      'disabled': ?disabled,
      'dns': ?dns,
      'hop-limit': ?hopLimit,
      'interface': ?interface$,
      'managed-address-configuration': ?managedAddressConfiguration,
      'mtu': ?mtu,
      'numbers': ?numbers,
      'other-configuration': ?otherConfiguration,
      'pref64': ?pref64,
      'ra-delay': ?raDelay,
      'ra-interval': ?raInterval,
      'ra-lifetime': ?raLifetime,
      'ra-preference': ?raPreference,
      'reachable-time': ?reachableTime,
      'retransmit-interval': ?retransmitInterval,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/nd`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/nd', itemId);
  }

  /// Calls `POST /ipv6/nd/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/nd/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'advertise-dns', 'advertise-mac-address', 'comment', 'dns', 'hop-limit', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/nd/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/export` — export.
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
      '/ipv6/nd/export',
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

  /// Calls `POST /ipv6/nd/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/print` — print.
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

    /// Allowed: 'about', 'advertise-dns', 'advertise-mac-address', 'comment', 'default', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'advertise-dns', 'advertise-mac-address', 'comment', 'default', …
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
      '/ipv6/nd/print',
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

  /// Calls `POST /ipv6/nd/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'self', 'yes'
    String? advertiseDns,

    /// Allowed: 'no', 'yes'
    String? advertiseMacAddress,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? dns,

    /// Allowed: 'unspecified'
    String? hopLimit,

    /// Allowed: 'ether1', 'lo', 'all'
    String? interface$,

    /// Allowed: 'no', 'yes'
    String? managedAddressConfiguration,

    /// Allowed: 'unspecified'
    String? mtu,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? otherConfiguration,

    /// IPv6/0..128    (IPv6 prefix)
    String? pref64,

    /// time interval
    String? raDelay,

    /// 3s..20m50s    (time interval)
    String? raInterval,

    /// 0s..2h30m    (time interval)
    /// Allowed: 'none'
    String? raLifetime,

    /// Allowed: 'high', 'low', 'medium'
    String? raPreference,

    /// 0s..1h    (time interval)
    /// Allowed: 'unspecified'
    String? reachableTime,

    /// time interval
    /// Allowed: 'unspecified'
    String? retransmitInterval,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/reset',
      params: <String, String>{
        'advertise-dns': ?advertiseDns,
        'advertise-mac-address': ?advertiseMacAddress,
        'comment': ?comment,
        'disabled': ?disabled,
        'dns': ?dns,
        'hop-limit': ?hopLimit,
        'interface': ?interface$,
        'managed-address-configuration': ?managedAddressConfiguration,
        'mtu': ?mtu,
        'numbers': ?numbers,
        'other-configuration': ?otherConfiguration,
        'pref64': ?pref64,
        'ra-delay': ?raDelay,
        'ra-interval': ?raInterval,
        'ra-lifetime': ?raLifetime,
        'ra-preference': ?raPreference,
        'reachable-time': ?reachableTime,
        'retransmit-interval': ?retransmitInterval,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/nd/unset` — unset.
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'dns', 'pref64'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/nd/prefix`.
class Ipv6NdPrefixEndpoint {
  final MikrotikClient _client;
  const Ipv6NdPrefixEndpoint(this._client);

  /// Lists all records from `/ipv6/nd/prefix`.
  ///
  /// Equivalent to `GET /ipv6/nd/prefix`.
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
    return _client.print('/ipv6/nd/prefix', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/nd/prefix/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/nd/prefix', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/nd/prefix`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Allowed: 'ether1', 'lo', 'none'
    String? n6to4Interface,

    /// Allowed: 'no', 'yes'
    String? autonomous,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? dhcp6PdPreferred,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Allowed: 'no', 'yes'
    String? onLink,

    /// time interval
    /// Allowed: 'infinity'
    String? preferredLifetime,

    /// IPv6/0..128    (IPv6 prefix)
    /// Allowed: 'none'
    String? prefix,

    /// time interval
    /// Allowed: 'infinity'
    String? validLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/nd/prefix', <String, String>{
      '6to4-interface': ?n6to4Interface,
      'autonomous': ?autonomous,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'dhcp6-pd-preferred': ?dhcp6PdPreferred,
      'disabled': ?disabled,
      'interface': ?interface$,
      'on-link': ?onLink,
      'preferred-lifetime': ?preferredLifetime,
      'prefix': ?prefix,
      'valid-lifetime': ?validLifetime,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/nd/prefix/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'ether1', 'lo', 'none'
    String? n6to4Interface,

    /// Allowed: 'no', 'yes'
    String? autonomous,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? dhcp6PdPreferred,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? onLink,

    /// time interval
    /// Allowed: 'infinity'
    String? preferredLifetime,

    /// IPv6/0..128    (IPv6 prefix)
    /// Allowed: 'none'
    String? prefix,

    /// time interval
    /// Allowed: 'infinity'
    String? validLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/nd/prefix', itemId, <String, String>{
      '6to4-interface': ?n6to4Interface,
      'autonomous': ?autonomous,
      'comment': ?comment,
      'dhcp6-pd-preferred': ?dhcp6PdPreferred,
      'disabled': ?disabled,
      'interface': ?interface$,
      'numbers': ?numbers,
      'on-link': ?onLink,
      'preferred-lifetime': ?preferredLifetime,
      'prefix': ?prefix,
      'valid-lifetime': ?validLifetime,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/nd/prefix`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/nd/prefix', itemId);
  }

  /// Calls `POST /ipv6/nd/prefix/comment` — comment.
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/nd/prefix/disable` — disable.
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/prefix/edit` — edit.
  Future<RosResponse> edit({
    String? number,

    /// Allowed: '6to4-interface', 'autonomous', 'comment', 'dhcp6-pd-preferred', 'interface', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/nd/prefix/enable` — enable.
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/prefix/export` — export.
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
      '/ipv6/nd/prefix/export',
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

  /// Calls `POST /ipv6/nd/prefix/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/prefix/print` — print.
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

    /// Allowed: '6to4-interface', 'about', 'autonomous', 'comment', 'dhcp6-pd-preferred', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: '6to4-interface', 'about', 'autonomous', 'comment', 'dhcp6-pd-preferred', …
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
      '/ipv6/nd/prefix/print',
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

  /// Calls `POST /ipv6/nd/prefix/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'ether1', 'lo', 'none'
    String? n6to4Interface,

    /// Allowed: 'no', 'yes'
    String? autonomous,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? dhcp6PdPreferred,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,

    /// Allowed: 'no', 'yes'
    String? onLink,

    /// time interval
    /// Allowed: 'infinity'
    String? preferredLifetime,

    /// IPv6/0..128    (IPv6 prefix)
    /// Allowed: 'none'
    String? prefix,

    /// time interval
    /// Allowed: 'infinity'
    String? validLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/reset',
      params: <String, String>{
        '6to4-interface': ?n6to4Interface,
        'autonomous': ?autonomous,
        'comment': ?comment,
        'dhcp6-pd-preferred': ?dhcp6PdPreferred,
        'disabled': ?disabled,
        'interface': ?interface$,
        'numbers': ?numbers,
        'on-link': ?onLink,
        'preferred-lifetime': ?preferredLifetime,
        'prefix': ?prefix,
        'valid-lifetime': ?validLifetime,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/nd/prefix/default`.
class Ipv6NdPrefixDefaultEndpoint {
  final MikrotikClient _client;
  const Ipv6NdPrefixDefaultEndpoint(this._client);

  /// Lists all records from `/ipv6/nd/prefix/default`.
  ///
  /// Equivalent to `GET /ipv6/nd/prefix/default`.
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
      '/ipv6/nd/prefix/default',
      filter: f,
      proplist: proplist,
    );
  }

  /// Gets a single record by [itemId] from `/ipv6/nd/prefix/default/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/nd/prefix/default', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/ipv6/nd/prefix/default/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Allowed: 'no', 'yes'
    String? autonomous,

    /// Allowed: 'no', 'yes'
    String? dhcp6PdPreferred,

    /// time interval
    /// Allowed: 'infinity'
    String? preferredLifetime,

    /// time interval
    /// Allowed: 'infinity'
    String? validLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/nd/prefix/default', itemId, <String, String>{
      'autonomous': ?autonomous,
      'dhcp6-pd-preferred': ?dhcp6PdPreferred,
      'preferred-lifetime': ?preferredLifetime,
      'valid-lifetime': ?validLifetime,
      ...extra,
    });
  }

  /// Calls `POST /ipv6/nd/prefix/default/edit` — edit.
  Future<RosResponse> edit({
    /// Allowed: 'autonomous', 'dhcp6-pd-preferred', 'preferred-lifetime', 'valid-lifetime'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/default/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/prefix/default/export` — export.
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
      '/ipv6/nd/prefix/default/export',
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

  /// Calls `POST /ipv6/nd/prefix/default/print` — print.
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
      '/ipv6/nd/prefix/default/print',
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

  /// Calls `POST /ipv6/nd/prefix/default/reset` — reset.
  Future<RosResponse> reset({
    /// Allowed: 'no', 'yes'
    String? autonomous,

    /// Allowed: 'no', 'yes'
    String? dhcp6PdPreferred,

    /// time interval
    /// Allowed: 'infinity'
    String? preferredLifetime,

    /// time interval
    /// Allowed: 'infinity'
    String? validLifetime,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/prefix/default/reset',
      params: <String, String>{
        'autonomous': ?autonomous,
        'dhcp6-pd-preferred': ?dhcp6PdPreferred,
        'preferred-lifetime': ?preferredLifetime,
        'valid-lifetime': ?validLifetime,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/nd/proxy`.
///
/// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
class Ipv6NdProxyEndpoint {
  final MikrotikClient _client;
  const Ipv6NdProxyEndpoint(this._client);

  /// Lists all records from `/ipv6/nd/proxy`.
  ///
  /// Equivalent to `GET /ipv6/nd/proxy`.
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
    return _client.print('/ipv6/nd/proxy', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/nd/proxy/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/nd/proxy', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/nd/proxy`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// see documentation
    String? address,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/nd/proxy', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/nd/proxy/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// see documentation
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/nd/proxy', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'disabled': ?disabled,
      'interface': ?interface$,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/nd/proxy`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/nd/proxy', itemId);
  }

  /// Calls `POST /ipv6/nd/proxy/comment` — comment.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/proxy/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/nd/proxy/disable` — disable.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/proxy/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/proxy/edit` — edit.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'comment', 'interface'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/proxy/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/nd/proxy/enable` — enable.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/proxy/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/proxy/export` — export.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
  Future<RosResponse> export$({
    String? compact,

    /// Allowed: 'skins/', 'user-manager5/', 'um5files/'
    String? file,
    String? hideSensitive,

    /// Name of the requested page within the target server (i.e. the name of a particular web page or document without the name of the server it resides on)
    /// Allowed: '!', '/', 'app', 'caps-man', 'certificate', …
    String? path,
    String? showSensitive,
    String? terse,
    String? verbose,
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/proxy/export',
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

  /// Calls `POST /ipv6/nd/proxy/find` — find.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/proxy/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/proxy/print` — print.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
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

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'interface'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'interface'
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
      '/ipv6/nd/proxy/print',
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

  /// Calls `POST /ipv6/nd/proxy/reset` — reset.
  ///
  /// See: [RouterOS Manual — Proxy](https://help.mikrotik.com/docs/spaces/ROS/pages/132350000/Proxy)
  Future<RosResponse> reset({
    /// see documentation
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Allowed: 'ether1', 'lo'
    String? interface$,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/proxy/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'disabled': ?disabled,
        'interface': ?interface$,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/nd/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class Ipv6NdSettingsEndpoint {
  final MikrotikClient _client;
  const Ipv6NdSettingsEndpoint(this._client);

  /// Lists all records from `/ipv6/nd/settings`.
  ///
  /// Equivalent to `GET /ipv6/nd/settings`.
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
    return _client.print('/ipv6/nd/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/nd/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/nd/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/ipv6/nd/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// dns|mtu[,RouterAdvertisementIgnoredOptions*]
    /// Allowed: 'dns', 'mtu'
    String? routerAdvertisementIgnoredOptions,
    String? routerAdvertisementRouteDistance,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/nd/settings', itemId, <String, String>{
      'router-advertisement-ignored-options':
          ?routerAdvertisementIgnoredOptions,
      'router-advertisement-route-distance': ?routerAdvertisementRouteDistance,
      ...extra,
    });
  }

  /// Calls `POST /ipv6/nd/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> edit({
    /// Allowed: 'router-advertisement-ignored-options', 'router-advertisement-route-distance'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /ipv6/nd/settings/export` — export.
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
      '/ipv6/nd/settings/export',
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

  /// Calls `POST /ipv6/nd/settings/print` — print.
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
      '/ipv6/nd/settings/print',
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

  /// Calls `POST /ipv6/nd/settings/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> reset({
    /// dns|mtu[,RouterAdvertisementIgnoredOptions*]
    /// Allowed: 'dns', 'mtu'
    String? routerAdvertisementIgnoredOptions,
    String? routerAdvertisementRouteDistance,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/nd/settings/reset',
      params: <String, String>{
        'router-advertisement-ignored-options':
            ?routerAdvertisementIgnoredOptions,
        'router-advertisement-route-distance':
            ?routerAdvertisementRouteDistance,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/neighbor`.
///
/// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
class Ipv6NeighborEndpoint {
  final MikrotikClient _client;
  const Ipv6NeighborEndpoint(this._client);

  /// Lists all records from `/ipv6/neighbor`.
  ///
  /// Equivalent to `GET /ipv6/neighbor`.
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
    return _client.print('/ipv6/neighbor', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/neighbor/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/neighbor', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/neighbor`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// The highest IP address configured on a discovered device (see documentation)
    String? address,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Interface name to which discovered device is connected
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Mac address of the remote device. Can be used to connect with mac-telnet. (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? macAddress,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/neighbor', <String, String>{
      'address': ?address,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'interface': ?interface$,
      'mac-address': ?macAddress,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/neighbor/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// The highest IP address configured on a discovered device (see documentation)
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Interface name to which discovered device is connected
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Mac address of the remote device. Can be used to connect with mac-telnet. (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? macAddress,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/neighbor', itemId, <String, String>{
      'address': ?address,
      'comment': ?comment,
      'disabled': ?disabled,
      'interface': ?interface$,
      'mac-address': ?macAddress,
      'numbers': ?numbers,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/neighbor`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/neighbor', itemId);
  }

  /// Calls `POST /ipv6/neighbor/comment` — comment.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/neighbor/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/neighbor/disable` — disable.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/neighbor/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/neighbor/edit` — edit.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'address', 'comment', 'interface', 'mac-address'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/neighbor/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/neighbor/enable` — enable.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/neighbor/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/neighbor/export` — export.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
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
      '/ipv6/neighbor/export',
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

  /// Calls `POST /ipv6/neighbor/find` — find.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/neighbor/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/neighbor/print` — print.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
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

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'dynamic', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'address', 'comment', 'disabled', 'dynamic', …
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
      '/ipv6/neighbor/print',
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

  /// Calls `POST /ipv6/neighbor/reset` — reset.
  ///
  /// See: [RouterOS Manual — Neighbor discovery](https://help.mikrotik.com/docs/spaces/ROS/pages/24805517/Neighbor%2Bdiscovery)
  Future<RosResponse> reset({
    /// The highest IP address configured on a discovered device (see documentation)
    String? address,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,

    /// Interface name to which discovered device is connected
    /// Allowed: 'ether1', 'lo'
    String? interface$,

    /// Mac address of the remote device. Can be used to connect with mac-telnet. (AB[:|-|.]CD[:|-|.]EF[:|-|.]GH[:|-|.]IJ[:|-|.]KL    (MAC address))
    String? macAddress,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/neighbor/reset',
      params: <String, String>{
        'address': ?address,
        'comment': ?comment,
        'disabled': ?disabled,
        'interface': ?interface$,
        'mac-address': ?macAddress,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/pool`.
///
/// See: [RouterOS Manual — IP Pools](https://help.mikrotik.com/docs/spaces/ROS/pages/129531938/IP%2BPools)
class Ipv6PoolEndpoint {
  final MikrotikClient _client;
  const Ipv6PoolEndpoint(this._client);

  /// Lists all records from `/ipv6/pool`.
  ///
  /// Equivalent to `GET /ipv6/pool`.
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
    return _client.print('/ipv6/pool', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/pool/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/pool', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/pool`.
  ///
  /// Returns the created record.
  Future<String?> add({
    /// Short description of the pool (string value)
    String? comment,
    String? copyFrom,

    /// Name of another pool from which to acquire prefix dynamically.
    String? fromPool,

    /// Unique identifier of the pool (string value)
    String? name,

    /// Ipv6 address prefix (IPv6/0..128    (IPv6 prefix))
    String? prefix,

    /// The option represents the prefix size that will be given out to the client.
    String? prefixLength,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/pool', <String, String>{
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'from-pool': ?fromPool,
      'name': ?name,
      'prefix': ?prefix,
      'prefix-length': ?prefixLength,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/pool/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Short description of the pool (string value)
    String? comment,

    /// Name of another pool from which to acquire prefix dynamically.
    String? fromPool,

    /// Unique identifier of the pool (string value)
    String? name,
    String? numbers,

    /// Ipv6 address prefix (IPv6/0..128    (IPv6 prefix))
    String? prefix,

    /// The option represents the prefix size that will be given out to the client.
    String? prefixLength,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/pool', itemId, <String, String>{
      'comment': ?comment,
      'from-pool': ?fromPool,
      'name': ?name,
      'numbers': ?numbers,
      'prefix': ?prefix,
      'prefix-length': ?prefixLength,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/pool`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/pool', itemId);
  }

  /// Calls `POST /ipv6/pool/comment` — comment.
  ///
  /// See: [RouterOS Manual — IP Pools](https://help.mikrotik.com/docs/spaces/ROS/pages/129531938/IP%2BPools)
  Future<RosResponse> comment({
    /// Short description of the pool (string value)
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/pool/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/pool/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Pools](https://help.mikrotik.com/docs/spaces/ROS/pages/129531938/IP%2BPools)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'comment', 'from-pool', 'name', 'prefix', 'prefix-length'
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/pool/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/pool/export` — export.
  ///
  /// See: [RouterOS Manual — IP Pools](https://help.mikrotik.com/docs/spaces/ROS/pages/129531938/IP%2BPools)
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
      '/ipv6/pool/export',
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

  /// Calls `POST /ipv6/pool/find` — find.
  ///
  /// See: [RouterOS Manual — IP Pools](https://help.mikrotik.com/docs/spaces/ROS/pages/129531938/IP%2BPools)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/pool/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/pool/print` — print.
  ///
  /// See: [RouterOS Manual — IP Pools](https://help.mikrotik.com/docs/spaces/ROS/pages/129531938/IP%2BPools)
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

    /// Allowed: 'about', 'actual-prefix', 'comment', 'dynamic', 'from-pool', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'actual-prefix', 'comment', 'dynamic', 'from-pool', …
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
      '/ipv6/pool/print',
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

  /// Calls `POST /ipv6/pool/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Pools](https://help.mikrotik.com/docs/spaces/ROS/pages/129531938/IP%2BPools)
  Future<RosResponse> reset({
    /// Short description of the pool (string value)
    String? comment,

    /// Name of another pool from which to acquire prefix dynamically.
    String? fromPool,

    /// Unique identifier of the pool (string value)
    String? name,
    String? numbers,

    /// Ipv6 address prefix (IPv6/0..128    (IPv6 prefix))
    String? prefix,

    /// The option represents the prefix size that will be given out to the client.
    String? prefixLength,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/pool/reset',
      params: <String, String>{
        'comment': ?comment,
        'from-pool': ?fromPool,
        'name': ?name,
        'numbers': ?numbers,
        'prefix': ?prefix,
        'prefix-length': ?prefixLength,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/pool/used`.
class Ipv6PoolUsedEndpoint {
  final MikrotikClient _client;
  const Ipv6PoolUsedEndpoint(this._client);

  /// Lists all records from `/ipv6/pool/used`.
  ///
  /// Equivalent to `GET /ipv6/pool/used`.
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
    return _client.print('/ipv6/pool/used', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/pool/used/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/pool/used', itemId, proplist: proplist);
  }

  /// Calls `POST /ipv6/pool/used/find` — find.
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/pool/used/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/pool/used/print` — print.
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

    /// Allowed: 'about', 'info', 'owner', 'pool', 'prefix'
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'info', 'owner', 'pool', 'prefix'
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
      '/ipv6/pool/used/print',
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

/// Typed endpoints for `/ipv6/recursive-print`.
///
/// See: [RouterOS Manual — IPv6 PD over PPP](https://help.mikrotik.com/docs/spaces/ROS/pages/132350040/IPv6%2BPD%2Bover%2BPPP)
class Ipv6RecursivePrintEndpoint {
  final MikrotikClient _client;
  const Ipv6RecursivePrintEndpoint(this._client);
}

/// Typed endpoints for `/ipv6/route`.
///
/// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
class Ipv6RouteEndpoint {
  final MikrotikClient _client;
  const Ipv6RouteEndpoint(this._client);

  /// Lists all records from `/ipv6/route`.
  ///
  /// Equivalent to `GET /ipv6/route`.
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
    return _client.print('/ipv6/route', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/route/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/route', itemId, proplist: proplist);
  }

  /// Creates a new record at `/ipv6/route`.
  ///
  /// Returns the created record.
  Future<String?> add({
    String? blackhole,

    /// Allowed: 'arp', 'none', 'ping'
    String? checkGateway,

    /// string value
    String? comment,
    String? copyFrom,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? distance,
    String? dstAddress,

    /// Allowed: 'ether1', 'lo'
    String? gateway,
    String? prefSrc,

    /// Allowed: 'main'
    String? routingTable,
    String? scope,
    String? targetScope,

    /// Allowed: 'ether1', 'lo'
    String? vrfInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.add('/ipv6/route', <String, String>{
      'blackhole': ?blackhole,
      'check-gateway': ?checkGateway,
      'comment': ?comment,
      'copy-from': ?copyFrom,
      'disabled': ?disabled,
      'distance': ?distance,
      'dst-address': ?dstAddress,
      'gateway': ?gateway,
      'pref-src': ?prefSrc,
      'routing-table': ?routingTable,
      'scope': ?scope,
      'target-scope': ?targetScope,
      'vrf-interface': ?vrfInterface,
      ...extra,
    });
  }

  /// Updates the record with [itemId] at `/ipv6/route/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? blackhole,

    /// Allowed: 'arp', 'none', 'ping'
    String? checkGateway,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? distance,
    String? dstAddress,

    /// Allowed: 'ether1', 'lo'
    String? gateway,
    String? numbers,
    String? prefSrc,

    /// Allowed: 'main'
    String? routingTable,
    String? scope,
    String? targetScope,

    /// Allowed: 'ether1', 'lo'
    String? vrfInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/route', itemId, <String, String>{
      'blackhole': ?blackhole,
      'check-gateway': ?checkGateway,
      'comment': ?comment,
      'disabled': ?disabled,
      'distance': ?distance,
      'dst-address': ?dstAddress,
      'gateway': ?gateway,
      'numbers': ?numbers,
      'pref-src': ?prefSrc,
      'routing-table': ?routingTable,
      'scope': ?scope,
      'target-scope': ?targetScope,
      'vrf-interface': ?vrfInterface,
      ...extra,
    });
  }

  /// Removes the record with [itemId] from `/ipv6/route`.
  Future<void> remove(String itemId) {
    return _client.remove('/ipv6/route', itemId);
  }

  /// Calls `POST /ipv6/route/comment` — comment.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> comment({
    /// string value
    String? comment,
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/route/comment',
      params: <String, String>{
        'comment': ?comment,
        'numbers': ?numbers,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/route/disable` — disable.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> disable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/route/disable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/route/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> edit({
    String? number,

    /// Allowed: 'blackhole', 'check-gateway', 'comment', 'distance', 'dst-address', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/route/edit',
      params: <String, String>{
        'number': ?number,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/route/enable` — enable.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> enable({
    String? numbers,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/route/enable',
      params: <String, String>{'numbers': ?numbers, ...extra},
    );
  }

  /// Calls `POST /ipv6/route/export` — export.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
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
      '/ipv6/route/export',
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

  /// Calls `POST /ipv6/route/find` — find.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> find({
    String? where,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/route/find',
      params: <String, String>{'where': ?where, ...extra},
    );
  }

  /// Calls `POST /ipv6/route/print` — print.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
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

    /// Allowed: 'about', 'active', 'bgp', 'bgp-mpls-vpn', 'blackhole', …
    String? groupBy,

    /// 00:00:00.200..    (time interval)
    String? interval,

    /// script
    String? onEvent,

    /// Allowed: 'about', 'active', 'bgp', 'bgp-mpls-vpn', 'blackhole', …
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
      '/ipv6/route/print',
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

  /// Calls `POST /ipv6/route/reset` — reset.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> reset({
    String? blackhole,

    /// Allowed: 'arp', 'none', 'ping'
    String? checkGateway,

    /// string value
    String? comment,

    /// Allowed: 'no', 'yes'
    String? disabled,
    String? distance,
    String? dstAddress,

    /// Allowed: 'ether1', 'lo'
    String? gateway,
    String? numbers,
    String? prefSrc,

    /// Allowed: 'main'
    String? routingTable,
    String? scope,
    String? targetScope,

    /// Allowed: 'ether1', 'lo'
    String? vrfInterface,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/route/reset',
      params: <String, String>{
        'blackhole': ?blackhole,
        'check-gateway': ?checkGateway,
        'comment': ?comment,
        'disabled': ?disabled,
        'distance': ?distance,
        'dst-address': ?dstAddress,
        'gateway': ?gateway,
        'numbers': ?numbers,
        'pref-src': ?prefSrc,
        'routing-table': ?routingTable,
        'scope': ?scope,
        'target-scope': ?targetScope,
        'vrf-interface': ?vrfInterface,
        ...extra,
      },
    );
  }

  /// Calls `POST /ipv6/route/unset` — unset.
  ///
  /// See: [RouterOS Manual — IP Routing](https://help.mikrotik.com/docs/spaces/ROS/pages/328084/IP%2BRouting)
  Future<RosResponse> unset({
    String? numbers,

    /// Allowed: 'blackhole', 'check-gateway', 'distance', 'gateway', 'pref-src', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/route/unset',
      params: <String, String>{
        'numbers': ?numbers,
        'value-name': ?valueName,
        ...extra,
      },
    );
  }
}

/// Typed endpoints for `/ipv6/settings`.
///
/// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
class Ipv6SettingsEndpoint {
  final MikrotikClient _client;
  const Ipv6SettingsEndpoint(this._client);

  /// Lists all records from `/ipv6/settings`.
  ///
  /// Equivalent to `GET /ipv6/settings`.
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
    return _client.print('/ipv6/settings', filter: f, proplist: proplist);
  }

  /// Gets a single record by [itemId] from `/ipv6/settings/{id}`.
  Future<Map<String, String>?> get(
    String itemId, {
    List<String> proplist = const [],
  }) {
    return _client.get('/ipv6/settings', itemId, proplist: proplist);
  }

  /// Updates the record with [itemId] at `/ipv6/settings/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {

    /// Whether to accept ICMP redirect messages. Typically should be enabled on a host and disabled on routers.
    /// Allowed: 'no', 'yes-if-forwarding-disabled'
    String? acceptRedirects,

    /// Accept router advertisement (RA) messages. If enabled, the router will be able to get the address using stateless address configuration
    /// Allowed: 'no', 'yes', 'yes-if-forwarding-disabled'
    String? acceptRouterAdvertisements,

    /// Specifies on which interfaces to listen for incoming router advertisements (RAs).
    /// Allowed: 'all', 'dynamic', 'none', 'static'
    String? acceptRouterAdvertisementsOn,

    /// Allows Fast Path.
    /// Allowed: 'no', 'yes'
    String? allowFastPath,

    /// Enable/disable system wide IPv6 settings (prevents LL address generation)
    /// Allowed: 'no', 'yes'
    String? disableIpv6,

    /// Allowed: 'no', 'yes'
    String? disableLinkLocalAddress,

    /// Enable/disable packet forwarding between interfaces
    /// Allowed: 'no', 'yes'
    String? forward,

    /// Sets Linux gc_thresh3. A maximum number of allowed neighbors in the ARP table. Since RouterOS version 7.1, the default value depends on the installed amount of RAM. It is possible to set a higher value than the default, but it increases the risk of out-of-memory condition.The default values for certain RAM sizes:2048 for 64 MiB,4096 for 128 MiB,8192 for 256 MiB,16384 for 512 MiB or higher.The ARP cache stores ARP entries, and if some of these entries are incomplete, they can stay in the cache for an indefinite period of time. This will only happen if the number of entries in the cache is less than one-fourth of the maximum number allowed. The reason for this is to prevent the unnecessary running of the garbage-collector when the ARP table is not close to being full.
    String? maxNeighborEntries,

    /// Minimal number of IPv6/Neighbor entries, for which device must allocate memory.
    String? minNeighborEntries,

    /// IPv6 Hash policy used for ECMP routing in /ipv6/settings menul3 -- layer-3 hashing of src IP, dst IP, flow label, IP protocoll3-inner -- layer-3 hashing or inner layer-3 hashing if availablel4 -- layer-4 hashing of src IP, dst IP, IP protocol, src port, dst port
    /// Allowed: 'l3', 'l3-inner', 'l4'
    String? multipathHashPolicy,

    /// Expected maximum number of IPv6/Neighbor entries which system should handle.
    String? softMaxNeighborEntries,
    String? staleNeighborDetectInterval,

    /// Timeout after which stale IPv6/Neighbor entries should be purged.
    String? staleNeighborTimeout,
    Map<String, String> extra = const {},
  }) {
    return _client.set('/ipv6/settings', itemId, <String, String>{
      'accept-redirects': ?acceptRedirects,
      'accept-router-advertisements': ?acceptRouterAdvertisements,
      'accept-router-advertisements-on': ?acceptRouterAdvertisementsOn,
      'allow-fast-path': ?allowFastPath,
      'disable-ipv6': ?disableIpv6,
      'disable-link-local-address': ?disableLinkLocalAddress,
      'forward': ?forward,
      'max-neighbor-entries': ?maxNeighborEntries,
      'min-neighbor-entries': ?minNeighborEntries,
      'multipath-hash-policy': ?multipathHashPolicy,
      'soft-max-neighbor-entries': ?softMaxNeighborEntries,
      'stale-neighbor-detect-interval': ?staleNeighborDetectInterval,
      'stale-neighbor-timeout': ?staleNeighborTimeout,
      ...extra,
    });
  }

  /// Calls `POST /ipv6/settings/edit` — edit.
  ///
  /// See: [RouterOS Manual — IP Settings](https://help.mikrotik.com/docs/spaces/ROS/pages/103841817/IP%2BSettings)
  Future<RosResponse> edit({
    /// Allowed: 'accept-redirects', 'accept-router-advertisements', 'accept-router-advertisements-on', 'allow-fast-path', 'disable-ipv6', …
    String? valueName,
    Map<String, String> extra = const {},
  }) {
    return _client.command(
      '/ipv6/settings/edit',
      params: <String, String>{'value-name': ?valueName, ...extra},
    );
  }

  /// Calls `POST /ipv6/settings/export` — export.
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
      '/ipv6/settings/export',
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

  /// Calls `POST /ipv6/settings/print` — print.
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
      '/ipv6/settings/print',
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

/// Typed access to all `/ipv6/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Ipv6(client);
/// ros.ipv6.list();
/// ros.ipv6Address.list();
/// ```
class Ipv6 {
  final MikrotikClient _client;
  Ipv6(this._client);

  /// `/ipv6` menu endpoints.
  late final Ipv6Endpoint ipv6 = Ipv6Endpoint(_client);

  /// `/ipv6/address` menu endpoints.
  late final Ipv6AddressEndpoint ipv6Address = Ipv6AddressEndpoint(_client);

  /// `/ipv6/dhcp-client` menu endpoints.
  late final Ipv6DhcpClientEndpoint ipv6DhcpClient = Ipv6DhcpClientEndpoint(
    _client,
  );

  /// `/ipv6/dhcp-client/option` menu endpoints.
  late final Ipv6DhcpClientOptionEndpoint ipv6DhcpClientOption =
      Ipv6DhcpClientOptionEndpoint(_client);

  /// `/ipv6/dhcp-relay` menu endpoints.
  late final Ipv6DhcpRelayEndpoint ipv6DhcpRelay = Ipv6DhcpRelayEndpoint(
    _client,
  );

  /// `/ipv6/dhcp-relay/option` menu endpoints.
  late final Ipv6DhcpRelayOptionEndpoint ipv6DhcpRelayOption =
      Ipv6DhcpRelayOptionEndpoint(_client);

  /// `/ipv6/dhcp-relay/reset-counters` menu endpoints.
  late final Ipv6DhcpRelayResetCountersEndpoint ipv6DhcpRelayResetCounters =
      Ipv6DhcpRelayResetCountersEndpoint(_client);

  /// `/ipv6/dhcp-relay/routes` menu endpoints.
  late final Ipv6DhcpRelayRoutesEndpoint ipv6DhcpRelayRoutes =
      Ipv6DhcpRelayRoutesEndpoint(_client);

  /// `/ipv6/dhcp-server` menu endpoints.
  late final Ipv6DhcpServerEndpoint ipv6DhcpServer = Ipv6DhcpServerEndpoint(
    _client,
  );

  /// `/ipv6/dhcp-server/binding` menu endpoints.
  late final Ipv6DhcpServerBindingEndpoint ipv6DhcpServerBinding =
      Ipv6DhcpServerBindingEndpoint(_client);

  /// `/ipv6/dhcp-server/binding/make-static` menu endpoints.
  late final Ipv6DhcpServerBindingMakeStaticEndpoint
  ipv6DhcpServerBindingMakeStatic = Ipv6DhcpServerBindingMakeStaticEndpoint(
    _client,
  );

  /// `/ipv6/dhcp-server/binding/send-reconfigure` menu endpoints.
  late final Ipv6DhcpServerBindingSendReconfigureEndpoint
  ipv6DhcpServerBindingSendReconfigure =
      Ipv6DhcpServerBindingSendReconfigureEndpoint(_client);

  /// `/ipv6/dhcp-server/option` menu endpoints.
  late final Ipv6DhcpServerOptionEndpoint ipv6DhcpServerOption =
      Ipv6DhcpServerOptionEndpoint(_client);

  /// `/ipv6/dhcp-server/option/sets` menu endpoints.
  late final Ipv6DhcpServerOptionSetsEndpoint ipv6DhcpServerOptionSets =
      Ipv6DhcpServerOptionSetsEndpoint(_client);

  /// `/ipv6/firewall` menu endpoints.
  late final Ipv6FirewallEndpoint ipv6Firewall = Ipv6FirewallEndpoint(_client);

  /// `/ipv6/firewall/address-list` menu endpoints.
  late final Ipv6FirewallAddressListEndpoint ipv6FirewallAddressList =
      Ipv6FirewallAddressListEndpoint(_client);

  /// `/ipv6/firewall/connection` menu endpoints.
  late final Ipv6FirewallConnectionEndpoint ipv6FirewallConnection =
      Ipv6FirewallConnectionEndpoint(_client);

  /// `/ipv6/firewall/filter` menu endpoints.
  late final Ipv6FirewallFilterEndpoint ipv6FirewallFilter =
      Ipv6FirewallFilterEndpoint(_client);

  /// `/ipv6/firewall/filter/reset-counters` menu endpoints.
  late final Ipv6FirewallFilterResetCountersEndpoint
  ipv6FirewallFilterResetCounters = Ipv6FirewallFilterResetCountersEndpoint(
    _client,
  );

  /// `/ipv6/firewall/filter/reset-counters-all` menu endpoints.
  late final Ipv6FirewallFilterResetCountersAllEndpoint
  ipv6FirewallFilterResetCountersAll =
      Ipv6FirewallFilterResetCountersAllEndpoint(_client);

  /// `/ipv6/firewall/mangle` menu endpoints.
  late final Ipv6FirewallMangleEndpoint ipv6FirewallMangle =
      Ipv6FirewallMangleEndpoint(_client);

  /// `/ipv6/firewall/mangle/reset-counters` menu endpoints.
  late final Ipv6FirewallMangleResetCountersEndpoint
  ipv6FirewallMangleResetCounters = Ipv6FirewallMangleResetCountersEndpoint(
    _client,
  );

  /// `/ipv6/firewall/mangle/reset-counters-all` menu endpoints.
  late final Ipv6FirewallMangleResetCountersAllEndpoint
  ipv6FirewallMangleResetCountersAll =
      Ipv6FirewallMangleResetCountersAllEndpoint(_client);

  /// `/ipv6/firewall/nat` menu endpoints.
  late final Ipv6FirewallNatEndpoint ipv6FirewallNat = Ipv6FirewallNatEndpoint(
    _client,
  );

  /// `/ipv6/firewall/nat/reset-counters` menu endpoints.
  late final Ipv6FirewallNatResetCountersEndpoint ipv6FirewallNatResetCounters =
      Ipv6FirewallNatResetCountersEndpoint(_client);

  /// `/ipv6/firewall/nat/reset-counters-all` menu endpoints.
  late final Ipv6FirewallNatResetCountersAllEndpoint
  ipv6FirewallNatResetCountersAll = Ipv6FirewallNatResetCountersAllEndpoint(
    _client,
  );

  /// `/ipv6/firewall/raw` menu endpoints.
  late final Ipv6FirewallRawEndpoint ipv6FirewallRaw = Ipv6FirewallRawEndpoint(
    _client,
  );

  /// `/ipv6/firewall/raw/reset-counters` menu endpoints.
  late final Ipv6FirewallRawResetCountersEndpoint ipv6FirewallRawResetCounters =
      Ipv6FirewallRawResetCountersEndpoint(_client);

  /// `/ipv6/firewall/raw/reset-counters-all` menu endpoints.
  late final Ipv6FirewallRawResetCountersAllEndpoint
  ipv6FirewallRawResetCountersAll = Ipv6FirewallRawResetCountersAllEndpoint(
    _client,
  );

  /// `/ipv6/nd` menu endpoints.
  late final Ipv6NdEndpoint ipv6Nd = Ipv6NdEndpoint(_client);

  /// `/ipv6/nd/prefix` menu endpoints.
  late final Ipv6NdPrefixEndpoint ipv6NdPrefix = Ipv6NdPrefixEndpoint(_client);

  /// `/ipv6/nd/prefix/default` menu endpoints.
  late final Ipv6NdPrefixDefaultEndpoint ipv6NdPrefixDefault =
      Ipv6NdPrefixDefaultEndpoint(_client);

  /// `/ipv6/nd/proxy` menu endpoints.
  late final Ipv6NdProxyEndpoint ipv6NdProxy = Ipv6NdProxyEndpoint(_client);

  /// `/ipv6/nd/settings` menu endpoints.
  late final Ipv6NdSettingsEndpoint ipv6NdSettings = Ipv6NdSettingsEndpoint(
    _client,
  );

  /// `/ipv6/neighbor` menu endpoints.
  late final Ipv6NeighborEndpoint ipv6Neighbor = Ipv6NeighborEndpoint(_client);

  /// `/ipv6/pool` menu endpoints.
  late final Ipv6PoolEndpoint ipv6Pool = Ipv6PoolEndpoint(_client);

  /// `/ipv6/pool/used` menu endpoints.
  late final Ipv6PoolUsedEndpoint ipv6PoolUsed = Ipv6PoolUsedEndpoint(_client);

  /// `/ipv6/recursive-print` menu endpoints.
  late final Ipv6RecursivePrintEndpoint ipv6RecursivePrint =
      Ipv6RecursivePrintEndpoint(_client);

  /// `/ipv6/route` menu endpoints.
  late final Ipv6RouteEndpoint ipv6Route = Ipv6RouteEndpoint(_client);

  /// `/ipv6/settings` menu endpoints.
  late final Ipv6SettingsEndpoint ipv6Settings = Ipv6SettingsEndpoint(_client);
}
