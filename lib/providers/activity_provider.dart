import 'package:flutter/material.dart';
import 'package:smart_tracker/models/activity.dart';
import 'package:smart_tracker/repositories/activity_repository.dart';

class ActivityProvider extends ChangeNotifier {
  final ActivityRepository repository;
  List<Activity> activities = [];

  ActivityProvider(this.repository);

  Future<void> addActivity(Activity activity) async {
    await repository.addActivity(activity);
    activities.add(activity);
    notifyListeners();
  }

  Future<void> loadActivities() async {
    activities = await repository.getActivities();
    notifyListeners();
  }

  void deleteActivity(String id) {
    activities.removeWhere((a) => a.id == id);
    // implement repository delete if needed
    notifyListeners();
  }
}
