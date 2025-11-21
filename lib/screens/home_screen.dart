import 'package:flutter/material.dart';
import '../services/usage_service.dart';
import 'overlay_block_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final UsageService _usage = UsageService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Focus MVP - Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('MVP Home — Tracked apps: TikTok, Instagram'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // For testing: open overlay manually
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OverlayBlockScreen(packageName: 'test.package')));
              },
              child: const Text('Show Block Screen (manual)'),
            ),
          ],
        ),
      ),
    );
  }
}
