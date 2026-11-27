import 'package:carpark/routing/routes.dart';
import 'package:carpark/ui/features/member/view_models/member_list_viewmodel.dart';
import 'package:carpark/ui/features/member/views/member_list_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MemberListView extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRunning = ref.watch(
      memberListViewModelProvider.select((state) => state.isLoading),
    );

    if (isRunning) {
      return const Center(child: CircularProgressIndicator());
    }

    final filteredMembers = ref.watch(
      memberListViewModelProvider.select((state) => state.filteredMembers),
    );
    return ListView.builder(
      itemCount: filteredMembers.length,
      itemBuilder: (context, index) {
        return MemberListCard(
          member: filteredMembers[index],
          onTap: () => context.push(
            Routes.memberWithId(filteredMembers[index].id),
          ),
        );
      },
    );
  }
}
