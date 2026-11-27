// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_player_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LivePlayerViewmodel)
final livePlayerViewmodelProvider = LivePlayerViewmodelProvider._();

final class LivePlayerViewmodelProvider
    extends $NotifierProvider<LivePlayerViewmodel, LivePlayerState> {
  LivePlayerViewmodelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'livePlayerViewmodelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$livePlayerViewmodelHash();

  @$internal
  @override
  LivePlayerViewmodel create() => LivePlayerViewmodel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LivePlayerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LivePlayerState>(value),
    );
  }
}

String _$livePlayerViewmodelHash() =>
    r'ca716c5d28868c60d44cbc24d8bda239a2bf110d';

abstract class _$LivePlayerViewmodel extends $Notifier<LivePlayerState> {
  LivePlayerState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LivePlayerState, LivePlayerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LivePlayerState, LivePlayerState>,
              LivePlayerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
