// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registered_user_check_in_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisteredUserCheckInViewmodel)
final registeredUserCheckInViewmodelProvider =
    RegisteredUserCheckInViewmodelProvider._();

final class RegisteredUserCheckInViewmodelProvider
    extends $NotifierProvider<RegisteredUserCheckInViewmodel, void> {
  RegisteredUserCheckInViewmodelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registeredUserCheckInViewmodelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registeredUserCheckInViewmodelHash();

  @$internal
  @override
  RegisteredUserCheckInViewmodel create() => RegisteredUserCheckInViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$registeredUserCheckInViewmodelHash() =>
    r'5a1b9152803897f1e265d599cfe47cd53ee9b5c6';

abstract class _$RegisteredUserCheckInViewmodel extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
