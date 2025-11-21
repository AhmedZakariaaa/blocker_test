import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'services/background_service.dart';
import 'services/notification_service.dart';
import 'screens/home_screen.dart';
import 'screens/permissions_screen.dart';
import 'utils/permissions_helper.dart';



@pragma('vm:entry-point')
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize notification service first to create the channel
  await NotificationService.initialize();
  
  // Initialize background service (but don't start it yet)
  await BackgroundService.initialize();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const RootDecider(),
    );
  }
}

/// Show permissions screen if missing, otherwise home.
class RootDecider extends StatefulWidget {
  const RootDecider({super.key});
  @override
  State<RootDecider> createState() => _RootDeciderState();
}

class _RootDeciderState extends State<RootDecider> {
  bool _ready = false;
  bool _hasPermissions = false;

  @override
  void initState() {
    super.initState();
    checkAll();
  }

  Future<void> checkAll() async {
    final ok = await PermissionsHelper.hasAllPermissions();
    setState(() {
      _hasPermissions = ok;
      _ready = true;
    });
    
    // Start background service if permissions are granted
    if (ok) {
      print("Done");
      await BackgroundService.startService();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    return _hasPermissions ? const HomeScreen() : const PermissionsScreen();
  }
}
