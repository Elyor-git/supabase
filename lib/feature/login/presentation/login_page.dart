import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test_app/core/di/injection.dart';
import 'package:supabase_test_app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:supabase_test_app/feature/login/presentation/login_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginBloc>(),
      child: LoginView(),
    );
  }
}
