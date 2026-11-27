// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserViewModel)
final userViewModelProvider = UserViewModelProvider._();

final class UserViewModelProvider
    extends $NotifierProvider<UserViewModel, List<UserModel>> {
  UserViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userViewModelHash();

  @$internal
  @override
  UserViewModel create() => UserViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<UserModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<UserModel>>(value),
    );
  }
}

String _$userViewModelHash() => r'7d0b52b2044ceb99504db80233982138f8acef7b';

abstract class _$UserViewModel extends $Notifier<List<UserModel>> {
  List<UserModel> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<UserModel>, List<UserModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<UserModel>, List<UserModel>>,
              List<UserModel>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
