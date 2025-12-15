import '../core/storage/shared_prefs_service.dart';

/// ViewModel responsible for the counter feature.
///
/// - Holds the counter value and loading state.
/// - Knows how to load and persist the value via [SharedPrefsService].
/// - Contains no widget or `setState` usage.
class CounterViewModel {
  CounterViewModel({required SharedPrefsService sharedPrefsService})
      : _sharedPrefsService = sharedPrefsService;

  final SharedPrefsService _sharedPrefsService;

  int counter = 0;
  bool isLoading = true;

  /// Loads the persisted counter value.
  Future<void> loadCounter() async {
    isLoading = true;
    counter = await _sharedPrefsService.getCounterValue();
    isLoading = false;
  }

  /// Increments the counter and persists the new value.
  Future<void> increment() async {
    counter++;
    await _sharedPrefsService.setCounterValue(counter);
  }

  /// Decrements the counter and persists the new value.
  Future<void> decrement() async {
    counter--;
    await _sharedPrefsService.setCounterValue(counter);
  }
}


