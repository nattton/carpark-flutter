// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gate_log_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GateLogViewmodel)
final gateLogViewmodelProvider = GateLogViewmodelProvider._();

final class GateLogViewmodelProvider
    extends $NotifierProvider<GateLogViewmodel, GateLogState> {
  GateLogViewmodelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gateLogViewmodelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gateLogViewmodelHash();

  @$internal
  @override
  GateLogViewmodel create() => GateLogViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GateLogState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GateLogState>(value),
    );
  }
}

String _$gateLogViewmodelHash() => r'3161f0c78bf7f65bb1a3818337f9ee6f168ce3cb';

abstract class _$GateLogViewmodel extends $Notifier<GateLogState> {
  GateLogState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<GateLogState, GateLogState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<GateLogState, GateLogState>,
              GateLogState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
