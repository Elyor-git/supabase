part of 'sign_up_bloc.dart';

@freezed
abstract class SignUpEvent with _$SignUpEvent {
  const factory SignUpEvent.signUp({
    required String email,
    required String password,
  }) = _SignUp;

  const factory SignUpEvent.clearError() = _ClearError;

}
