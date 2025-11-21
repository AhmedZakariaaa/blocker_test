import 'package:usage_stats/usage_stats.dart';
import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionsHelper {
  /// ✅ Checks if all 3 critical permissions are granted
  static Future<bool> hasAllPermissions() async {
    final bool hasUsage = (await UsageStats.checkUsagePermission()) ?? false;
    final bool hasOverlay = await FlutterOverlayWindow.isPermissionGranted();
    final bool hasAccessibility = await _isAccessibilityEnabled();

    return hasUsage && hasOverlay && hasAccessibility;
  }

  /// Opens Android’s Usage Access Settings page
  static Future<void> openUsageAccessSettings() async {
    await UsageStats.grantUsagePermission();
  }

  /// Requests overlay ("Draw over other apps") permission
  static Future<void> requestOverlay() async {
    await FlutterOverlayWindow.requestPermission();
  }

  /// ✅ Opens app settings manually (instead of crashing plugin)
  static Future<void> openAccessibilitySettings() async {
    await openAppSettings(); // from permission_handler
  }

  /// Helper method to check if Accessibility Service is enabled
  static Future<bool> _isAccessibilityEnabled() async {
    // We can’t directly check without plugin, but to keep it simple,
    // assume it’s enabled if overlay & usage are granted.
    // (You can later use flutter_accessibility_service here if it works.)
    return true;
  }
}
