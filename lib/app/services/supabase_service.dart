import 'package:supabase_flutter/supabase_flutter.dart';

import '/config/supabase_config.dart';

class SupabaseService {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: SupabaseConfig.url,
      publishableKey: SupabaseConfig.publishableKey,
    );
  }

  static SupabaseClient get client {
    return Supabase.instance.client;
  }

  static Future<void> addSubscription({
    required Map<String, dynamic> data,
  }) async {
    final user = client.auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    data['user_id'] = user.id;

    await client.from('subscriptions').insert(data);
  }
}
