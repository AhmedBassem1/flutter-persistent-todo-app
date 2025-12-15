/// Simple data model representing a single to‑do item.
///
/// This model is intentionally minimal and contains no UI or
/// persistence logic. It can be extended later (e.g. to add
/// an "isCompleted" flag) without changing the view layer.
class TodoModel {
  const TodoModel({
    required this.title,
  });

  /// Human‑readable task text shown in the UI.
  final String title;

  /// Serializes this model to a primitive representation that can
  /// be stored in SharedPreferences (as a list of strings).
  String toStorageString() => title;

  /// Creates a model instance from a string stored in SharedPreferences.
  factory TodoModel.fromStorageString(String value) {
    return TodoModel(title: value);
  }
}


