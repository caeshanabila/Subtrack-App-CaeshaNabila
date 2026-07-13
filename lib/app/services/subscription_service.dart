import 'package:supabase_flutter/supabase_flutter.dart';

import '/app/models/subscription.dart';
import '/app/services/supabase_service.dart';
import 'package:flutter/foundation.dart';

class SubscriptionService {
  static SupabaseClient get client => SupabaseService.client;

  static Future<List<Subscription>> getSubscriptions() async {
    final user = client.auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    final response = await client
        .from('subscriptions')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return response
        .map<Subscription>((item) => Subscription.fromJson(item))
        .toList();
  }

  static Future<void> addSubscription(Subscription subscription) async {
    await client.from('subscriptions').insert(subscription.toJson());
  }

  static Future<void> deleteSubscription(String id) async {
    await client.from('subscriptions').delete().eq('id', id);
  }

  static Future<void> updateSubscription(Subscription subscription) async {
    final response = await client
        .from('subscriptions')
        .update({
          'service_name': subscription.serviceName,
          'description': subscription.description,
          'category': subscription.category,
          'price': subscription.price,
          'billing_cycle': subscription.billingCycle,
          'next_payment_date': subscription.nextPaymentDate?.toIso8601String(),
          'payment_method': subscription.paymentMethod,
          'reminder_days': subscription.reminderDays,
          'updated_at': DateTime.now().toIso8601String(),
        })
        .eq('id', subscription.id!)
        .select();

    debugPrint("UPDATE RESULT : $response");
  }
}
