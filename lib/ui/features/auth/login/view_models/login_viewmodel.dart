import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/auth/auth_repository.dart';
import 'package:carpark/utils/result.dart';
import 'package:dio/dio.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_viewmodel.g.dart';

class LoginState {
  const new({
    this.username = '',
    this.password = '',
    this.obscurePassword = true,
    this.loginStatus = const AsyncData(false),
  });

  final String username;
  final String password;
  final bool obscurePassword;
  final AsyncValue<bool> loginStatus;

  LoginState copyWith({
    String? username,
    String? password,
    bool? obscurePassword,
    AsyncValue<bool>? loginStatus,
  }) {
    return LoginState(
      username: username ?? this.username,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      loginStatus: loginStatus ?? this.loginStatus,
    );
  }
}

@riverpod
class LoginViewModel extends _$LoginViewModel {
  final _log = Logger('LoginViewModel');

  AuthRepository get _authRepository => getIt<AuthRepository>();

  @override
  LoginState build() => const LoginState();

  void setUsername(String value) {
    state = state.copyWith(username: value);
  }

  void setPassword(String value) {
    state = state.copyWith(password: value);
  }

  void toggleObscurePassword() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  Future<void> login() async {
    final usernameValue = state.username;
    final passwordValue = state.password;

    state = state.copyWith(loginStatus: const AsyncLoading());

    try {
      if (usernameValue.isEmpty || passwordValue.isEmpty) {
        throw Exception('Username and password are required');
      }

      if (usernameValue.length < 3 || passwordValue.length < 3) {
        throw Exception(
          'Username and password must be at least 3 characters',
        );
      }

      final result = await _authRepository.login(
        username: usernameValue,
        password: passwordValue,
      );
      if (!ref.mounted) return;
      if (result is Error<void>) {
        _log.warning('Login failed! ${result.error}');
        final error = result.error;
        if (error is DioException) {
          final data = error.response?.data;
          if (data is Map) {
            throw Exception(data['message']);
          }
          throw error;
        }
        throw result.error;
      }

      state = const LoginState(loginStatus: AsyncData(true));
    } on Object catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(loginStatus: AsyncError(error, stackTrace));
    }
  }
}
