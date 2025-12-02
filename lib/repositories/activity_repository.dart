import 'package:smart_tracker/models/activity.dart';
import 'package:smart_tracker/services/local_storage_service.dart';

class ActivityRepository {
  final LocalStorageService localStorage;

  ActivityRepository(this.localStorage);

  Future<void> addActivity(Activity activity) async {
    final json = activity.toJson();
    await localStorage.saveActivity(json);
  }

  Future<List<Activity>> getActivities() async {
    final storedList = await localStorage.getRecentActivities();
    return storedList.map((item) => Activity.fromJson(item)).toList();
  }
}
