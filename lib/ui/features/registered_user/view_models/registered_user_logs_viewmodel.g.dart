// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registered_user_logs_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RegisteredUserLogsViewModel)
final registeredUserLogsViewModelProvider =
    RegisteredUserLogsViewModelProvider._();

final class RegisteredUserLogsViewModelProvider
    extends
        $NotifierProvider<
          RegisteredUserLogsViewModel,
          RegisteredUserLogsState
        > {
  RegisteredUserLogsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registeredUserLogsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registeredUserLogsViewModelHash();

  @$internal
  @override
  RegisteredUserLogsViewModel create() => RegisteredUserLogsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisteredUserLogsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisteredUserLogsState>(value),
    );
  }
}

String _$registeredUserLogsViewModelHash() =>
    r'026b90838b71a9a7f51076a8abefbd392ac20f1a';

abstract class _$RegisteredUserLogsViewModel
    extends $Notifier<RegisteredUserLogsState> {
  RegisteredUserLogsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<RegisteredUserLogsState, RegisteredUserLogsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RegisteredUserLogsState, RegisteredUserLogsState>,
              RegisteredUserLogsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
