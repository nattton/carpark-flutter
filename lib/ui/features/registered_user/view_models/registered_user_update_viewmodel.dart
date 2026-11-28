import 'package:carpark/config/injector.dart';
import 'package:carpark/data/models/registered_user/update_registered_user_request.dart';
import 'package:carpark/data/repositories/registered_user/registered_user_service_repository.dart';
import 'package:carpark/domain/models/null_time_model.dart';
import 'package:carpark/domain/models/registered_user.dart';
import 'package:carpark/domain/models/registered_user_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'registered_user_update_viewmodel.g.dart';

enum RegisteredUserUpdateStatus {
  initial,
  loading,
  loadSuccess,
  loadFailure,
  updating,
  updateSuccess,
  updateFailure,
  selectingExpiredDate,
  selectExpiredDateSuccess,
  selectType,
  failure,
}

class RegisteredUserUpdateState {
  const new({
    this.status = RegisteredUserUpdateStatus.initial,
    this.registeredUser = const RegisteredUser(),
    this.message = '',
  });

  final RegisteredUserUpdateStatus status;
  final RegisteredUser registeredUser;
  final String message;

  RegisteredUserUpdateState copyWith({
    RegisteredUserUpdateStatus? status,
    RegisteredUser? registeredUser,
    String? message,
  }) {
    return RegisteredUserUpdateState(
      status: status ?? this.status,
      registeredUser: registeredUser ?? this.registeredUser,
      message: message ?? this.message,
    );
  }
}

@riverpod
class RegisteredUserUpdateViewModel extends _$RegisteredUserUpdateViewModel {
  RegisteredUserServiceRepository get _repository =>
      getIt<RegisteredUserServiceRepository>();

  @override
  RegisteredUserUpdateState build() => const RegisteredUserUpdateState();

  Future<Result<RegisteredUserModel>> getRegisteredUser(int id) async {
    state = state.copyWith(status: RegisteredUserUpdateStatus.loading);

    final result = await _repository.getRegisteredUser(id);
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<RegisteredUserModel>():
        state = state.copyWith(
          status: RegisteredUserUpdateStatus.loadSuccess,
          registeredUser: result.value,
        );
      case Error<RegisteredUserModel>():
        state = state.copyWith(
          status: RegisteredUserUpdateStatus.loadFailure,
          message: result.error.toString(),
        );
    }
    return result;
  }

  Future<Result<RegisteredUserModel>> updateRegisteredUser(
    UpdateRegisteredUserRequest request,
  ) async {
    state = state.copyWith(status: RegisteredUserUpdateStatus.updating);

    final result = await _repository.updateRegisteredUser(request);
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<RegisteredUserModel>():
        state = state.copyWith(
          status: RegisteredUserUpdateStatus.updateSuccess,
          registeredUser: result.value,
        );
      case Error<RegisteredUserModel>():
        state = state.copyWith(
          status: RegisteredUserUpdateStatus.updateFailure,
          message: result.error.toString(),
        );
    }
    return result;
  }

  void selectExpiredDate(List<DateTime?> expiredDates) {
    state = state.copyWith(
      status: RegisteredUserUpdateStatus.selectingExpiredDate,
    );
    state = state.copyWith(
      status: RegisteredUserUpdateStatus.selectExpiredDateSuccess,
      registeredUser: state.registeredUser.copyWith(
        expiredDate: NullTimeModel(valid: true, time: expiredDates[0]),
      ),
    );
  }

  void selectType(String type) {
    state = state.copyWith(
      status: RegisteredUserUpdateStatus.selectType,
      registeredUser: state.registeredUser.copyWith(type: type),
    );
  }
}
