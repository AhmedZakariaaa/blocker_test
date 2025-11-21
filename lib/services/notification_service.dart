import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../constants/app_constants.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(const InitializationSettings(android: android, iOS: ios));
    
    // Create notification channel for Android
    await _createNotificationChannel();
  }
  
  static Future<void> _createNotificationChannel() async {
    const androidChannel = AndroidNotificationChannel(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      description: AppConstants.notificationChannelDescription,
      importance: Importance.max,
    );
    
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(androidChannel);
  }

  static Future<void> showSimpleNotification({required String title, required String body}) async {
    const android = AndroidNotificationDetails(
      AppConstants.notificationChannelId, 
      AppConstants.notificationChannelName, 
      importance: Importance.max, 
      priority: Priority.high
    );
    const det = NotificationDetails(android: android);
    await _plugin.show(0, title, body, det);
  }
}
