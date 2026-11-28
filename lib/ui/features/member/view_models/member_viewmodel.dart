import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/member/member_repository.dart';
import 'package:carpark/domain/models/member_model.dart';
import 'package:carpark/domain/models/response_model.dart';
import 'package:carpark/domain/models/vehicle_model.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'member_viewmodel.g.dart';

class MemberState {
  const new({
    this.memberId = 0,
    this.name = '',
    this.telephone = '',
    this.type = '',
    this.status = '',
    this.vehicles = const [],
    this.vehicleEditing,
    this.isLoading = false,
  });

  final int memberId;
  final String name;
  final String telephone;
  final String type;
  final String status;
  final List<VehicleModel> vehicles;
  final VehicleModel? vehicleEditing;
  final bool isLoading;

  MemberState copyWith({
    int? memberId,
    String? name,
    String? telephone,
    String? type,
    String? status,
    List<VehicleModel>? vehicles,
    VehicleModel? vehicleEditing,
    bool clearVehicleEditing = false,
    bool? isLoading,
  }) {
    return MemberState(
      memberId: memberId ?? this.memberId,
      name: name ?? this.name,
      telephone: telephone ?? this.telephone,
      type: type ?? this.type,
      status: status ?? this.status,
      vehicles: vehicles ?? this.vehicles,
      vehicleEditing: clearVehicleEditing
          ? null
          : (vehicleEditing ?? this.vehicleEditing),
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@riverpod
class MemberViewModel extends _$MemberViewModel {
  final _log = Logger('MemberViewModel');

  MemberRepository get _memberRepository => getIt<MemberRepository>();

  @override
  MemberState build() => const MemberState();

  void setName(String value) => state = state.copyWith(name: value);
  void setTelephone(String value) => state = state.copyWith(telephone: value);
  void setType(String value) => state = state.copyWith(type: value);
  void setStatus(String value) => state = state.copyWith(status: value);

  void startNewVehicle() {
    state = state.copyWith(
      vehicleEditing: VehicleModel(memberId: state.memberId),
    );
  }

  void startEditVehicle(VehicleModel vehicle) {
    state = state.copyWith(
      vehicleEditing: vehicle.copyWith(memberId: state.memberId),
    );
  }

  void updateVehicleEditing(VehicleModel Function(VehicleModel) update) {
    final current = state.vehicleEditing;
    if (current != null) {
      state = state.copyWith(vehicleEditing: update(current));
    }
  }

  Future<Result<MemberModel>> getMember(int id) async {
    if (id == 0) {
      return Result.ok(MemberModel.empty());
    }
    state = state.copyWith(isLoading: true);
    final result = await _memberRepository.getMember(id);
    if (!ref.mounted) return result;
    switch (result) {
      case Ok<MemberModel>():
        final member = result.value;
        state = state.copyWith(
          memberId: member.id,
          name: member.name ?? '',
          telephone: member.telephone ?? '',
          type: member.type ?? '',
          status: member.status ?? '',
          vehicles: member.vehicles ?? [],
          isLoading: false,
        );
      case Error<MemberModel>():
        _log.warning('Get member failed! ${result.error}');
        state = state.copyWith(isLoading: false);
    }
    return result;
  }

  Future<Result<MemberModel>> reloadMember() => getMember(state.memberId);

  Future<Result<MemberModel>> createMember() async {
    final result = await _memberRepository.createMember(
      MemberModel(
        id: 0,
        name: state.name,
        telephone: state.telephone,
        type: state.type,
        status: state.status,
      ),
    );
    if (result is Error<MemberModel>) {
      _log.warning('Create member failed! ${result.error}');
    }
    return result;
  }

  Future<Result<ResponseModel>> updateMember() async {
    final result = await _memberRepository.updateMember(
      MemberModel(
        id: state.memberId,
        name: state.name,
        telephone: state.telephone,
        type: state.type,
        status: state.status,
      ),
    );
    if (result is Error<ResponseModel>) {
      _log.warning('Update member failed! ${result.error}');
    }
    return result;
  }

  Future<Result<ResponseModel>> createVehicle() async {
    final vehicle = state.vehicleEditing;
    if (vehicle == null) {
      return Result.error(Exception('vehicle is empty!'));
    }

    final result = await _memberRepository.createVehicle(vehicle);
    if (!ref.mounted) return result;
    if (result is Error<ResponseModel>) {
      _log.warning('Create vehicle failed! ${result.error}');
    } else {
      state = state.copyWith(clearVehicleEditing: true);
      await reloadMember();
    }
    return result;
  }

  Future<Result<ResponseModel>> updateVehicle() async {
    final vehicle = state.vehicleEditing;
    if (vehicle == null) {
      return Result.error(Exception('vehicle is empty!'));
    }

    final result = await _memberRepository.updateVehicle(vehicle);
    if (!ref.mounted) return result;
    if (result is Error<ResponseModel>) {
      _log.warning('Update vehicle failed! ${result.error}');
    } else {
      state = state.copyWith(clearVehicleEditing: true);
      await reloadMember();
    }
    return result;
  }

  Future<Result<void>> deleteVehicle(int vehicleId) async {
    final result = await _memberRepository.deleteVehicle(vehicleId);
    if (!ref.mounted) return result;
    if (result is Error<void>) {
      _log.warning('Delete vehicle failed! ${result.error}');
    } else {
      state = state.copyWith(clearVehicleEditing: true);
      await reloadMember();
    }
    return result;
  }
}
