## Week 2: Data Management and Persistent Storage (Flutter)

This Flutter application demonstrates **basic state management using `setState`** and
**persistent local storage using `SharedPreferences`**. It contains two main screens:

- **Counter Screen** – A simple counter that can be incremented and decremented.
- **To‑Do List Screen** – A minimal to‑do app for creating and persisting text tasks.

Both screens are accessible via a **bottom navigation bar**.

---

## App Features

- **Counter Screen**
  - Displays the current counter value in a clean, centered layout.
  - **"+" button** to increase the counter.
  - **"-" button** to decrease the counter.
  - Counter value is **saved automatically** using `SharedPreferences` and
    **restored when the app restarts**.

- **To‑Do List Screen**
  - Text field to **add a new task**.
  - Button (plus icon) to **add the task** to the list.
  - Tasks displayed in a **`ListView`** with each item as a `ListTile`.
  - Tasks are **saved and loaded** from `SharedPreferences` so they
    **persist across app restarts**.
  - Simple **input validation**: empty or whitespace‑only tasks are not allowed.

---

## State Management

This project intentionally uses **only `setState`** for state management:

- The `CounterScreen` and `TodoListScreen` are both `StatefulWidget`s.
- When the user taps the **"+"** or **"-"** buttons on the counter screen,
  `setState` is called to update the `_counter` value.
- When the user adds or deletes a task on the to‑do screen,
  `setState` is used to update the in‑memory list of tasks (`_tasks`).

No external state management libraries (e.g. Provider, Riverpod, BLoC) are used,
to keep the focus on the **fundamentals of Flutter’s built‑in stateful widgets**.

---

## Persistent Storage with SharedPreferences

The app uses the `shared_preferences` plugin to store simple data types locally.

- **Counter value**
  - Stored under the key `counter_value` using `setInt`.
  - Loaded in `initState` of the counter screen with `getInt` (defaulting to 0).
  - After every increment/decrement, the new value is persisted.

- **To‑Do tasks**
  - Stored as a **list of strings** under the key `todo_tasks` using `setStringList`.
  - Loaded in `initState` of the to‑do screen using `getStringList`
    (defaulting to an empty list).
  - Whenever tasks are added or removed, the updated list is saved.

`SharedPreferences.getInstance()` is always called **inside async functions**, and
the loaded data is applied to the UI by calling `setState`, ensuring the widgets
rebuild with the persisted values.

---

## Project Structure

- `lib/main.dart`
  - `WeekTwoApp` – Root widget with Material design theme.
  - `HomeScreen` – Hosts bottom navigation for:
    - `CounterScreen`
    - `TodoListScreen`
  - `CounterScreen` – Counter with persistent integer value.
  - `TodoListScreen` – To‑Do list with persistent list of strings.

- `pubspec.yaml`
  - Adds the `shared_preferences` dependency.

---

## How to Run the Project

1. **Install Flutter**
   - Make sure you have Flutter installed and configured.
   - Verify with:
     - `flutter doctor`

2. **Install dependencies**
   - From the project root (where `pubspec.yaml` is located), run:
     - `flutter pub get`

3. **Run the app**
   - Connect a device or start an emulator.
   - Then run:
     - `flutter run`

4. **Navigate the app**
   - Use the **bottom navigation bar** to switch between:
     - **Counter** – try closing and reopening the app to see the value persist.
     - **To‑Do List** – add tasks and restart the app to verify they are persisted.

---

## Notes

- Only **built‑in Flutter widgets** (e.g. `Scaffold`, `AppBar`, `Column`,
  `Row`, `TextField`, `ListView`, `ListTile`, `ElevatedButton`) are used
  for the UI.
- `SharedPreferences` is only used for **local key‑value storage** and does not
  introduce additional UI widgets.
