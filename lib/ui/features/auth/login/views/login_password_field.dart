import 'package:carpark/ui/features/auth/login/view_models/login_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class LoginPasswordField extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final password = ref.watch(
      loginViewModelProvider.select((state) => state.password),
    );
    final obscurePassword = ref.watch(
      loginViewModelProvider.select((state) => state.obscurePassword),
    );
    return TextFormField(
      initialValue: password,
      autocorrect: false,
      obscureText: obscurePassword,
      decoration: InputDecoration(
        labelText: 'Password',
        suffixIcon: GestureDetector(
          onTap: () {
            ref.read(loginViewModelProvider.notifier).toggleObscurePassword();
          },
          child: const Icon(Icons.lock),
        ),
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onChanged: (value) =>
          ref.read(loginViewModelProvider.notifier).setPassword(value),
      onFieldSubmitted: (_) =>
          ref.read(loginViewModelProvider.notifier).login(),
    );
  }
}
