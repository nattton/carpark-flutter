import 'dart:async';

import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/camera/camera_repository.dart';
import 'package:carpark/domain/models/models.dart';
import 'package:carpark/utils/result.dart';
import 'package:logging/logging.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'live_player_viewmodel.g.dart';

class LivePlayerState {
  const new({
    this.cameraList = const [],
    this.cameraMap = const {},
  });

  final List<CameraModel> cameraList;
  final Map<String, CameraModel> cameraMap;
}

@Riverpod(keepAlive: true)
class LivePlayerViewmodel extends _$LivePlayerViewmodel {
  final _log = Logger('LivePlayerViewmodel');

  CameraRepository get _cameraRepository => getIt<CameraRepository>();

  final mainPlayer = Player();
  final sidePlayer = Player();
  final cardPlayer = Player();

  late final mainController = VideoController(mainPlayer);
  late final sideController = VideoController(sidePlayer);
  late final cardController = VideoController(cardPlayer);

  @override
  LivePlayerState build() {
    ref.onDispose(() {
      unawaited(mainPlayer.dispose());
      unawaited(sidePlayer.dispose());
      unawaited(cardPlayer.dispose());
    });
    return const LivePlayerState();
  }

  Future<void> playEntrance() async {
    final cameraMain = state.cameraMap['ENTRANCE'];
    if (cameraMain != null) {
      await mainPlayer.open(Media(cameraMain.toUrl()));
    }
    final cameraSide = state.cameraMap['IN_SIDE'];
    if (cameraSide != null) {
      await sidePlayer.open(Media(cameraSide.toUrl()));
    }
    final cameraCard = state.cameraMap['CARD'];
    if (cameraCard != null) {
      await cardPlayer.open(Media(cameraCard.toUrl()));
    }
  }

  Future<void> playExit() async {
    final cameraMain = state.cameraMap['EXIT'];
    if (cameraMain != null) {
      await mainPlayer.open(Media(cameraMain.toUrl()));
    }
    final cameraSide = state.cameraMap['OUT_SIDE'];
    if (cameraSide != null) {
      await sidePlayer.open(Media(cameraSide.toUrl()));
    }
  }

  Future<void> stopAll() async {
    await mainPlayer.stop();
    await sidePlayer.stop();
    await cardPlayer.stop();
  }

  Future<void> getCamera() async {
    final result = await _cameraRepository.getCameraList();
    switch (result) {
      case Ok<List<CameraModel>>():
        final cameras = result.value;
        state = LivePlayerState(
          cameraList: cameras,
          cameraMap: {for (final cam in cameras) cam.name: cam},
        );
        await playEntrance();
      case Error<List<CameraModel>>():
        _log.warning('Get camera failed! ${result.error}');
    }
  }
}
