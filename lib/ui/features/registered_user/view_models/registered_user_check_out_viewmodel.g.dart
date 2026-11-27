// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registered_user_check_out_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisteredUserCheckOutViewModel)
final registeredUserCheckOutViewModelProvider =
    RegisteredUserCheckOutViewModelProvider._();

final class RegisteredUserCheckOutViewModelProvider
    extends
        $NotifierProvider<
          RegisteredUserCheckOutViewModel,
          RegisteredUserCheckOutState
        > {
  RegisteredUserCheckOutViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registeredUserCheckOutViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registeredUserCheckOutViewModelHash();

  @$internal
  @override
  RegisteredUserCheckOutViewModel create() => RegisteredUserCheckOutViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisteredUserCheckOutState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisteredUserCheckOutState>(value),
    );
  }
}

String _$registeredUserCheckOutViewModelHash() =>
    r'1db51d50f5002da8c9c13eb36f100ada75f2e963';

abstract class _$RegisteredUserCheckOutViewModel
    extends $Notifier<RegisteredUserCheckOutState> {
  RegisteredUserCheckOutState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<RegisteredUserCheckOutState, RegisteredUserCheckOutState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                RegisteredUserCheckOutState,
                RegisteredUserCheckOutState
              >,
              RegisteredUserCheckOutState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
