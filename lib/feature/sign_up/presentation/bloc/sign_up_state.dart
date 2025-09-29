part of 'sign_up_bloc.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState.initial({
    @Default(false) bool success,
    @Default(false) bool loading,
    String? errorMessage,
  }) = _Initial;
}
