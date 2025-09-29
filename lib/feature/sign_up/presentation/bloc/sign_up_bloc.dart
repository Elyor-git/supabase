import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:supabase_test_app/core/db/user_box.dart';
import 'package:supabase_test_app/feature/sign_up/domain/repository/sign_up_repository.dart';


part 'sign_up_bloc.freezed.dart';
part 'sign_up_event.dart';
part 'sign_up_state.dart';

@injectable
class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final SignUpRepository _repository;

  SignUpBloc(this._repository) : super(const SignUpState.initial()) {
    on<SignUpEvent>((events, emit) async {
      await events.map(
        signUp: (event) => _signIn(event, emit),
        clearError: (_) => _clearError(emit),
      );
    });
  }

  _signIn(_SignUp event, Emitter<SignUpState> emit) async {
    emit(state.copyWith(loading: true));
    final request = await _repository.signUp(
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
    emit(state.copyWith(loading: false));
  }

  _clearError(Emitter<SignUpState> emit) {
    emit(state.copyWith(errorMessage: null));
  }
}
