import 'package:carpark/ui/features/live_player/view_models/live_player_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_kit_video/media_kit_video.dart';

class LivePlayerWidget extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final livePlayer = ref.read(livePlayerViewmodelProvider.notifier);
    var width = MediaQuery.of(context).size.width / 2 - 60;
    var height = (MediaQuery.of(context).size.width / 2 - 60) * 9.0 / 16.0;

    if ((height * 2) + 100 > MediaQuery.of(context).size.height) {
      height = MediaQuery.of(context).size.height / 2 - 50;
      width = (MediaQuery.of(context).size.width / 2 - 50) * 16.0 / 9.0;
    }
    return Column(
      children: [
        SizedBox(
          width: width,
          height: height,
          child: Video(controller: livePlayer.mainController),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: width,
          height: height,
          child: Video(controller: livePlayer.sideController),
        ),
      ],
    );
  }
}
