/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : environment
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/environment`.
class EnvironmentEndpoint {
  final MikrotikClient _client;
  const EnvironmentEndpoint(this._client);

  /// Calls `POST /environment/print` — print.
  Future<RosResponse> print([Map<String, String> params = const {}]) {
    return _client.command('/environment/print', params: params);
  }
}

/// Typed access to all `/environment/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Environment(client);
/// ros.environment.list();
/// ```
class Environment {
  final MikrotikClient _client;
  Environment(this._client);

  /// `/environment` menu endpoints.
  late final EnvironmentEndpoint environment = EnvironmentEndpoint(_client);
}
