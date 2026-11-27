import 'package:carpark/config/injector.dart';
import 'package:carpark/data/models/registered_user/registered_user_check_in_request.dart';
import 'package:carpark/data/repositories/registered_user/registered_user_service_repository.dart';
import 'package:carpark/domain/models/registered_user_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'registered_user_check_in_viewmodel.g.dart';

class CheckInEmptyException implements Exception {
  @override
  String toString() {
    return 'Generated ID is required!';
  }
}

class CheckInInvalidException implements Exception {
  @override
  String toString() {
    return 'Generated ID is incorrect!';
  }
}

@riverpod
class RegisteredUserCheckInViewmodel extends _$RegisteredUserCheckInViewmodel {
  final _log = Logger('RegisteredUserCheckInViewmodel');

  RegisteredUserServiceRepository get _repository =>
      getIt<RegisteredUserServiceRepository>();

  @override
  void build() {}

  Future<Result<RegisteredUserModel>> checkInRegisteredUser(
    String generatedId,
  ) async {
    if (generatedId.isEmpty) {
      return Result.error(CheckInEmptyException());
    }

    if (!Uuid.isValidUUID(fromString: generatedId)) {
      return Result.error(CheckInInvalidException());
    }

    final result = await _repository.checkInRegisteredUser(
      RegisteredUserCheckInRequest(generatedId: generatedId),
    );
    if (result is Error<RegisteredUserModel>) {
      _log.warning('checkInRegisteredUser failed! ${result.error}');
    }
    return result;
  }
}
