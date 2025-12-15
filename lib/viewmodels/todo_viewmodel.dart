import '../core/storage/shared_prefs_service.dart';
import '../models/todo_model.dart';

/// ViewModel responsible for the to‑do list feature.
///
/// - Holds the list of [TodoModel] items and loading state.
/// - Interacts with [SharedPrefsService] for persistence.
/// - Contains no widget code or calls to `setState`.
class TodoViewModel {
  TodoViewModel({required SharedPrefsService sharedPrefsService})
      : _sharedPrefsService = sharedPrefsService;

  final SharedPrefsService _sharedPrefsService;

  final List<TodoModel> tasks = <TodoModel>[];
  bool isLoading = true;

  /// Loads tasks from persistent storage.
  Future<void> loadTasks() async {
    isLoading = true;
    final stored = await _sharedPrefsService.getTaskStrings();
    tasks
      ..clear()
      ..addAll(stored.map(TodoModel.fromStorageString));
    isLoading = false;
  }

  /// Adds a new task and persists the updated list.
  Future<void> addTask(String title) async {
    tasks.add(TodoModel(title: title));
    await _persistTasks();
  }

  /// Removes the task at [index] and persists the updated list.
  Future<void> removeTaskAt(int index) async {
    tasks.removeAt(index);
    await _persistTasks();
  }

  Future<void> _persistTasks() async {
    final asStrings = tasks.map((t) => t.toStorageString()).toList();
    await _sharedPrefsService.setTaskStrings(asStrings);
  }
}


