// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registered_user_create_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisteredUserCreateViewModel)
final registeredUserCreateViewModelProvider =
    RegisteredUserCreateViewModelProvider._();

final class RegisteredUserCreateViewModelProvider
    extends
        $NotifierProvider<
          RegisteredUserCreateViewModel,
          RegisteredUserCreateState
        > {
  RegisteredUserCreateViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registeredUserCreateViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registeredUserCreateViewModelHash();

  @$internal
  @override
  RegisteredUserCreateViewModel create() => RegisteredUserCreateViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisteredUserCreateState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisteredUserCreateState>(value),
    );
  }
}

String _$registeredUserCreateViewModelHash() =>
    r'd66b490e824a6b544e5f7ef0c2c9e11fd684f85b';

abstract class _$RegisteredUserCreateViewModel
    extends $Notifier<RegisteredUserCreateState> {
  RegisteredUserCreateState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<RegisteredUserCreateState, RegisteredUserCreateState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RegisteredUserCreateState, RegisteredUserCreateState>,
              RegisteredUserCreateState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
