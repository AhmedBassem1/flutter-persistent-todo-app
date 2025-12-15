import 'package:flutter/material.dart';

import '../models/todo_model.dart';

/// Reusable widget to display a single [TodoModel] item.
///
/// Keeping this in a separate file slightly simplifies the
/// main to‑do view and makes it easy to tweak the visual
/// representation of a task in one place.
class TodoItem extends StatelessWidget {
  const TodoItem({
    super.key,
    required this.todo,
    required this.onDelete,
  });

  final TodoModel todo;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(todo.title),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline),
        onPressed: onDelete,
        tooltip: 'Delete task',
      ),
    );
  }
}


