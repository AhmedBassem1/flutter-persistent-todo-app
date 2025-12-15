import 'package:flutter/material.dart';

import '../core/storage/shared_prefs_service.dart';
import '../viewmodels/todo_viewmodel.dart';
import '../widgets/todo_item.dart';

/// View for the to‑do list feature.
///
/// Responsible only for:
/// - building UI widgets
/// - wiring inputs to [TodoViewModel] methods
/// - calling `setState` when the ViewModel state changes
class TodoView extends StatefulWidget {
  const TodoView({super.key});

  @override
  State<TodoView> createState() => _TodoViewState();
}

class _TodoViewState extends State<TodoView> {
  late final TodoViewModel _viewModel;
  final TextEditingController _taskController = TextEditingController();
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _viewModel = TodoViewModel(
      sharedPrefsService: SharedPrefsService(),
    );

    // Load persisted tasks when the view is first created.
    _viewModel.loadTasks().then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  /// Validates and adds a task via the ViewModel.
  Future<void> _addTask() async {
    final text = _taskController.text.trim();

    // Simple input validation: do not allow empty/whitespace tasks.
    if (text.isEmpty) {
      setState(() {
        _errorText = 'Please enter a task before adding.';
      });
      return;
    }

    await _viewModel.addTask(text);

    if (!mounted) return;

    setState(() {
      _taskController.clear();
      _errorText = null;
    });
  }

  Future<void> _removeTask(int index) async {
    await _viewModel.removeTaskAt(index);
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To‑Do List (Week 2)'),
        centerTitle: true,
      ),
      body: _viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Add a new task:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      // Expanded TextField to type the task title.
                      Expanded(
                        child: TextField(
                          controller: _taskController,
                          decoration: InputDecoration(
                            labelText: 'Task description',
                            border: const OutlineInputBorder(),
                            errorText: _errorText,
                          ),
                          onChanged: (_) {
                            // Clear error as soon as user starts typing again.
                            if (_errorText != null) {
                              setState(() {
                                _errorText = null;
                              });
                            }
                          },
                          onSubmitted: (_) => _addTask(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _addTask,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: _viewModel.tasks.isEmpty
                        ? Center(
                            child: Text(
                              'No tasks yet. Add your first task above!',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: Colors.grey[700]),
                              textAlign: TextAlign.center,
                            ),
                          )
                        : ListView.separated(
                            itemCount: _viewModel.tasks.length,
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final task = _viewModel.tasks[index];
                              return TodoItem(
                                todo: task,
                                onDelete: () => _removeTask(index),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}


