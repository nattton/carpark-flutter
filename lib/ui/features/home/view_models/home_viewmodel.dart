import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class HomeViewModel extends _$HomeViewModel {
  final _log = Logger('HomeViewModel');

  @override
  String build() => 'Car Park';

  void setTitle(String title) {
    state = title;
    _log.info('setTitle: $title');
  }
}
