// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registered_user_not_check_out_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisteredUserNotCheckOutViewModel)
final registeredUserNotCheckOutViewModelProvider =
    RegisteredUserNotCheckOutViewModelProvider._();

final class RegisteredUserNotCheckOutViewModelProvider
    extends
        $NotifierProvider<
          RegisteredUserNotCheckOutViewModel,
          RegisteredUserNotCheckOutState
        > {
  RegisteredUserNotCheckOutViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registeredUserNotCheckOutViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$registeredUserNotCheckOutViewModelHash();

  @$internal
  @override
  RegisteredUserNotCheckOutViewModel create() =>
      RegisteredUserNotCheckOutViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisteredUserNotCheckOutState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisteredUserNotCheckOutState>(
        value,
      ),
    );
  }
}

String _$registeredUserNotCheckOutViewModelHash() =>
    r'9f61afce20d74af9875011bf6edcf296e06f73e7';

abstract class _$RegisteredUserNotCheckOutViewModel
    extends $Notifier<RegisteredUserNotCheckOutState> {
  RegisteredUserNotCheckOutState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              RegisteredUserNotCheckOutState,
              RegisteredUserNotCheckOutState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                RegisteredUserNotCheckOutState,
                RegisteredUserNotCheckOutState
              >,
              RegisteredUserNotCheckOutState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
