import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/visitor/visitor_repository.dart';
import 'package:carpark/domain/models/visitor_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'visitor_detail_viewmodel.g.dart';

@riverpod
class VisitorDetailViewModel extends _$VisitorDetailViewModel {
  final _log = Logger('VisitorDetailViewModel');

  VisitorRepository get _visitorRepository => getIt<VisitorRepository>();

  @override
  Future<VisitorModel> build(int visitorId) async {
    if (visitorId <= 0) {
      return VisitorModel.empty();
    }
    final result = await _visitorRepository.getVisitor(visitorId);
    switch (result) {
      case Ok<VisitorModel>():
        return result.value;
      case Error<VisitorModel>():
        _log.warning('getVisitor failed! ${result.error}');
        throw result.error;
    }
  }
}
