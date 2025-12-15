import 'package:shared_preferences/shared_preferences.dart';

/// Centralized service for all SharedPreferences access.
///
/// ViewModels depend on this class instead of using the
/// SharedPreferences API directly. This keeps persistence
/// concerns out of the ViewModel layer and makes it easier
/// to change the storage implementation later.
class SharedPrefsService {
  static const String _counterKey = 'counter_value';
  static const String _tasksKey = 'todo_tasks';

  Future<int> getCounterValue() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_counterKey) ?? 0;
  }

  Future<void> setCounterValue(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_counterKey, value);
  }

  Future<List<String>> getTaskStrings() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_tasksKey) ?? <String>[];
  }

  Future<void> setTaskStrings(List<String> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_tasksKey, tasks);
  }
}


