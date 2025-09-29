import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_test_app/core/db/user_box.dart';
import 'package:supabase_test_app/feature/login/domain/repository/login_repository.dart';


part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository _repository;

  LoginBloc(this._repository) : super(const LoginState.initial()) {
    on<LoginEvent>((events, emit) async {
      await events.map(
        login: (event) => _login(event, emit),
        clearError: (_) => _clearError(emit),
      );
    });
  }

  _login(_Login event, Emitter<LoginState> emit) async {
    final request = await _repository.login(
      email: event.email,
      password: event.password,
    );
    request.when(
      (success) {
        if (success.user == null) {
          emit(state.copyWith(errorMessage: 'Unknown Error Occurred'));
        }
        UserBox.save(success.user!);
        emit(state.copyWith(success: true));
      },
      (failure) {
        emit(state.copyWith(errorMessage: failure.message));
      },
    );
  }

  _clearError(Emitter<LoginState> emit) {
    emit(state.copyWith(errorMessage: null));
  }
}
