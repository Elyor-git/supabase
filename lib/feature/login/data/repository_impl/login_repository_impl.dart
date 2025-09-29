import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/network/error/handler.dart';
import 'package:supabase_test_app/core/network/response/either_response.dart';
import 'package:supabase_test_app/feature/login/domain/repository/login_repository.dart';


@Injectable(as: LoginRepository)
class LoginRepositoryImpl extends LoginRepository {
  LoginRepositoryImpl();

  @override
  ResultResponse<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final AuthResponse response = await Supabase.instance.client.auth
          .signInWithPassword(email: email, password: password);

      return Success(response);
    } catch (error) {
      return Error(ErrorHandler.handle(error));
    }
  }
}
