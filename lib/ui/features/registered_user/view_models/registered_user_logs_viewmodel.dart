import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/registered_user/registered_user_service_repository.dart';
import 'package:carpark/domain/models/registered_user.dart';
import 'package:carpark/domain/models/registered_user_log.dart';
import 'package:carpark/domain/models/registered_user_logs.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'registered_user_logs_viewmodel.g.dart';

class RegisteredUserLogsState {
  const new({
    this.isLoading = false,
    this.errorMessage,
    this.user,
    this.logs = const [],
  });

  final bool isLoading;
  final String? errorMessage;
  final RegisteredUser? user;
  final RegisteredUserLogList logs;

  RegisteredUserLogsState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    RegisteredUser? user,
    RegisteredUserLogList? logs,
  }) {
    return RegisteredUserLogsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      user: user ?? this.user,
      logs: logs ?? this.logs,
    );
  }
}

@riverpod
class RegisteredUserLogsViewModel extends _$RegisteredUserLogsViewModel {
  RegisteredUserServiceRepository get _repository =>
      getIt<RegisteredUserServiceRepository>();

  @override
  RegisteredUserLogsState build() => const RegisteredUserLogsState();

  Future<Result<RegisteredUserLogs>> getRegisteredUserLogs(int userId) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _repository.getRegisteredUserLogs(userId);
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<RegisteredUserLogs>():
        state = state.copyWith(
          user: result.value.user,
          logs: result.value.logs,
          isLoading: false,
        );
      case Error<RegisteredUserLogs>():
        state = state.copyWith(
          errorMessage: result.error.toString(),
          isLoading: false,
        );
    }
    return result;
  }
}
