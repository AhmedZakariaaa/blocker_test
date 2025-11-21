import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../models/app_limit_model.dart';

class StorageHelper {
  static const _boxName = 'focus_mvp_box';

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
    await Hive.openBox(_boxName);
  }

  static Future<void> saveAppLimits(List<AppLimitModel> list) async {
    final box = Hive.box(_boxName);
    final j = list.map((e) => e.toJson()).toList();
    await box.put('limits', j);
  }

  static List<AppLimitModel> loadAppLimits() {
    final box = Hive.box(_boxName);
    final raw = box.get('limits', defaultValue: []);
    if (raw is List) {
      return raw.map((e) => AppLimitModel.fromJson(Map<String, dynamic>.from(e))).toList();
    }
    return [];
  }
}
