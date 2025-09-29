import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_test_app/core/extensions/font_extension.dart';
import 'package:supabase_test_app/core/extensions/text_extension.dart';
import 'package:supabase_test_app/core/theme/app_theme.dart';
import 'package:supabase_test_app/core/widgets/button.dart';
import 'package:supabase_test_app/core/widgets/secondary_button.dart';
import 'package:supabase_test_app/core/widgets/textfield.dart';
import 'package:supabase_test_app/feature/login/presentation/bloc/login_bloc.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final emailCont = TextEditingController();
  final passwordCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LoginBloc>();
    return Scaffold(
      bottomNavigationBar: BlocBuilder<LoginBloc, LoginState>(
        builder: (_, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  Button(
                    loading: state.loading,
                    weight: double.maxFinite,
                    onPressed: () => bloc.add(
                      LoginEvent.login(
                        email: emailCont.text.trim(),
                        password: passwordCont.text.trim(),
                      ),
                    ),
                    text: 'Login',
                  ),
                  SecondaryButton(
                    weight: double.maxFinite,
                    onPressed: () => context.push('/sign_up'),
                    text: 'Sign Up',
                  ),
                ],
              ),
            ),
          );
        },
      ),
      body: BlocListener<LoginBloc, LoginState>(
        listener: (_, state) {
          if (state.errorMessage != null) {
            Fluttertoast.showToast(msg: state.errorMessage!);
            bloc.add(LoginEvent.clearError());
          }
          if (state.success) {
            context.go('/');
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              'Login'.s(20).w(TypeWeight.bold).c(context.colors.onPrimary),
              Column(
                spacing: 8,
                children: [
                  CustomTextField(
                    context: context,
                    hintText: 'Email',
                    controller: emailCont,
                  ),
                  CustomTextField(
                    context: context,
                    hintText: 'Password',
                    controller: passwordCont,
                  ),
                ],
              ),
              SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
