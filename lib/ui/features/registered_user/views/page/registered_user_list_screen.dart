import 'dart:async';

import 'package:carpark/domain/models/registered_user.dart';
import 'package:carpark/routing/routes.dart';
import 'package:carpark/ui/features/registered_user/view_models/registered_user_create_viewmodel.dart';
import 'package:carpark/ui/features/registered_user/view_models/registered_user_list_viewmodel.dart';
import 'package:carpark/ui/features/registered_user/view_models/registered_user_update_viewmodel.dart';
import 'package:carpark/ui/features/registered_user/views/page/registered_user_create.dart';
import 'package:carpark/ui/features/registered_user/views/page/registered_user_update_screen.dart';
import 'package:carpark/ui/features/registered_user/views/registered_user_list_header_widget.dart';
import 'package:carpark/ui/features/registered_user/views/registered_user_list_row_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RegisteredUserListScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<RegisteredUserListScreen> createState() =>
      _RegisteredUserListScreenState();

  static Widget get page => const RegisteredUserListScreen();
}

class _RegisteredUserListScreenState
    extends ConsumerState<RegisteredUserListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(registeredUserCreateViewModelProvider.notifier).initialize();
      unawaited(
        ref
            .read(registeredUserListViewModelProvider.notifier)
            .getRegisteredUserList(),
      );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(registeredUserListViewModelProvider);

    switch (state.mode) {
      case RegisteredUserListMode.creating:
        return const RegisteredUserCreate();
      case RegisteredUserListMode.updating:
        return const RegisteredUserUpdateScreen();
      case RegisteredUserListMode.list:
        return Column(
          children: [
            _buildSearchBar(),
            const RegisteredUserListHeaderWidget(),
            Expanded(
              child: Builder(
                builder: (context) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.errorMessage != null) {
                    return Center(child: Text(state.errorMessage!));
                  }
                  return _buildList(state.registeredUsers);
                },
              ),
            ),
          ],
        );
    }
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              autocorrect: false,
              controller: _searchController,
              onChanged: onSearchTextChanged,
              decoration: InputDecoration(
                labelText: 'Search',
                suffixIcon: GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    onSearchTextChanged('');
                  },
                  child: const Icon(Icons.clear),
                ),
                contentPadding: const EdgeInsets.all(20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton(
            onPressed: () {
              ref
                  .read(registeredUserListViewModelProvider.notifier)
                  .startCreating();
            },
            icon: const Icon(Icons.person_add),
            tooltip: 'สร้างผู้ติดต่อใหม่',
          ),
        ),
      ],
    );
  }

  Widget _buildList(List<RegisteredUser> registeredUsers) {
    return ListView.builder(
      itemCount: registeredUsers.length,
      itemBuilder: (context, index) {
        return RegisteredUserRowWidget(
          user: registeredUsers[index],
          onTapViewLogs: () async {
            await context.push(
              Routes.registeredUserLogsWithId(registeredUsers[index].id),
            );
          },
          onEditTap: () {
            ref
                .read(registeredUserListViewModelProvider.notifier)
                .startUpdating();
            unawaited(
              ref
                  .read(registeredUserUpdateViewModelProvider.notifier)
                  .getRegisteredUser(registeredUsers[index].id),
            );
          },
        );
      },
    );
  }

  void onSearchTextChanged(String text) {
    unawaited(
      ref
          .read(registeredUserListViewModelProvider.notifier)
          .searchRegisteredUser(text),
    );
  }
}
