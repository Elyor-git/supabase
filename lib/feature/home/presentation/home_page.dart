import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test_app/core/di/injection.dart';
import 'package:supabase_test_app/feature/home/presentation/bloc/home_bloc.dart';
import 'package:supabase_test_app/feature/home/presentation/home_view.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeBloc>(),
      child: HomeView(),
    );
  }
}
