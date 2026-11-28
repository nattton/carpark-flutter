import 'dart:io';

import 'package:carpark/config/injector.dart';
import 'package:carpark/data/models/registered_user/create_registered_user_request.dart';
import 'package:carpark/data/repositories/card_reader/id_card_service_repository.dart';
import 'package:carpark/data/repositories/registered_user/registered_user_service_repository.dart';
import 'package:carpark/domain/models/id_card_entity.dart';
import 'package:carpark/domain/models/registered_user_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'registered_user_create_viewmodel.g.dart';

enum RegisteredUserCreateStatus {
  initial,
  reading,
  readSuccess,
  readFailure,
  creating,
  createSuccess,
  createFailure,
  savingPhoto,
  savePhotoSuccess,
  savePhotoFailure,
  selectingExpiredDate,
  selectExpiredDateSuccess,
  failure,
}

class RegisteredUserCreateState {
  const new({
    required this.expiredDate,
    this.status = RegisteredUserCreateStatus.initial,
    this.id = 0,
    this.idCard = '',
    this.engName = '',
    this.thaiName = '',
    this.birthdate = '',
    this.gender = '',
    this.address = '',
    this.telephone = '',
    this.type = '',
    this.photoUrl = '',
    this.message = '',
  });

  factory initial() => RegisteredUserCreateState(
    expiredDate: DateFormat('yyyy-MM-dd').format(DateTime.now()),
  );

  final RegisteredUserCreateStatus status;
  final int id;
  final String idCard;
  final String engName;
  final String thaiName;
  final String birthdate;
  final String gender;
  final String address;
  final String telephone;
  final String type;
  final String expiredDate;
  final String photoUrl;
  final String message;

  RegisteredUserCreateState copyWith({
    RegisteredUserCreateStatus? status,
    int? id,
    String? idCard,
    String? engName,
    String? thaiName,
    String? birthdate,
    String? gender,
    String? address,
    String? telephone,
    String? type,
    String? expiredDate,
    String? photoUrl,
    String? message,
  }) {
    return RegisteredUserCreateState(
      status: status ?? this.status,
      id: id ?? this.id,
      idCard: idCard ?? this.idCard,
      engName: engName ?? this.engName,
      thaiName: thaiName ?? this.thaiName,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      telephone: telephone ?? this.telephone,
      type: type ?? this.type,
      expiredDate: expiredDate ?? this.expiredDate,
      photoUrl: photoUrl ?? this.photoUrl,
      message: message ?? this.message,
    );
  }
}

@riverpod
class RegisteredUserCreateViewModel extends _$RegisteredUserCreateViewModel {
  RegisteredUserServiceRepository get _repository =>
      getIt<RegisteredUserServiceRepository>();
  IdCardServiceRepository get _idCardRepository =>
      getIt<IdCardServiceRepository>();

  @override
  RegisteredUserCreateState build() => RegisteredUserCreateState.initial();

  void initialize() {
    state = RegisteredUserCreateState.initial();
  }

  Future<Result<IDCardEntity>> readIdCard() async {
    state = state.copyWith(status: RegisteredUserCreateStatus.reading);

    final result = await _idCardRepository.readIdCard();
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<IDCardEntity>():
        final r = result.value;
        state = state.copyWith(
          status: RegisteredUserCreateStatus.readSuccess,
          idCard: r.id,
          engName: r.engName,
          thaiName: r.thaiName,
          birthdate: r.birthdate,
          gender: r.genderName(),
          address: r.address,
          photoUrl: r.photoUrl(),
        );
      case Error<IDCardEntity>():
        state = state.copyWith(
          status: RegisteredUserCreateStatus.readFailure,
          message: result.error.toString(),
        );
    }
    return result;
  }

  Future<Result<RegisteredUserModel>> createRegisteredUser(
    CreateRegisteredUserRequest request,
  ) async {
    state = state.copyWith(status: RegisteredUserCreateStatus.creating);

    final result = await _repository.createRegisteredUser(request);
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<RegisteredUserModel>():
        final r = result.value;
        state = state.copyWith(
          status: RegisteredUserCreateStatus.createSuccess,
          id: r.id,
          idCard: r.idCard,
          engName: r.engName,
          thaiName: r.thaiName,
          birthdate: r.birthdate,
          gender: r.gender,
          address: r.address,
          telephone: r.telephone,
          type: r.type,
          expiredDate: r.expiredDate?.toDateString() ?? '',
        );
        await savePhoto();
      case Error<RegisteredUserModel>():
        state = state.copyWith(
          status: RegisteredUserCreateStatus.createFailure,
          message: result.error.toString(),
        );
    }
    return result;
  }

  Future<void> savePhoto() async {
    if (state.photoUrl.isNotEmpty) {
      state = state.copyWith(status: RegisteredUserCreateStatus.savingPhoto);
      try {
        final photoFile = await _tempImage(state.idCard);
        final downloadResult = await _idCardRepository.downloadPhoto(
          state.photoUrl,
          photoFile.path,
        );
        if (!ref.mounted) return;
        if (downloadResult is Error<void>) {
          state = state.copyWith(
            status: RegisteredUserCreateStatus.savePhotoFailure,
            message: downloadResult.error.toString(),
          );
          return;
        }
        final uploadResult = await _repository.addPhotoToRegisteredUser(
          state.id,
          photoFile,
        );
        if (!ref.mounted) return;
        switch (uploadResult) {
          case Ok<RegisteredUserModel>():
            state = state.copyWith(
              status: RegisteredUserCreateStatus.savePhotoSuccess,
            );
          case Error<RegisteredUserModel>():
            state = state.copyWith(
              status: RegisteredUserCreateStatus.savePhotoFailure,
              message: uploadResult.error.toString(),
            );
        }
      } on Exception catch (e) {
        if (!ref.mounted) return;
        state = state.copyWith(
          status: RegisteredUserCreateStatus.savePhotoFailure,
          message: e.toString(),
        );
      }
    }
  }

  Future<File> _tempImage(String type) async {
    final directory = await getTemporaryDirectory();
    return File('${directory.path}/$type.jpg');
  }

  void selectExpiredDate(List<DateTime?> expiredDates) {
    state = state.copyWith(
      status: RegisteredUserCreateStatus.selectingExpiredDate,
    );
    if (expiredDates.isNotEmpty && expiredDates[0] != null) {
      state = state.copyWith(
        status: RegisteredUserCreateStatus.selectExpiredDateSuccess,
        expiredDate: DateFormat('yyyy-MM-dd').format(expiredDates[0]!),
      );
    }
  }
}
