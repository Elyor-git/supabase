import 'package:flutter/material.dart';
import 'package:supabase_test_app/core/di/injection.dart';
import 'package:supabase_test_app/core/router/go_router.dart';
import 'package:supabase_test_app/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const SupaBaseTestApp());
}

class SupaBaseTestApp extends StatelessWidget {
  const SupaBaseTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      routerConfig: getIt<GoRouterConfig>().goRouterConfig,
    );
  }
}
