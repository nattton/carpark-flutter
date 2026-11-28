import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/auth/auth_repository.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'logout_viewmodel.g.dart';

@riverpod
class LogoutViewModel extends _$LogoutViewModel {
  final _log = Logger('LogoutViewModel');

  AuthRepository get _authRepository => getIt<AuthRepository>();

  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<Result<void>> logout() async {
    state = const AsyncLoading();
    final result = await _authRepository.logout();
    if (!ref.mounted) return result;
    if (result is Error<void>) {
      _log.warning('Logout failed! ${result.error}');
      state = AsyncError(result.error, StackTrace.current);
    } else {
      state = const AsyncData(null);
    }
    return result;
  }
}
