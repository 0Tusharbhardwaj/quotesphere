import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  // static final FlutterLocalNotificationsPlugin _notificationsPlugin =
  //     FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    // Scaffold notifications will handle this, plugin disabled for web compat.
  }

  static Future<void> showQuoteNotification({required String title, required String body}) async {
    // Disabled plugin for web compilation.
  }
}
