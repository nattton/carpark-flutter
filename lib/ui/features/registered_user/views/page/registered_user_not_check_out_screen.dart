import 'dart:async';

import 'package:carpark/domain/models/registered_user_log.dart';
import 'package:carpark/routing/routes.dart';
import 'package:carpark/ui/features/registered_user/view_models/registered_user_not_check_out_viewmodel.dart';
import 'package:carpark/ui/features/registered_user/views/registered_user_not_check_out_header_widget.dart';
import 'package:carpark/ui/features/registered_user/views/registered_user_not_check_out_row_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RegisteredUserNotCheckOutScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<RegisteredUserNotCheckOutScreen> createState() =>
      _RegisteredUserNotCheckOutScreenState();

  static Widget get page => const RegisteredUserNotCheckOutScreen();
}

class _RegisteredUserNotCheckOutScreenState
    extends ConsumerState<RegisteredUserNotCheckOutScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        ref
            .read(registeredUserNotCheckOutViewModelProvider.notifier)
            .getRegisteredUserNotCheckOut(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(registeredUserNotCheckOutViewModelProvider);

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.errorMessage != null) {
      return Center(child: Text(state.errorMessage!));
    }
    return RegisteredUserNotCheckOutListWidget(
      registeredUserLog: state.registeredUserLogs,
    );
  }
}

class RegisteredUserNotCheckOutListWidget extends StatelessWidget {
  const new({
    required this.registeredUserLog,
    super.key,
  });

  final List<RegisteredUserLog> registeredUserLog;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const RegisteredUserNotCheckOutHeaderWidget(),
        Expanded(
          child: ListView.builder(
            itemCount: registeredUserLog.length,
            itemBuilder: (context, index) {
              return RegisteredUserNotCheckOutRowWidget(
                log: registeredUserLog[index],
                onTap: () async {
                  await context.push(
                    Routes.registeredUserLogsWithId(
                      registeredUserLog[index].registeredUser!.id,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
