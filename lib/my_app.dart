import 'package:carpark/config/injector.dart';
import 'package:carpark/data/repositories/auth/auth_repository.dart';
import 'package:carpark/routing/router.dart';
import 'package:carpark/ui/core/loading_overlay.dart';
import 'package:carpark/ui/core/scroll_behavior.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = router(getIt<AuthRepository>());
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      scrollBehavior: AppCustomScrollBehavior(),
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      builder: AppLoading.init(),
    );
  }
}
