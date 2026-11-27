// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exit_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExitViewModel)
final exitViewModelProvider = ExitViewModelProvider._();

final class ExitViewModelProvider
    extends $NotifierProvider<ExitViewModel, void> {
  ExitViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exitViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exitViewModelHash();

  @$internal
  @override
  ExitViewModel create() => ExitViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$exitViewModelHash() => r'ecb915c0bd1e01d39e48adabdc44b2efb6d8c9cc';

abstract class _$ExitViewModel extends $Notifier<void> {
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
