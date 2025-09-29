import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/network/error/handler.dart';
import 'package:supabase_test_app/core/network/response/either_response.dart';
import 'package:supabase_test_app/feature/sign_up/domain/repository/sign_up_repository.dart';


@Injectable(as: SignUpRepository)
class SignUpRepositoryImpl extends SignUpRepository {
  @override
  ResultResponse<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final AuthResponse response = await Supabase.instance.client.auth.signUp(
        email: email,
        password: password,
      );
      return Success(response);
    } catch (error) {
      return Error(ErrorHandler.handle(error));
    }
  }
}
