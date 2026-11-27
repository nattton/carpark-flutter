// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'last_gate_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LastGateViewmodel)
final lastGateViewmodelProvider = LastGateViewmodelProvider._();

final class LastGateViewmodelProvider
    extends $NotifierProvider<LastGateViewmodel, LastGateState> {
  LastGateViewmodelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lastGateViewmodelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lastGateViewmodelHash();

  @$internal
  @override
  LastGateViewmodel create() => LastGateViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LastGateState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LastGateState>(value),
    );
  }
}

String _$lastGateViewmodelHash() => r'257b4e35d8553c96202074acb01914ad86a74255';

abstract class _$LastGateViewmodel extends $Notifier<LastGateState> {
  LastGateState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LastGateState, LastGateState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LastGateState, LastGateState>,
              LastGateState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
