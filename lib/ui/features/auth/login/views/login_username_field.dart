import 'package:carpark/ui/features/auth/login/view_models/login_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class LoginUsernameField extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final username = ref.watch(
      loginViewModelProvider.select((state) => state.username),
    );
    return TextFormField(
      initialValue: username,
      autocorrect: false,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: 'Username',
        suffixIcon: const Icon(Icons.account_circle),
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onChanged: (value) =>
          ref.read(loginViewModelProvider.notifier).setUsername(value),
    );
  }
}
