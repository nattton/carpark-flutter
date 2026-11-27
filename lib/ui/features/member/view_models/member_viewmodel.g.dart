// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MemberViewModel)
final memberViewModelProvider = MemberViewModelProvider._();

final class MemberViewModelProvider
    extends $NotifierProvider<MemberViewModel, MemberState> {
  MemberViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'memberViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$memberViewModelHash();

  @$internal
  @override
  MemberViewModel create() => MemberViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MemberState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MemberState>(value),
    );
  }
}

String _$memberViewModelHash() => r'414e060ed53183b5c0ca87a63a9db5fbf2df105a';

abstract class _$MemberViewModel extends $Notifier<MemberState> {
  MemberState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MemberState, MemberState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MemberState, MemberState>,
              MemberState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
