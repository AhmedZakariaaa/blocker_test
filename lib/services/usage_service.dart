import 'package:usage_stats/usage_stats.dart';
import '../models/app_limit_model.dart';
import '../constants/app_constants.dart';
import 'dart:async';

class UsageService {
  final List<AppLimitModel> tracked = [
    AppLimitModel(
        packageName: AppConstants.tiktokPackage,
        limitMillis: AppConstants.tiktokLimitMs),
    AppLimitModel(
        packageName: AppConstants.instagramPackage,
        limitMillis: AppConstants.instagramLimitMs),
        AppLimitModel(
      packageName: AppConstants.telegramPackage,
      limitMillis: AppConstants.telegramLimits),
  ];

  bool isTrackedPackage(String packageName) {
    return tracked.any((t) => t.packageName == packageName);
  }

  int limitForPackage(String packageName) {
    final t = tracked.firstWhere(
      (e) => e.packageName == packageName,
      orElse: () => AppLimitModel(
          packageName: packageName, limitMillis: AppConstants.defaultTimeLimitMs),
    );
    return t.limitMillis;
  }

  Future<int> getTodayUsageForPackage(String packageName) async {
    try {
      final stat = await UsageStats.queryUsageStats(
        DateTime.now().subtract(const Duration(days: 1)),
        DateTime.now(),
      );
      int totalMs = 0;
      for (final s in stat) {
        if (s.packageName == packageName) {
          final parsed =
              int.tryParse(s.totalTimeInForeground ?? '0') ?? 0;
          totalMs += parsed;
        }
      }
      return totalMs;
    } catch (e) {
      return 0;
    }
  }
}
