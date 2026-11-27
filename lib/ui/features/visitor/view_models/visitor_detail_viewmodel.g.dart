// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visitor_detail_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VisitorDetailViewModel)
final visitorDetailViewModelProvider = VisitorDetailViewModelFamily._();

final class VisitorDetailViewModelProvider
    extends $AsyncNotifierProvider<VisitorDetailViewModel, VisitorModel> {
  VisitorDetailViewModelProvider._({
    required VisitorDetailViewModelFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'visitorDetailViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$visitorDetailViewModelHash();

  @override
  String toString() {
    return r'visitorDetailViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  VisitorDetailViewModel create() => VisitorDetailViewModel();

  @override
  bool operator ==(Object other) {
    return other is VisitorDetailViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$visitorDetailViewModelHash() =>
    r'011ba7925aaab94770cec0a9e71fadebf8eb89a4';

final class VisitorDetailViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          VisitorDetailViewModel,
          AsyncValue<VisitorModel>,
          VisitorModel,
          FutureOr<VisitorModel>,
          int
        > {
  VisitorDetailViewModelFamily._()
    : super(
        retry: null,
        name: r'visitorDetailViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VisitorDetailViewModelProvider call(int visitorId) =>
      VisitorDetailViewModelProvider._(argument: visitorId, from: this);

  @override
  String toString() => r'visitorDetailViewModelProvider';
}

abstract class _$VisitorDetailViewModel extends $AsyncNotifier<VisitorModel> {
  late final _$args = ref.$arg as int;
  int get visitorId => _$args;

  FutureOr<VisitorModel> build(int visitorId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<VisitorModel>, VisitorModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VisitorModel>, VisitorModel>,
              AsyncValue<VisitorModel>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
