part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState.initial({
    @Default(false) bool loading,
    @Default(false) bool success,
}) = _Initial;
}
