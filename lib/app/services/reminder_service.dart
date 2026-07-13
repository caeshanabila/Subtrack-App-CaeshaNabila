import '/app/models/subscription.dart';
import '/app/services/notification_service.dart';

class ReminderService {
  static Future<void> checkReminder(List<Subscription> subscriptions) async {
    final now = DateTime.now();

    for (final item in subscriptions) {
      if (item.nextPaymentDate == null) {
        continue;
      }

      final daysLeft = item.nextPaymentDate!.difference(now).inDays;

      final reminderDays = item.reminderDays ?? 3;

      if (daysLeft <= reminderDays && daysLeft >= 0) {
        await NotificationService.showReminder(
          title: "🐻 Tracky Reminder",

          body:
              "${item.serviceName} renews in $daysLeft days. Prepare Rp ${item.price?.toStringAsFixed(0) ?? "0"}",
        );
      }
    }
  }
}
