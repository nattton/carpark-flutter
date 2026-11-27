// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visitor_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VisitorViewmodel)
final visitorViewmodelProvider = VisitorViewmodelProvider._();

final class VisitorViewmodelProvider
    extends $NotifierProvider<VisitorViewmodel, VisitorState> {
  VisitorViewmodelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visitorViewmodelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visitorViewmodelHash();

  @$internal
  @override
  VisitorViewmodel create() => VisitorViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VisitorState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VisitorState>(value),
    );
  }
}

String _$visitorViewmodelHash() => r'cc49aa128350080fd6d57b24e2dd1b02a0247bdf';

abstract class _$VisitorViewmodel extends $Notifier<VisitorState> {
  VisitorState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<VisitorState, VisitorState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<VisitorState, VisitorState>,
              VisitorState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
