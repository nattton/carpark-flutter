import 'package:carpark/config/injector.dart';
import 'package:carpark/data/models/login_response/user_model.dart';
import 'package:carpark/data/repositories/user/user_repository.dart';
import 'package:carpark/domain/models/response_model.dart';
import 'package:carpark/domain/models/save_user_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_viewmodel.g.dart';

@riverpod
class UserViewModel extends _$UserViewModel {
  UserRepository get _userRepository => getIt<UserRepository>();

  @override
  List<UserModel> build() => const [];

  Future<Result<List<UserModel>>> loadUsers() async {
    final result = await _userRepository.getUserList();
    if (!ref.mounted) return result;
    if (result is Ok<List<UserModel>>) {
      state = result.value;
    }
    return result;
  }

  Future<Result<ResponseModel>> updateUser(SaveUserModel saveUser) async {
    final result = await _userRepository.updateUser(saveUser);
    if (!ref.mounted) return result;
    if (result is Ok<ResponseModel>) {
      await loadUsers();
    }
    return result;
  }
}
