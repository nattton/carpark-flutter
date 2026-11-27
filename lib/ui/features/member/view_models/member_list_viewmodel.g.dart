// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_list_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MemberListViewModel)
final memberListViewModelProvider = MemberListViewModelProvider._();

final class MemberListViewModelProvider
    extends $NotifierProvider<MemberListViewModel, MemberListState> {
  MemberListViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memberListViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memberListViewModelHash();

  @$internal
  @override
  MemberListViewModel create() => MemberListViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MemberListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MemberListState>(value),
    );
  }
}

String _$memberListViewModelHash() =>
    r'ae57e60bc53543d219da0c31bbe27a7def9ff656';

abstract class _$MemberListViewModel extends $Notifier<MemberListState> {
  MemberListState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MemberListState, MemberListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MemberListState, MemberListState>,
              MemberListState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
