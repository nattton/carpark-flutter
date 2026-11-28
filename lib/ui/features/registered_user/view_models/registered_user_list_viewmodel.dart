import 'package:carpark/config/injector.dart';
import 'package:carpark/data/models/registered_user/list_registered_user_param.dart';
import 'package:carpark/data/repositories/registered_user/registered_user_service_repository.dart';
import 'package:carpark/domain/models/registered_user.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'registered_user_list_viewmodel.g.dart';

enum RegisteredUserListMode { list, creating, updating }

class RegisteredUserListState {
  const new({
    this.mode = RegisteredUserListMode.list,
    this.isLoading = false,
    this.errorMessage,
    this.registeredUsers = const [],
  });

  final RegisteredUserListMode mode;
  final bool isLoading;
  final String? errorMessage;
  final List<RegisteredUser> registeredUsers;

  RegisteredUserListState copyWith({
    RegisteredUserListMode? mode,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    List<RegisteredUser>? registeredUsers,
  }) {
    return RegisteredUserListState(
      mode: mode ?? this.mode,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      registeredUsers: registeredUsers ?? this.registeredUsers,
    );
  }
}

@riverpod
class RegisteredUserListViewModel extends _$RegisteredUserListViewModel {
  RegisteredUserServiceRepository get _repository =>
      getIt<RegisteredUserServiceRepository>();

  @override
  RegisteredUserListState build() => const RegisteredUserListState();

  Future<Result<List<RegisteredUser>>> getRegisteredUserList() async {
    state = state.copyWith(
      mode: RegisteredUserListMode.list,
      isLoading: true,
      clearError: true,
    );

    final result = await _repository.getRegisteredUsers(
      const ListRegisteredUserParam(search: ''),
    );
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<List<RegisteredUser>>():
        state = state.copyWith(
          registeredUsers: result.value,
          isLoading: false,
        );
      case Error<List<RegisteredUser>>():
        state = state.copyWith(
          errorMessage: result.error.toString(),
          isLoading: false,
        );
    }
    return result;
  }

  Future<Result<List<RegisteredUser>>> searchRegisteredUser(
    String searchText,
  ) async {
    state = state.copyWith(
      mode: RegisteredUserListMode.list,
      isLoading: true,
      clearError: true,
    );

    final result = await _repository.getRegisteredUsers(
      ListRegisteredUserParam(search: searchText),
    );
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<List<RegisteredUser>>():
        state = state.copyWith(
          registeredUsers: result.value,
          isLoading: false,
        );
      case Error<List<RegisteredUser>>():
        state = state.copyWith(
          errorMessage: result.error.toString(),
          isLoading: false,
        );
    }
    return result;
  }

  void startCreating() {
    state = state.copyWith(mode: RegisteredUserListMode.creating);
  }

  void startUpdating() {
    state = state.copyWith(mode: RegisteredUserListMode.updating);
  }
}
