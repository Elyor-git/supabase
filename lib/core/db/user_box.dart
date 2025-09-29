import 'dart:convert';

import 'package:localstorage/localstorage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserBox {
  static const _boxName = 'user_box';

  static void save(User data) {
    localStorage.setItem(_boxName, jsonEncode(data.toJson()));
  }

  static User? get() {
    final data = localStorage.getItem(_boxName);
    if (data == null) return null;

    final Map<String, dynamic> json = jsonDecode(data);

    final user = User.fromJson(json);
    return user;
  }

  static void delete() {
    localStorage.removeItem(_boxName);
  }
}
