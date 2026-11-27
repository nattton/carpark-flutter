import 'dart:async';

import 'package:carpark/config/constants.dart';
import 'package:carpark/domain/models/camera_model.dart';
import 'package:carpark/ui/features/live_player/view_models/live_player_viewmodel.dart';
import 'package:carpark/ui/features/setting/view_models/printer_viewmodel.dart';
import 'package:carpark/ui/features/setting/view_models/setting_viewmodel.dart';
import 'package:carpark/ui/features/setting/views/camera_list_card.dart';
import 'package:carpark/utils/result.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class SettingScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends ConsumerState<SettingScreen> {
  final _ipAddressController = TextEditingController();
  final _portController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _pathController = TextEditingController();

  void alertError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!kIsWeb) {
        unawaited(
          ref.read(printerViewModelProvider.notifier).getPrinterList(),
        );
        unawaited(ref.read(printerViewModelProvider.notifier).getPrinter());
      }
      unawaited(ref.read(livePlayerViewmodelProvider.notifier).getCamera());
    });
  }

  @override
  Widget build(BuildContext context) {
    final cameraList = ref.watch(
      livePlayerViewmodelProvider.select((state) => state.cameraList),
    );
    final printerState = ref.watch(printerViewModelProvider);

    return ListView.builder(
      itemCount: cameraList.length + 2,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Card(
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    'Printer : ',
                    style: TextStyle(
                      fontFamily: kDefaultFont,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DropdownButton<String>(
                  hint: const Text('Select Printer ...'),
                  value: printerState.printerName,
                  icon: const Icon(Icons.print),
                  elevation: 16,
                  style: const TextStyle(color: Colors.deepPurple),
                  underline: Container(
                    height: 2,
                    color: Colors.deepPurpleAccent,
                  ),
                  onChanged: (value) {
                    if (value != null) {
                      unawaited(
                        ref
                            .read(printerViewModelProvider.notifier)
                            .updatePrinter(value),
                      );
                    }
                  },
                  items: printerState.printerList.map<DropdownMenuItem<String>>(
                    (value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    },
                  ).toList(),
                ),
              ],
            ),
          );
        }
        if (index == 1) {
          return CameraListCard(
            camera: CameraModel(
              id: 0,
              name: '',
              ipAddress: '',
              port: '',
              username: '',
              password: '',
              path: '',
            ),
            onTap: () {},
          );
        }
        return CameraListCard(
          camera: cameraList[index - 2],
          onTap: () => onPressedRow(context, cameraList[index - 2]),
        );
      },
    );
  }

  @override
  void dispose() {
    _ipAddressController.dispose();
    _portController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _pathController.dispose();
    super.dispose();
  }

  Future<void> onPressedRow(BuildContext context, CameraModel camera) async {
    _ipAddressController.text = camera.ipAddress;
    _portController.text = camera.port;
    _usernameController.text = camera.username;
    _passwordController.text = camera.password;
    _pathController.text = camera.path;

    await Alert(
      context: context,
      title: 'Camera : ${camera.name}',
      content: Column(
        children: [
          const SizedBox(height: 8),
          TextField(
            controller: _ipAddressController,
            autocorrect: false,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: 'IP Address',
              suffixIcon: const Icon(Icons.account_circle),
              contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _portController,
            autocorrect: false,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Port',
              suffixIcon: const Icon(Icons.account_circle),
              contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _usernameController,
            autocorrect: false,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              labelText: 'Username',
              suffixIcon: const Icon(Icons.account_circle),
              contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _passwordController,
            autocorrect: false,
            obscureText: true,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              labelText: 'Password',
              suffixIcon: const Icon(Icons.lock),
              contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _pathController,
            autocorrect: false,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: 'Path',
              suffixIcon: const Icon(Icons.account_circle),
              contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
      buttons: [
        DialogButton(
          onPressed: () async {
            await saveCamera(camera);
          },
          child: const Text(
            'Save',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ],
    ).show();
  }

  Future<void> saveCamera(CameraModel camera) async {
    final cameraUpdate = camera.copyWith(
      ipAddress: _ipAddressController.text,
      port: _portController.text,
      username: _usernameController.text,
      password: _passwordController.text,
      path: _pathController.text,
    );
    final result = await ref
        .read(settingViewModelProvider.notifier)
        .updateCamera(cameraUpdate);
    switch (result) {
      case Ok<CameraModel>():
        if (!mounted) return;
        GoRouter.of(context).pop();
      case Error<CameraModel>():
        alertError(result.error.toString());
    }
  }
}
