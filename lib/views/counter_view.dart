import 'package:flutter/material.dart';

import '../core/storage/shared_prefs_service.dart';
import '../viewmodels/counter_viewmodel.dart';

/// View for the counter feature.
///
/// This widget is responsible only for:
/// - building the UI
/// - calling methods on [CounterViewModel]
/// - using `setState` to trigger rebuilds when the ViewModel changes
class CounterView extends StatefulWidget {
  const CounterView({super.key});

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<CounterView> {
  late final CounterViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = CounterViewModel(
      sharedPrefsService: SharedPrefsService(),
    );

    // Load persisted counter value when the view is first created.
    _viewModel.loadCounter().then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  Future<void> _increment() async {
    await _viewModel.increment();
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _decrement() async {
    await _viewModel.decrement();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter (Week 2)'),
        centerTitle: true,
      ),
      body: Center(
        child: _viewModel.isLoading
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Current counter value:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_viewModel.counter}',
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  // Row with - and + buttons.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: _decrement,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(64, 48),
                        ),
                        child: const Text('-'),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: _increment,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(64, 48),
                        ),
                        child: const Text('+'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0),
                    child: Text(
                      'The value is stored locally using SharedPreferences and is restored automatically when the app restarts.',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Colors.grey[700]),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}


