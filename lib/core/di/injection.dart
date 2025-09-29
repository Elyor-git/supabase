import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:localstorage/localstorage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/di/injection.config.dart';
import 'package:supabase_test_app/core/router/go_router.dart';


final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  getIt.init();
  await initLocalStorage();
  await Supabase.initialize(
    url: 'https://azydfyggfyflxfenocjn.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF6eWRmeWdnZnlmbHhmZW5vY2puIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTU4ODkyNTMsImV4cCI6MjA3MTQ2NTI1M30.nqMUHGK-jB_NSVF9RGhsmiGVu7FXLsTHTuCUiZo346A',
  );
  getIt.registerLazySingleton<GoRouterConfig>(() => GoRouterConfig());
}
