/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : terminal
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/terminal/ask`.
class TerminalAskEndpoint {
  final MikrotikClient _client;
  const TerminalAskEndpoint(this._client);
}

/// Typed endpoints for `/terminal/cuu`.
class TerminalCuuEndpoint {
  final MikrotikClient _client;
  const TerminalCuuEndpoint(this._client);
}

/// Typed endpoints for `/terminal/el`.
class TerminalElEndpoint {
  final MikrotikClient _client;
  const TerminalElEndpoint(this._client);
}

/// Typed endpoints for `/terminal/inkey`.
class TerminalInkeyEndpoint {
  final MikrotikClient _client;
  const TerminalInkeyEndpoint(this._client);
}

/// Typed endpoints for `/terminal/style`.
class TerminalStyleEndpoint {
  final MikrotikClient _client;
  const TerminalStyleEndpoint(this._client);
}

/// Typed access to all `/terminal/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Terminal(client);
/// ros.terminalAsk.list();
/// ros.terminalCuu.list();
/// ```
class Terminal {
  final MikrotikClient _client;
  Terminal(this._client);

  /// `/terminal/ask` menu endpoints.
  late final TerminalAskEndpoint terminalAsk = TerminalAskEndpoint(_client);

  /// `/terminal/cuu` menu endpoints.
  late final TerminalCuuEndpoint terminalCuu = TerminalCuuEndpoint(_client);

  /// `/terminal/el` menu endpoints.
  late final TerminalElEndpoint terminalEl = TerminalElEndpoint(_client);

  /// `/terminal/inkey` menu endpoints.
  late final TerminalInkeyEndpoint terminalInkey = TerminalInkeyEndpoint(
    _client,
  );

  /// `/terminal/style` menu endpoints.
  late final TerminalStyleEndpoint terminalStyle = TerminalStyleEndpoint(
    _client,
  );
}
