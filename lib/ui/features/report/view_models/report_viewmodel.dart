import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/report/report_repository.dart';
import 'package:carpark/domain/models/report_traffic_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'report_viewmodel.g.dart';

@riverpod
class ReportViewModel extends _$ReportViewModel {
  ReportRepository get _reportRepository => getIt<ReportRepository>();

  @override
  void build() {}

  Future<Result<List<ReportTrafficModel>>> getReportTraffic({
    required String type,
    required String date,
    required String dateTo,
  }) {
    return _reportRepository.reportTraffic(type, date, dateTo);
  }
}
