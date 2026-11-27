import 'dart:convert';

import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/gate_log/gate_log_repository.dart';
import 'package:carpark/domain/models/models.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'last_gate_viewmodel.g.dart';

class LastGateState {
  const new({required this.gateIn, required this.gateOut});

  final GateLogModel gateIn;
  final GateLogModel gateOut;

  LastGateState copyWith({GateLogModel? gateIn, GateLogModel? gateOut}) {
    return LastGateState(
      gateIn: gateIn ?? this.gateIn,
      gateOut: gateOut ?? this.gateOut,
    );
  }
}

@Riverpod(keepAlive: true)
class LastGateViewmodel extends _$LastGateViewmodel {
  final _log = Logger('LastGateViewmodel');

  GateLogRepository get _gateLogRepository => getIt<GateLogRepository>();

  @override
  LastGateState build() =>
      LastGateState(gateIn: GateLogModel(0), gateOut: GateLogModel(0));

  Future<void> getLastGate() async {
    final result = await _gateLogRepository.getLastGate();
    switch (result) {
      case Ok<LastGate>():
        state = LastGateState(
          gateIn: result.value.gateIn,
          gateOut: result.value.gateOut,
        );
      case Error<LastGate>():
        _log.warning('Get Last Gate failed! ${result.error}');
    }
  }

  Future<void> getGateIn() async {
    final result = await _gateLogRepository.getGateIn();
    switch (result) {
      case Ok<GateLogModel>():
        state = state.copyWith(gateIn: result.value);
      case Error<GateLogModel>():
        _log.warning('Get Gate In failed! ${result.error}');
    }
  }

  Future<void> getGateOut() async {
    final result = await _gateLogRepository.getGateOut();
    switch (result) {
      case Ok<GateLogModel>():
        state = state.copyWith(gateOut: result.value);
      case Error<GateLogModel>():
        _log.warning('Get Gate Out failed! ${result.error}');
    }
  }

  void setLastGateFromJson(String data) {
    try {
      final gateLog = GateLogModel.fromJson(
        jsonDecode(data) as Map<String, dynamic>,
      );
      if (gateLog.gateName == 'in') {
        state = state.copyWith(gateIn: gateLog);
      } else if (gateLog.gateName == 'out') {
        state = state.copyWith(gateOut: gateLog);
      }
    } on Object catch (error) {
      _log.warning('Get Last Gate failed! $error');
    }
  }
}
