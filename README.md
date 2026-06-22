# mikrotik_api

A powerful, native Dart client for MikroTik RouterOS.

This package automatically supports both the traditional **binary TCP API** (port 8728/8729, working on all RouterOS versions) and the modern **REST API** (HTTP/HTTPS, available in RouterOS v7.1+). It uses version-aware fallback logic to gracefully downgrade or upgrade the transport layer transparently.

## Features

- **Auto Transport**: Automatically detects if the target router supports the REST API and upgrades the connection, or safely falls back to the binary API.
- **CRUD Helpers**: Clean, high-level helper methods (`get()`, `print()`, `add()`, `set()`, `remove()`) that work consistently regardless of the underlying transport protocol.
- **Zero-Trust Ready**: Easily connect to your routers securely without exposing their management ports to the public internet by pairing this package with `wireguard_tunnel`.

## Getting started

```yaml
dependencies:
  mikrotik_api: ^1.1.0
```

## Usage

Connecting to a router and printing the CPU load:

```dart
import 'package:mikrotik_api/mikrotik_api.dart';

void main() async {
  final client = MikrotikClient(
    host: '192.168.88.1',
    username: 'admin',
    password: 'password',
    transport: RouterOsTransport.auto, // Auto-detects REST vs Binary
  );

  await client.connect();

  final resources = await client.print('/system/resource');
  print('CPU Load: ${resources.first['cpu-load']}%');

  await client.disconnect();
}
```

### VPN Tunnel Integration (Zero-Trust)

If you are managing remote MikroTik routers over the internet, you should never expose their API ports publicly. Instead, connect them to a WireGuard VPN, and use the companion `wireguard_tunnel` package to seamlessly bridge your Dart app to the remote network!

```yaml
dependencies:
  mikrotik_api: ^1.1.0
  wireguard_tunnel: ^1.0.0
```

```dart
import 'package:mikrotik_api/mikrotik_api.dart';
import 'package:wireguard_tunnel/wireguard_tunnel.dart';

void main() async {
  // 1. Establish the OS-level VPN tunnel first
  final tunnel = WireguardTunnel.fromFile(
    'path/to/vpn/config.conf',
    autoDownload: true, // Auto-installs WireGuard if the host machine doesn't have it!
    silent: true,       // (Optional) Runs fully silently. Requires running your Dart app as Admin/root!
  );
  await tunnel.startTunnel();

  // 2. Connect the API directly to the VPN-internal IP!
  final client = MikrotikClient(
    host: '10.8.0.2', 
    username: 'admin',
    password: 'password',
  );
  await client.connect();
  
  print(await client.print('/system/resource'));

  // 3. Clean up
  await client.disconnect();
  await tunnel.stopTunnel();
}
```
