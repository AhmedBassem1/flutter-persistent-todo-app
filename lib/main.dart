import 'package:flutter/material.dart';

import 'views/counter_view.dart';
import 'views/todo_view.dart';

/// Entry point of the application.
///
/// Only runs a simple `MaterialApp` that routes to the home page.
void main() {
  runApp(const WeekTwoApp());
}

/// Root widget for the Week 2 app.
///
/// Uses Material 3 and provides a bottom navigation bar to switch
/// between the Counter screen and To‑Do List screen.
class WeekTwoApp extends StatelessWidget {
  const WeekTwoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week 2: Data & Storage',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

/// Simple home screen with bottom navigation between
/// Counter and To‑Do List screens.
///
/// This widget is still considered part of the "view" layer and
/// simply switches between the two main feature views.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // List of pages so that we can easily switch using the bottom navigation bar.
  final List<Widget> _pages = const [
    CounterView(),
    TodoView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.exposure_plus_1),
            label: 'Counter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: 'To‑Do List',
          ),
        ],
      ),
    );
  }
}
