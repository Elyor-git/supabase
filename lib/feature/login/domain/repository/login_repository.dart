import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/network/response/either_response.dart';

abstract class LoginRepository {
  ResultResponse<AuthResponse> login({
    required String email,
    required String password,
  });
}
