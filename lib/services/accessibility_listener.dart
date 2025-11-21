import 'package:flutter/services.dart';

class AccessibilityListener {
  static const MethodChannel _channel = MethodChannel('app_channel');

  static void initialize(Function(String packageName) onAppChanged) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onAppChanged') {
        final packageName = call.arguments as String;
        onAppChanged(packageName);
      }
    });
  }
}
