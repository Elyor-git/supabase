import 'package:supabase_flutter/supabase_flutter.dart';

class ErrorHandler {
  static AuthApiException handle(Object error) {
    if (error is AuthApiException) return error;

    if (error is AuthException) {
      return AuthApiException(error.message);
    }

    return AuthApiException(error.toString());
  }
}
