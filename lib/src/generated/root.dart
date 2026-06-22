/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI 7.23.1
/// Tag       : root
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

/// Typed endpoints for `/`.
class RootEndpoint {
  final MikrotikClient _client;
  const RootEndpoint(this._client);

  /// Updates the record with [itemId] at `/{id}`.
  ///
  /// Returns the updated record.
  Future<void> set(
    String itemId, {
    String? do$,
    String? name,

    /// see documentation
    String? value,
    Map<String, String> extra = const {},
  }) {
    return _client.set('', itemId, <String, String>{
      'do': ?do$,
      'name': ?name,
      'value': ?value,
      ...extra,
    });
  }
}

/// Typed endpoints for `/beep`.
class BeepEndpoint {
  final MikrotikClient _client;
  const BeepEndpoint(this._client);
}

/// Typed endpoints for `/break`.
class BreakEndpoint {
  final MikrotikClient _client;
  const BreakEndpoint(this._client);
}

/// Typed endpoints for `/continue`.
class ContinueEndpoint {
  final MikrotikClient _client;
  const ContinueEndpoint(this._client);
}

/// Typed endpoints for `/convert`.
class ConvertEndpoint {
  final MikrotikClient _client;
  const ConvertEndpoint(this._client);
}

/// Typed endpoints for `/delay`.
class DelayEndpoint {
  final MikrotikClient _client;
  const DelayEndpoint(this._client);
}

/// Typed endpoints for `/deserialize`.
class DeserializeEndpoint {
  final MikrotikClient _client;
  const DeserializeEndpoint(this._client);
}

/// Typed endpoints for `/do`.
class DoEndpoint {
  final MikrotikClient _client;
  const DoEndpoint(this._client);
}

/// Typed endpoints for `/error`.
class ErrorEndpoint {
  final MikrotikClient _client;
  const ErrorEndpoint(this._client);
}

/// Typed endpoints for `/execute`.
class ExecuteEndpoint {
  final MikrotikClient _client;
  const ExecuteEndpoint(this._client);
}

/// Typed endpoints for `/exit`.
class ExitEndpoint {
  final MikrotikClient _client;
  const ExitEndpoint(this._client);
}

/// Typed endpoints for `/export`.
class ExportEndpoint {
  final MikrotikClient _client;
  const ExportEndpoint(this._client);
}

/// Typed endpoints for `/find`.
class FindEndpoint {
  final MikrotikClient _client;
  const FindEndpoint(this._client);
}

/// Typed endpoints for `/for`.
class ForEndpoint {
  final MikrotikClient _client;
  const ForEndpoint(this._client);
}

/// Typed endpoints for `/foreach`.
class ForeachEndpoint {
  final MikrotikClient _client;
  const ForeachEndpoint(this._client);
}

/// Typed endpoints for `/global`.
class GlobalEndpoint {
  final MikrotikClient _client;
  const GlobalEndpoint(this._client);
}

/// Typed endpoints for `/grep`.
class GrepEndpoint {
  final MikrotikClient _client;
  const GrepEndpoint(this._client);
}

/// Typed endpoints for `/if`.
class IfEndpoint {
  final MikrotikClient _client;
  const IfEndpoint(this._client);
}

/// Typed endpoints for `/import`.
class ImportEndpoint {
  final MikrotikClient _client;
  const ImportEndpoint(this._client);
}

/// Typed endpoints for `/jobname`.
class JobnameEndpoint {
  final MikrotikClient _client;
  const JobnameEndpoint(this._client);
}

/// Typed endpoints for `/len`.
class LenEndpoint {
  final MikrotikClient _client;
  const LenEndpoint(this._client);
}

/// Typed endpoints for `/local`.
class LocalEndpoint {
  final MikrotikClient _client;
  const LocalEndpoint(this._client);
}

/// Typed endpoints for `/lock`.
class LockEndpoint {
  final MikrotikClient _client;
  const LockEndpoint(this._client);
}

/// Typed endpoints for `/nothing`.
class NothingEndpoint {
  final MikrotikClient _client;
  const NothingEndpoint(this._client);
}

/// Typed endpoints for `/onerror`.
class OnerrorEndpoint {
  final MikrotikClient _client;
  const OnerrorEndpoint(this._client);
}

/// Typed endpoints for `/parse`.
class ParseEndpoint {
  final MikrotikClient _client;
  const ParseEndpoint(this._client);
}

/// Typed endpoints for `/password`.
class PasswordEndpoint {
  final MikrotikClient _client;
  const PasswordEndpoint(this._client);
}

/// Typed endpoints for `/pick`.
class PickEndpoint {
  final MikrotikClient _client;
  const PickEndpoint(this._client);
}

/// Typed endpoints for `/put`.
class PutEndpoint {
  final MikrotikClient _client;
  const PutEndpoint(this._client);
}

/// Typed endpoints for `/quit`.
class QuitEndpoint {
  final MikrotikClient _client;
  const QuitEndpoint(this._client);
}

/// Typed endpoints for `/range`.
class RangeEndpoint {
  final MikrotikClient _client;
  const RangeEndpoint(this._client);
}

/// Typed endpoints for `/recursive-print`.
class RecursivePrintEndpoint {
  final MikrotikClient _client;
  const RecursivePrintEndpoint(this._client);
}

/// Typed endpoints for `/redo`.
class RedoEndpoint {
  final MikrotikClient _client;
  const RedoEndpoint(this._client);
}

/// Typed endpoints for `/resolve`.
class ResolveEndpoint {
  final MikrotikClient _client;
  const ResolveEndpoint(this._client);
}

/// Typed endpoints for `/retry`.
class RetryEndpoint {
  final MikrotikClient _client;
  const RetryEndpoint(this._client);
}

/// Typed endpoints for `/return`.
class ReturnEndpoint {
  final MikrotikClient _client;
  const ReturnEndpoint(this._client);
}

/// Typed endpoints for `/rndnum`.
class RndnumEndpoint {
  final MikrotikClient _client;
  const RndnumEndpoint(this._client);
}

/// Typed endpoints for `/rndstr`.
class RndstrEndpoint {
  final MikrotikClient _client;
  const RndstrEndpoint(this._client);
}

/// Typed endpoints for `/serialize`.
class SerializeEndpoint {
  final MikrotikClient _client;
  const SerializeEndpoint(this._client);
}

/// Typed endpoints for `/time`.
class TimeEndpoint {
  final MikrotikClient _client;
  const TimeEndpoint(this._client);
}

/// Typed endpoints for `/timestamp`.
class TimestampEndpoint {
  final MikrotikClient _client;
  const TimestampEndpoint(this._client);
}

/// Typed endpoints for `/toarray`.
class ToarrayEndpoint {
  final MikrotikClient _client;
  const ToarrayEndpoint(this._client);
}

/// Typed endpoints for `/tobool`.
class ToboolEndpoint {
  final MikrotikClient _client;
  const ToboolEndpoint(this._client);
}

/// Typed endpoints for `/tocrlf`.
class TocrlfEndpoint {
  final MikrotikClient _client;
  const TocrlfEndpoint(this._client);
}

/// Typed endpoints for `/toid`.
class ToidEndpoint {
  final MikrotikClient _client;
  const ToidEndpoint(this._client);
}

/// Typed endpoints for `/toip`.
class ToipEndpoint {
  final MikrotikClient _client;
  const ToipEndpoint(this._client);
}

/// Typed endpoints for `/toip6`.
class Toip6Endpoint {
  final MikrotikClient _client;
  const Toip6Endpoint(this._client);
}

/// Typed endpoints for `/tolf`.
class TolfEndpoint {
  final MikrotikClient _client;
  const TolfEndpoint(this._client);
}

/// Typed endpoints for `/tonsec`.
class TonsecEndpoint {
  final MikrotikClient _client;
  const TonsecEndpoint(this._client);
}

/// Typed endpoints for `/tonum`.
class TonumEndpoint {
  final MikrotikClient _client;
  const TonumEndpoint(this._client);
}

/// Typed endpoints for `/tostr`.
class TostrEndpoint {
  final MikrotikClient _client;
  const TostrEndpoint(this._client);
}

/// Typed endpoints for `/totime`.
class TotimeEndpoint {
  final MikrotikClient _client;
  const TotimeEndpoint(this._client);
}

/// Typed endpoints for `/typeof`.
class TypeofEndpoint {
  final MikrotikClient _client;
  const TypeofEndpoint(this._client);
}

/// Typed endpoints for `/undo`.
class UndoEndpoint {
  final MikrotikClient _client;
  const UndoEndpoint(this._client);
}

/// Typed endpoints for `/while`.
class WhileEndpoint {
  final MikrotikClient _client;
  const WhileEndpoint(this._client);
}

/// Typed access to all `/root/…` RouterOS REST endpoints.
///
/// ```dart
/// final ros = Root(client);
/// ros.root.list();
/// ros.beep.list();
/// ```
class Root {
  final MikrotikClient _client;
  Root(this._client);

  /// `/` menu endpoints.
  late final RootEndpoint root = RootEndpoint(_client);

  /// `/beep` menu endpoints.
  late final BeepEndpoint beep = BeepEndpoint(_client);

  /// `/break` menu endpoints.
  late final BreakEndpoint break$ = BreakEndpoint(_client);

  /// `/continue` menu endpoints.
  late final ContinueEndpoint continue$ = ContinueEndpoint(_client);

  /// `/convert` menu endpoints.
  late final ConvertEndpoint convert = ConvertEndpoint(_client);

  /// `/delay` menu endpoints.
  late final DelayEndpoint delay = DelayEndpoint(_client);

  /// `/deserialize` menu endpoints.
  late final DeserializeEndpoint deserialize = DeserializeEndpoint(_client);

  /// `/do` menu endpoints.
  late final DoEndpoint do$ = DoEndpoint(_client);

  /// `/error` menu endpoints.
  late final ErrorEndpoint error = ErrorEndpoint(_client);

  /// `/execute` menu endpoints.
  late final ExecuteEndpoint execute = ExecuteEndpoint(_client);

  /// `/exit` menu endpoints.
  late final ExitEndpoint exit = ExitEndpoint(_client);

  /// `/export` menu endpoints.
  late final ExportEndpoint export$ = ExportEndpoint(_client);

  /// `/find` menu endpoints.
  late final FindEndpoint find = FindEndpoint(_client);

  /// `/for` menu endpoints.
  late final ForEndpoint for$ = ForEndpoint(_client);

  /// `/foreach` menu endpoints.
  late final ForeachEndpoint foreach = ForeachEndpoint(_client);

  /// `/global` menu endpoints.
  late final GlobalEndpoint global = GlobalEndpoint(_client);

  /// `/grep` menu endpoints.
  late final GrepEndpoint grep = GrepEndpoint(_client);

  /// `/if` menu endpoints.
  late final IfEndpoint if$ = IfEndpoint(_client);

  /// `/import` menu endpoints.
  late final ImportEndpoint import$ = ImportEndpoint(_client);

  /// `/jobname` menu endpoints.
  late final JobnameEndpoint jobname = JobnameEndpoint(_client);

  /// `/len` menu endpoints.
  late final LenEndpoint len = LenEndpoint(_client);

  /// `/local` menu endpoints.
  late final LocalEndpoint local = LocalEndpoint(_client);

  /// `/lock` menu endpoints.
  late final LockEndpoint lock = LockEndpoint(_client);

  /// `/nothing` menu endpoints.
  late final NothingEndpoint nothing = NothingEndpoint(_client);

  /// `/onerror` menu endpoints.
  late final OnerrorEndpoint onerror = OnerrorEndpoint(_client);

  /// `/parse` menu endpoints.
  late final ParseEndpoint parse = ParseEndpoint(_client);

  /// `/password` menu endpoints.
  late final PasswordEndpoint password = PasswordEndpoint(_client);

  /// `/pick` menu endpoints.
  late final PickEndpoint pick = PickEndpoint(_client);

  /// `/put` menu endpoints.
  late final PutEndpoint put = PutEndpoint(_client);

  /// `/quit` menu endpoints.
  late final QuitEndpoint quit = QuitEndpoint(_client);

  /// `/range` menu endpoints.
  late final RangeEndpoint range = RangeEndpoint(_client);

  /// `/recursive-print` menu endpoints.
  late final RecursivePrintEndpoint recursivePrint = RecursivePrintEndpoint(
    _client,
  );

  /// `/redo` menu endpoints.
  late final RedoEndpoint redo = RedoEndpoint(_client);

  /// `/resolve` menu endpoints.
  late final ResolveEndpoint resolve = ResolveEndpoint(_client);

  /// `/retry` menu endpoints.
  late final RetryEndpoint retry = RetryEndpoint(_client);

  /// `/return` menu endpoints.
  late final ReturnEndpoint return$ = ReturnEndpoint(_client);

  /// `/rndnum` menu endpoints.
  late final RndnumEndpoint rndnum = RndnumEndpoint(_client);

  /// `/rndstr` menu endpoints.
  late final RndstrEndpoint rndstr = RndstrEndpoint(_client);

  /// `/serialize` menu endpoints.
  late final SerializeEndpoint serialize = SerializeEndpoint(_client);

  /// `/time` menu endpoints.
  late final TimeEndpoint time = TimeEndpoint(_client);

  /// `/timestamp` menu endpoints.
  late final TimestampEndpoint timestamp = TimestampEndpoint(_client);

  /// `/toarray` menu endpoints.
  late final ToarrayEndpoint toarray = ToarrayEndpoint(_client);

  /// `/tobool` menu endpoints.
  late final ToboolEndpoint tobool = ToboolEndpoint(_client);

  /// `/tocrlf` menu endpoints.
  late final TocrlfEndpoint tocrlf = TocrlfEndpoint(_client);

  /// `/toid` menu endpoints.
  late final ToidEndpoint toid = ToidEndpoint(_client);

  /// `/toip` menu endpoints.
  late final ToipEndpoint toip = ToipEndpoint(_client);

  /// `/toip6` menu endpoints.
  late final Toip6Endpoint toip6 = Toip6Endpoint(_client);

  /// `/tolf` menu endpoints.
  late final TolfEndpoint tolf = TolfEndpoint(_client);

  /// `/tonsec` menu endpoints.
  late final TonsecEndpoint tonsec = TonsecEndpoint(_client);

  /// `/tonum` menu endpoints.
  late final TonumEndpoint tonum = TonumEndpoint(_client);

  /// `/tostr` menu endpoints.
  late final TostrEndpoint tostr = TostrEndpoint(_client);

  /// `/totime` menu endpoints.
  late final TotimeEndpoint totime = TotimeEndpoint(_client);

  /// `/typeof` menu endpoints.
  late final TypeofEndpoint typeof = TypeofEndpoint(_client);

  /// `/undo` menu endpoints.
  late final UndoEndpoint undo = UndoEndpoint(_client);

  /// `/while` menu endpoints.
  late final WhileEndpoint while$ = WhileEndpoint(_client);
}
