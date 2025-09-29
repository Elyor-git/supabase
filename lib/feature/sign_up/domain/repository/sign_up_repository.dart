import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_app/core/network/response/either_response.dart';

abstract class SignUpRepository {
  ResultResponse<AuthResponse> signUp({
    required String email,
    required String password,
  });
}
