import 'dart:async';

import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/gate_log/gate_log_repository.dart';
import 'package:carpark/domain/models/models.dart';
import 'package:carpark/utils/result.dart';
import 'package:intl/intl.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'gate_log_viewmodel.g.dart';

class GateLogState {
  const new({
    this.gateLogs = const [],
    this.filteredGateLogs = const [],
    this.filter = '',
    this.sortBy = '',
    this.isLoading = false,
  });

  final List<GateLogResult> gateLogs;
  final List<GateLogResult> filteredGateLogs;
  final String filter;
  final String sortBy;
  final bool isLoading;

  GateLogState copyWith({
    List<GateLogResult>? gateLogs,
    List<GateLogResult>? filteredGateLogs,
    String? filter,
    String? sortBy,
    bool? isLoading,
  }) {
    return GateLogState(
      gateLogs: gateLogs ?? this.gateLogs,
      filteredGateLogs: filteredGateLogs ?? this.filteredGateLogs,
      filter: filter ?? this.filter,
      sortBy: sortBy ?? this.sortBy,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@Riverpod(keepAlive: true)
class GateLogViewmodel extends _$GateLogViewmodel {
  final _log = Logger('GateLogViewmodel');
  Timer? _debounceTimer;

  GateLogRepository get _gateLogRepository => getIt<GateLogRepository>();

  @override
  GateLogState build() {
    ref.onDispose(() => _debounceTimer?.cancel());
    return const GateLogState();
  }

  Future<void> getGateLogs(List<DateTime?> selectedDate) async {
    if (selectedDate.isEmpty) return;

    state = state.copyWith(isLoading: true);
    final date = DateFormat('yyyy-MM-dd').format(selectedDate[0]!);
    var dateTo = date;
    if (selectedDate.length > 1) {
      dateTo = DateFormat('yyyy-MM-dd').format(selectedDate[1]!);
    }

    final result = await _gateLogRepository.searchGateLog(date, dateTo);
    switch (result) {
      case Ok<List<GateLogResult>>():
        state = state.copyWith(
          gateLogs: result.value,
          filteredGateLogs: _applyFilterAndSort(
            result.value,
            state.filter,
            state.sortBy,
          ),
          isLoading: false,
        );
      case Error<List<GateLogResult>>():
        _log.warning('getGateLogs failed! ${result.error}');
        state = state.copyWith(isLoading: false);
    }
  }

  void setFilter(String filter) {
    _debounceTimer?.cancel();
    state = state.copyWith(filter: filter);
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      state = state.copyWith(
        filteredGateLogs: _applyFilterAndSort(
          state.gateLogs,
          state.filter,
          state.sortBy,
        ),
      );
    });
  }

  void setSortBy(String fieldName) {
    final nextSortBy = state.sortBy == fieldName ? '-$fieldName' : fieldName;
    state = state.copyWith(
      sortBy: nextSortBy,
      filteredGateLogs: _applyFilterAndSort(
        state.gateLogs,
        state.filter,
        nextSortBy,
      ),
    );
  }

  List<GateLogResult> _applyFilterAndSort(
    List<GateLogResult> gateLogs,
    String filter,
    String sortBy,
  ) {
    final filtered = filter.isEmpty
        ? List<GateLogResult>.from(gateLogs)
        : gateLogs.where((gateLog) {
            return gateLog.plateNumber.contains(filter) ||
                gateLog.memberName.contains(filter);
          }).toList();

    if (sortBy.isNotEmpty) {
      switch (sortBy) {
        case 'date':
          filtered.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        case '-date':
          filtered.sort((b, a) => a.createdAt.compareTo(b.createdAt));
        case 'plateNumber':
          filtered.sort((a, b) => a.plateNumber.compareTo(b.plateNumber));
        case '-plateNumber':
          filtered.sort((b, a) => a.plateNumber.compareTo(b.plateNumber));
        case 'memberName':
          filtered.sort((a, b) => a.memberName.compareTo(b.memberName));
        case '-memberName':
          filtered.sort((b, a) => a.memberName.compareTo(b.memberName));
        default:
      }
    }

    return filtered;
  }
}
