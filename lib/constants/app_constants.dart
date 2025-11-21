/// App constants for Focus MVP
class AppConstants {
  // App info
  static const String appName = 'Focus MVP';
  static const String appVersion = '1.0.0';
  
  // Notification channels
  static const String notificationChannelId = 'focus_mvp_channel';
  static const String notificationChannelName = 'Focus MVP';
  static const String notificationChannelDescription = 'Notifications for app blocking and monitoring';
  
  // Background service
  static const String backgroundServiceTitle = 'Focus MVP';
  static const String backgroundServiceContent = 'Monitoring apps';
  
  // Tracked apps (package names)
  static const String tiktokPackage = 'com.zhiliaoapp.musically';
  static const String instagramPackage = 'com.instagram.android';
  static const String telegramPackage = "org.telegram.messenger";

  // Default time limits (in milliseconds)
  static const int defaultTimeLimitMs = 60 * 60 * 1000; // 1 hour
  static const int tiktokLimitMs = 60 * 60 * 1000; // 1 hour
  static const int instagramLimitMs = 60 * 60 * 1000; // 1 hour
  static const int telegramLimits = 0; //60 * 60 * 1000; // 1 hour
  
  // Overlay settings
  static const String overlayTitle = 'Focus Block';
  static const int overlayHeight = 600;
  static const int overlayWidth = 400;
  
  // Storage keys
  static const String storageKeyAppLimits = 'app_limits';
  static const String storageKeyUsageStats = 'usage_stats';
  static const String storageKeySettings = 'app_settings';
}
