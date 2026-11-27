// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registered_user_list_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisteredUserListViewModel)
final registeredUserListViewModelProvider =
    RegisteredUserListViewModelProvider._();

final class RegisteredUserListViewModelProvider
    extends
        $NotifierProvider<
          RegisteredUserListViewModel,
          RegisteredUserListState
        > {
  RegisteredUserListViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registeredUserListViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registeredUserListViewModelHash();

  @$internal
  @override
  RegisteredUserListViewModel create() => RegisteredUserListViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisteredUserListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisteredUserListState>(value),
    );
  }
}

String _$registeredUserListViewModelHash() =>
    r'ab86256cbbd6d096107a72db35323b17979c4f42';

abstract class _$RegisteredUserListViewModel
    extends $Notifier<RegisteredUserListState> {
  RegisteredUserListState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<RegisteredUserListState, RegisteredUserListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RegisteredUserListState, RegisteredUserListState>,
              RegisteredUserListState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
