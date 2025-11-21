import 'package:flutter/material.dart';
import 'package:grad_test/screens/permissions_screen.dart';
//import '../utils/permissions_helper.dart';
//import 'package:flutter_accessibility_service/flutter_accessibility_service.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Permissions')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('This app needs 3 permissions to work:'),
            const SizedBox(height: 10),
            const Text('• Usage access\n• Draw over other apps (Overlay)\n• Accessibility service'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await PermissionsHelper.openUsageAccessSettings();
              },
              child: const Text('Grant Usage Access'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                await PermissionsHelper.requestOverlay();
              },
              child: const Text('Grant Overlay Permission'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                await PermissionsHelper.openAccessibilitySettings();
              },
              child: const Text('Open Accessibility Settings'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Re-check (restart app or pop)
                Navigator.of(context).pushReplacementNamed('/');
              },
              child: const Text('Done / Re-check'),
            ),
          ],
        ),
      ),
    );
  }
}
