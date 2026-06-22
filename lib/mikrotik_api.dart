/// MikroTik RouterOS API client for Dart.
///
/// Supports both the **binary TCP API** (port 8728/8729, all versions) and the
/// **REST API** (HTTP/HTTPS, RouterOS v7.1+), with automatic version-aware
/// transport selection and backward-compatible login handling.
///
/// ## Quick start
///
/// ```dart
/// import 'package:mikrotik_api/mikrotik_api.dart';
///
/// final client = MikrotikClient(
///   host: '192.168.88.1',
///   username: 'admin',
///   password: '',
/// );
///
/// await client.connect();
/// final addresses = await client.print('/ip/address');
/// print(addresses);
/// await client.disconnect();
/// ```
library;

// Public surface
export 'src/mikrotik_client.dart' show MikrotikClient, RouterOsTransport;
export 'src/version.dart' show RouterOsVersion;
export 'src/query_builder.dart' show QueryBuilder;
export 'src/models/ros_response.dart' show RosResponse;
export 'src/models/ros_sentence.dart' show RosSentence;
export 'src/models/ros_error.dart'
    show RosApiException, RosConnectionException, RosAuthException;

// Low-level clients exposed for advanced use-cases.
export 'src/binary/binary_client.dart' show BinaryClient;
export 'src/rest/rest_client.dart' show RestClient;

// Auto-generated strongly-typed endpoints
export 'src/generated/endpoints.dart';
