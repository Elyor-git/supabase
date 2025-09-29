import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/db/user_box.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState.initial()) {
    on<HomeEvent>((events, emit) async {
      await events.map(logOut: (_) => _logOut(emit));
    });
  }

  _logOut(Emitter<HomeState> emit) async {
    UserBox.delete();
    await Supabase.instance.client.auth.signOut();
    emit(state.copyWith(success: true));
  }
}
