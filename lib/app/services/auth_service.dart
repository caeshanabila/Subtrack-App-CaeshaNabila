import 'package:supabase_flutter/supabase_flutter.dart';

import '/app/services/supabase_service.dart';

class AuthService {
  static SupabaseClient get _client {
    return SupabaseService.client;
  }

  static Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );

    final user = response.user;

    if (user == null) {
      throw Exception("Register failed");
    }

    await _client.from('profiles').insert({'id': user.id, 'full_name': name});
  }

  static Future<void> login({
    required String email,

    required String password,
  }) async {
    await _client.auth.signInWithPassword(email: email, password: password);
  }

  static Future<void> logout() async {
    await _client.auth.signOut();
  }

  static User? get currentUser {
    return _client.auth.currentUser;
  }
}
