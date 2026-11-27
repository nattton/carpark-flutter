import 'dart:async';

import 'package:carpark/domain/models/registered_user.dart';
import 'package:carpark/domain/models/registered_user_model.dart';
import 'package:carpark/routing/routes.dart';
import 'package:carpark/ui/features/registered_user_check_in/registered_user_check_in.dart';
import 'package:carpark/utils/result.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RegisteredUserCheckInWidget extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<RegisteredUserCheckInWidget> createState() =>
      _RegisteredUserCheckInWidgetState();
}

class _RegisteredUserCheckInWidgetState
    extends ConsumerState<RegisteredUserCheckInWidget> {
  final _barcodeController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _barcodeController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _barcodeController.text;
    _barcodeController.clear();
    _focusNode.requestFocus();

    final result = await ref
        .read(registeredUserCheckInViewmodelProvider.notifier)
        .checkInRegisteredUser(text);
    if (!mounted) return;
    switch (result) {
      case Ok<RegisteredUserModel>():
        await alertCheckIn(context, result.value);
      case Error<RegisteredUserModel>():
        await alertError(context, result.error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _barcodeController,
      autofocus: true,
      autocorrect: false,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        suffixIcon: GestureDetector(
          onTap: () => unawaited(_submit()),
          child: const Icon(Icons.barcode_reader),
        ),
        contentPadding: const EdgeInsets.all(8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(0)),
      ),
      onSubmitted: (_) => unawaited(_submit()),
      focusNode: _focusNode,
    );
  }

  Future<void> alertCheckIn(
    BuildContext context,
    RegisteredUser registeredUser,
  ) async {
    await showDialog<Widget>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Check In'),
          content: Text('ลงเวลาเข้าโดย ${registeredUser.thaiName}'),
          actions: [
            TextButton(
              onPressed: () async {
                context.pop();
                await context.push(
                  Routes.registeredUserLogsWithId(registeredUser.id),
                );
              },
              child: const Text('ดูประวัติการเข้าใช้งาน'),
            ),
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('ปิด'),
            ),
          ],
        );
      },
    );
  }

  Future<void> alertError(BuildContext context, String msg) async {
    await showDialog<Widget>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Check In Error!'),
          content: Text(msg),
          actions: [
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
