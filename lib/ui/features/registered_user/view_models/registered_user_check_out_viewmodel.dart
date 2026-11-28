import 'package:carpark/config/injector.dart';
import 'package:carpark/data/models/registered_user/registered_user_check_out_request.dart';
import 'package:carpark/data/repositories/registered_user/registered_user_service_repository.dart';
import 'package:carpark/domain/models/registered_user_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'registered_user_check_out_viewmodel.g.dart';

class RegisteredUserCheckOutState {
  const new({
    this.isLoading = false,
    this.errorMessage,
    this.registeredUser,
  });

  final bool isLoading;
  final String? errorMessage;
  final RegisteredUserModel? registeredUser;

  RegisteredUserCheckOutState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    RegisteredUserModel? registeredUser,
  }) {
    return RegisteredUserCheckOutState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      registeredUser: registeredUser ?? this.registeredUser,
    );
  }
}

@riverpod
class RegisteredUserCheckOutViewModel
    extends _$RegisteredUserCheckOutViewModel {
  RegisteredUserServiceRepository get _repository =>
      getIt<RegisteredUserServiceRepository>();

  @override
  RegisteredUserCheckOutState build() => const RegisteredUserCheckOutState();

  Future<Result<RegisteredUserModel>> checkOut(String generatedId) async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await _repository.checkOutRegisteredUser(
      RegisteredUserCheckOutRequest(generatedId: generatedId),
    );
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<RegisteredUserModel>():
        state = state.copyWith(
          registeredUser: result.value,
          isLoading: false,
        );
      case Error<RegisteredUserModel>():
        state = state.copyWith(
          errorMessage: result.error.toString(),
          isLoading: false,
        );
    }
    return result;
  }
}
