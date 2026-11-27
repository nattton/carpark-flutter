// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registered_user_update_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisteredUserUpdateViewModel)
final registeredUserUpdateViewModelProvider =
    RegisteredUserUpdateViewModelProvider._();

final class RegisteredUserUpdateViewModelProvider
    extends
        $NotifierProvider<
          RegisteredUserUpdateViewModel,
          RegisteredUserUpdateState
        > {
  RegisteredUserUpdateViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registeredUserUpdateViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registeredUserUpdateViewModelHash();

  @$internal
  @override
  RegisteredUserUpdateViewModel create() => RegisteredUserUpdateViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisteredUserUpdateState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisteredUserUpdateState>(value),
    );
  }
}

String _$registeredUserUpdateViewModelHash() =>
    r'32288e07f6190b1875f911116c99cda94b041008';

abstract class _$RegisteredUserUpdateViewModel
    extends $Notifier<RegisteredUserUpdateState> {
  RegisteredUserUpdateState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<RegisteredUserUpdateState, RegisteredUserUpdateState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RegisteredUserUpdateState, RegisteredUserUpdateState>,
              RegisteredUserUpdateState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
