import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String activityBoxName = "activities";

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(activityBoxName);
  }

  Future<void> saveActivity(Map<String, dynamic> json) async {
    final box = Hive.box(activityBoxName);
    await box.add(json);
  }

  Future<List<Map<String, dynamic>>> getRecentActivities() async {
    final box = Hive.box(activityBoxName);
    return box.values.cast<Map<String, dynamic>>().toList();
  }
}
