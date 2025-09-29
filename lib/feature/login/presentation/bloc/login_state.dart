part of 'login_bloc.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState.initial({
    @Default(false) bool loading,
    @Default(false) bool success,
    String? errorMessage,
  }) = _Initial;
}
