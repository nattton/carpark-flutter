import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/printer/printer_repository.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'printer_viewmodel.g.dart';

class PrinterState {
  const new({
    this.printerName,
    this.printerList = const [],
  });

  final String? printerName;
  final List<String> printerList;

  PrinterState copyWith({
    String? printerName,
    bool clearPrinterName = false,
    List<String>? printerList,
  }) {
    return PrinterState(
      printerName: clearPrinterName ? null : (printerName ?? this.printerName),
      printerList: printerList ?? this.printerList,
    );
  }
}

@riverpod
class PrinterViewModel extends _$PrinterViewModel {
  final _log = Logger('PrinterViewModel');

  PrinterRepository get _printerRepository => getIt<PrinterRepository>();

  @override
  PrinterState build() => const PrinterState();

  Future<void> getPrinter() async {
    final result = await _printerRepository.printerName;
    if (!ref.mounted) return;
    if (result == null) {
      _log.warning('Get Printer name failed');
    }
    state = state.copyWith(
      printerName: result,
      clearPrinterName: result == null,
    );
  }

  Future<Result<void>> updatePrinter(String printerName) async {
    final result = await _printerRepository.updatePrinter(printerName);
    if (!ref.mounted) return result;
    if (result is Error<void>) {
      _log.warning('Update Printer name failed! ${result.error}');
    }
    await getPrinter();
    return result;
  }

  Future<void> getPrinterList() async {
    final printers = await _printerRepository.getPrinterList();
    if (!ref.mounted) return;
    state = state.copyWith(printerList: printers);
  }
}
