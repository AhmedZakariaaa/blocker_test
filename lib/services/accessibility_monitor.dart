import 'dart:async';
import 'package:flutter_accessibility_service/flutter_accessibility_service.dart';
import 'package:flutter_accessibility_service/accessibility_event.dart';

typedef AppOpenCallback = FutureOr<void> Function(String packageName);

class AccessibilityMonitor {
  StreamSubscription<AccessibilityEvent>? _sub;

  Future<void> startListening(AppOpenCallback callback) async {
    // Ensure permission
    final enabled = await FlutterAccessibilityService.isAccessibilityPermissionEnabled();
    if (!enabled) {
      final granted = await FlutterAccessibilityService.requestAccessibilityPermission();
      if (!granted) {
        // Permission not granted — exit or fallback
        return;
      }
    }

    // Start listening
    _sub = FlutterAccessibilityService.accessStream.listen((event) {
      final pkg = event.packageName;
      if (pkg == null || pkg.isEmpty) return;
      callback(pkg);
    });
  }

  Future<void> stopListening() async {
    await _sub?.cancel();
    _sub = null;
  }
}
