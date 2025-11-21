import 'dart:async';
import 'package:flutter_background_service/flutter_background_service.dart';
import '../constants/app_constants.dart';
import 'accessibility_monitor.dart';
import 'usage_service.dart';
import 'overlay_service.dart';
import 'notification_service.dart';

class BackgroundService {
  static Future<void> initialize() async {
    final service = FlutterBackgroundService();

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        isForegroundMode: true,
        autoStart: false, // Don't auto-start until permissions are granted
        notificationChannelId: AppConstants.notificationChannelId,
        initialNotificationTitle: AppConstants.backgroundServiceTitle,
        initialNotificationContent: AppConstants.backgroundServiceContent,
      ),
      iosConfiguration: IosConfiguration(),
    );

    // Don't start the service immediately - wait for permissions
    // service.startService();
  }
  
  static Future<void> startService() async {
    final service = FlutterBackgroundService();
    await service.startService();
  }
}

/// onStart runs in background isolate on Android
@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  // Start notification & overlay helpers
  await NotificationService.initialize();

  final accessibility = AccessibilityMonitor();
  final usage = UsageService();
  final overlay = OverlayService();

  // Listen for opened app from accessibility monitor
  accessibility.startListening((String packageName) async {
    // skip system or own package if needed
    if (usage.isTrackedPackage(packageName)) {
      // get today's usage millis
      final usedMs = await usage.getTodayUsageForPackage(packageName);
      final limitMs = usage.limitForPackage(packageName);

      if (usedMs >= limitMs) {
        await overlay.showBlock(packageName);
        await NotificationService.showSimpleNotification(
          title: 'App blocked',
          body: '$packageName usage limit reached',
        );
      }
    }
    print("📱 Foreground app detected: $packageName");

  });

  // Optionally poll every minute to update usage-based behaviors
  Timer.periodic(const Duration(seconds: 20), (t) async {
    // Could update aggregated stats or sync with storage
  });
}
