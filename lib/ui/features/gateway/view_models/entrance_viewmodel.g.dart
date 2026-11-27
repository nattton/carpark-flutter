// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entrance_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EntranceViewModel)
final entranceViewModelProvider = EntranceViewModelProvider._();

final class EntranceViewModelProvider
    extends $NotifierProvider<EntranceViewModel, void> {
  EntranceViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'entranceViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$entranceViewModelHash();

  @$internal
  @override
  EntranceViewModel create() => EntranceViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$entranceViewModelHash() => r'f4b28342b5c063f0e034be7a4205c49cd1c3721e';

abstract class _$EntranceViewModel extends $Notifier<void> {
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
