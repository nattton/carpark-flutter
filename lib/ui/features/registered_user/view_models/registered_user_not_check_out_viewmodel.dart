import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/registered_user/registered_user_service_repository.dart';
import 'package:carpark/domain/models/registered_user_log.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'registered_user_not_check_out_viewmodel.g.dart';

class RegisteredUserNotCheckOutState {
  const new({
    this.isLoading = false,
    this.errorMessage,
    this.registeredUserLogs = const [],
  });

  final bool isLoading;
  final String? errorMessage;
  final List<RegisteredUserLog> registeredUserLogs;

  RegisteredUserNotCheckOutState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    List<RegisteredUserLog>? registeredUserLogs,
  }) {
    return RegisteredUserNotCheckOutState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      registeredUserLogs: registeredUserLogs ?? this.registeredUserLogs,
    );
  }
}

@riverpod
class RegisteredUserNotCheckOutViewModel
    extends _$RegisteredUserNotCheckOutViewModel {
  RegisteredUserServiceRepository get _repository =>
      getIt<RegisteredUserServiceRepository>();

  @override
  RegisteredUserNotCheckOutState build() =>
      const RegisteredUserNotCheckOutState();

  Future<Result<List<RegisteredUserLog>>> getRegisteredUserNotCheckOut() async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _repository.getNotCheckOutRegisteredUser();
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<List<RegisteredUserLog>>():
        state = state.copyWith(
          registeredUserLogs: result.value,
          isLoading: false,
        );
      case Error<List<RegisteredUserLog>>():
        state = state.copyWith(
          errorMessage: result.error.toString(),
          isLoading: false,
        );
    }
    return result;
  }
}
