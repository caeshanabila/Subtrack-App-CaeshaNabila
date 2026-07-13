import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings android = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const InitializationSettings settings = InitializationSettings(
      android: android,
    );

    await notifications.initialize(settings: settings);
  }

  static Future<void> showReminder({
    required String title,

    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'subscription_channel',

          'Subscription Reminder',

          channelDescription: 'Subscription payment reminder',

          importance: Importance.high,

          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await notifications.show(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),

      title: title,

      body: body,

      notificationDetails: details,
    );
  }
}
