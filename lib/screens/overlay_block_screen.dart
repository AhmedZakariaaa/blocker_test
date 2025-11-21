import 'package:flutter/material.dart';
import '../services/overlay_service.dart';

class OverlayBlockScreen extends StatelessWidget {
  final String packageName;
  const OverlayBlockScreen({super.key, required this.packageName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blocked')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('⛔ $packageName is currently blocked', textAlign: TextAlign.center, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Return to Home'),
              onPressed: () async {
                // Close overlay and return to app
                final svc = OverlayService();
                await svc.closeOverlay();
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
