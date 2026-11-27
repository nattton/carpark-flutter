import 'dart:async';

import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/visitor/visitor_repository.dart';
import 'package:carpark/domain/models/models.dart';
import 'package:carpark/utils/result.dart';
import 'package:intl/intl.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'visitor_viewmodel.g.dart';

class VisitorState {
  const new({
    this.visitors = const [],
    this.filteredVisitors = const [],
    this.filter = '',
    this.sortBy = '',
    this.isLoading = false,
  });

  final List<VisitorModel> visitors;
  final List<VisitorModel> filteredVisitors;
  final String filter;
  final String sortBy;
  final bool isLoading;

  VisitorState copyWith({
    List<VisitorModel>? visitors,
    List<VisitorModel>? filteredVisitors,
    String? filter,
    String? sortBy,
    bool? isLoading,
  }) {
    return VisitorState(
      visitors: visitors ?? this.visitors,
      filteredVisitors: filteredVisitors ?? this.filteredVisitors,
      filter: filter ?? this.filter,
      sortBy: sortBy ?? this.sortBy,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@Riverpod(keepAlive: true)
class VisitorViewmodel extends _$VisitorViewmodel {
  final _log = Logger('VisitorViewmodel');
  Timer? _debounceTimer;

  VisitorRepository get _visitorRepository => getIt<VisitorRepository>();

  @override
  VisitorState build() {
    ref.onDispose(() => _debounceTimer?.cancel());
    return const VisitorState();
  }

  Future<void> getVisitors(List<DateTime?> selectedDate) async {
    if (selectedDate.isEmpty) return;

    state = state.copyWith(isLoading: true);
    final date = DateFormat('yyyy-MM-dd').format(selectedDate[0]!);
    var dateTo = date;
    if (selectedDate.length > 1) {
      dateTo = DateFormat('yyyy-MM-dd').format(selectedDate[1]!);
    }

    final result = await _visitorRepository.listVisitor(date, dateTo);
    switch (result) {
      case Ok<List<VisitorModel>>():
        state = state.copyWith(
          visitors: result.value,
          filteredVisitors: _applyFilterAndSort(
            result.value,
            state.filter,
            state.sortBy,
          ),
          isLoading: false,
        );
      case Error<List<VisitorModel>>():
        _log.warning('getVisitors failed! ${result.error}');
        state = state.copyWith(isLoading: false);
    }
  }

  void setFilter(String filter) {
    _debounceTimer?.cancel();
    state = state.copyWith(filter: filter);
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      state = state.copyWith(
        filteredVisitors: _applyFilterAndSort(
          state.visitors,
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
      filteredVisitors: _applyFilterAndSort(
        state.visitors,
        state.filter,
        nextSortBy,
      ),
    );
  }

  List<VisitorModel> _applyFilterAndSort(
    List<VisitorModel> visitors,
    String filter,
    String sortBy,
  ) {
    final filtered = filter.isEmpty
        ? List<VisitorModel>.from(visitors)
        : visitors.where((visitor) {
            return visitor.plateNumber!.contains(filter) ||
                visitor.member!.name!.contains(filter);
          }).toList();

    if (sortBy.isNotEmpty) {
      switch (sortBy) {
        case 'date':
          filtered.sort((a, b) => a.createdAt!.compareTo(b.createdAt!));
        case '-date':
          filtered.sort((b, a) => a.createdAt!.compareTo(b.createdAt!));
        case 'exitTime':
          filtered.sort((a, b) => a.exitTime!.time!.compareTo(b.createdAt!));
        case '-exitTime':
          filtered.sort((b, a) => a.exitTime!.time!.compareTo(b.createdAt!));
        case 'plateNumber':
          filtered.sort((a, b) => a.plateNumber!.compareTo(b.plateNumber!));
        case '-plateNumber':
          filtered.sort((b, a) => a.plateNumber!.compareTo(b.plateNumber!));
        case 'memberName':
          filtered.sort((a, b) => a.member!.name!.compareTo(b.member!.name!));
        case '-memberName':
          filtered.sort((b, a) => a.member!.name!.compareTo(b.member!.name!));
      }
    }

    return filtered;
  }
}
