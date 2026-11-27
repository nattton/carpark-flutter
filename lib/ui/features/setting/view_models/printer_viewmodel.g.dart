// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'printer_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PrinterViewModel)
final printerViewModelProvider = PrinterViewModelProvider._();

final class PrinterViewModelProvider
    extends $NotifierProvider<PrinterViewModel, PrinterState> {
  PrinterViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'printerViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$printerViewModelHash();

  @$internal
  @override
  PrinterViewModel create() => PrinterViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PrinterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PrinterState>(value),
    );
  }
}

String _$printerViewModelHash() => r'f65fd0099041f7406aee9199150f57910118e953';

abstract class _$PrinterViewModel extends $Notifier<PrinterState> {
  PrinterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PrinterState, PrinterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PrinterState, PrinterState>,
              PrinterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
