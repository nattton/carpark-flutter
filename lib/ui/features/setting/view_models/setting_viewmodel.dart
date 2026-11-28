import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/camera/camera_repository.dart';
import 'package:carpark/domain/models/camera_model.dart';
import 'package:carpark/ui/features/live_player/view_models/live_player_viewmodel.dart';
import 'package:carpark/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'setting_viewmodel.g.dart';

@riverpod
class SettingViewModel extends _$SettingViewModel {
  CameraRepository get _cameraRepository => getIt<CameraRepository>();

  @override
  void build() {}

  Future<Result<CameraModel>> updateCamera(CameraModel camera) async {
    final livePlayer = ref.read(livePlayerViewmodelProvider.notifier);
    final result = await _cameraRepository.updateCamera(camera);
    if (result is Ok<CameraModel>) {
      await livePlayer.getCamera();
    }
    return result;
  }
}
