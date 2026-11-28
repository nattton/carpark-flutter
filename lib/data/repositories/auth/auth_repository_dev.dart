import 'package:carpark/data/repositories/auth/auth_repository.dart';
import 'package:carpark/utils/result.dart';
import 'package:injectable/injectable.dart';

@dev
@Singleton(as: AuthRepository)
class AuthRepositoryDev extends AuthRepository {
  bool _isAuthenticated = true;

  @override
  Future<bool> get isAuthenticated => Future.value(_isAuthenticated);

  @override
  Future<Result<void>> login({
    required String username,
    required String password,
  }) async {
    _isAuthenticated = true;
    notifyListeners();
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> logout() async {
    _isAuthenticated = false;
    notifyListeners();
    return const Result.ok(null);
  }
}
