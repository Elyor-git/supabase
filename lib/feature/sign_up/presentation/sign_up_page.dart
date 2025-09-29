import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test_app/core/di/injection.dart';
import 'package:supabase_test_app/feature/sign_up/presentation/bloc/sign_up_bloc.dart';
import 'package:supabase_test_app/feature/sign_up/presentation/sign_up_view.dart';


class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignUpBloc>(),
      child: SignUpView(),
    );
  }
}
