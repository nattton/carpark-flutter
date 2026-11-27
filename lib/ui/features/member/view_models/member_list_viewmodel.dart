import 'dart:async';

import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/member/member_repository.dart';
import 'package:carpark/domain/models/member_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'member_list_viewmodel.g.dart';

class MemberListState {
  const new({
    this.members = const [],
    this.filteredMembers = const [],
    this.filter = '',
    this.isLoading = false,
  });

  final List<MemberModel> members;
  final List<MemberModel> filteredMembers;
  final String filter;
  final bool isLoading;

  MemberListState copyWith({
    List<MemberModel>? members,
    List<MemberModel>? filteredMembers,
    String? filter,
    bool? isLoading,
  }) {
    return MemberListState(
      members: members ?? this.members,
      filteredMembers: filteredMembers ?? this.filteredMembers,
      filter: filter ?? this.filter,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@Riverpod(keepAlive: true)
class MemberListViewModel extends _$MemberListViewModel {
  final _log = Logger('MemberListViewModel');
  Timer? _debounceTimer;

  MemberRepository get _memberRepository => getIt<MemberRepository>();

  @override
  MemberListState build() {
    ref.onDispose(() => _debounceTimer?.cancel());
    return const MemberListState();
  }

  Future<void> getMemberList() async {
    state = state.copyWith(isLoading: true);
    final result = await _memberRepository.getMemberList();
    switch (result) {
      case Ok<List<MemberModel>>():
        state = state.copyWith(
          members: result.value,
          filteredMembers: _applyFilter(result.value, state.filter),
          isLoading: false,
        );
      case Error<List<MemberModel>>():
        _log.warning('Get member list failed! ${result.error}');
        state = state.copyWith(isLoading: false);
    }
  }

  void setFilter(String filter) {
    _debounceTimer?.cancel();
    state = state.copyWith(filter: filter);
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      state = state.copyWith(
        filteredMembers: _applyFilter(state.members, state.filter),
      );
    });
  }

  List<MemberModel> _applyFilter(List<MemberModel> members, String filter) {
    if (filter.isEmpty) return members;
    return members.where((member) {
      return member.name!.contains(filter) ||
          member.vehicles != null &&
              member.vehicles!.any(
                (vehicle) => vehicle.plateNumber!.contains(filter),
              );
    }).toList();
  }
}
