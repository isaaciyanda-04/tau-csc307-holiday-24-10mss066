import 'package:flutter/material.dart';

import 'screens/add_transaction_screen.dart';
import 'screens/home_screen.dart';
import 'theme/blueprint_theme.dart';

void main() {
  final openAdd = Uri.base.queryParameters['view'] == 'add';
  runApp(ExpenseTrackerApp(initialAddScreen: openAdd));
}

class ExpenseTrackerApp extends StatefulWidget {
  const ExpenseTrackerApp({
    super.key,
    this.initialAddScreen = false,
  });

  final bool initialAddScreen;

  @override
  State<ExpenseTrackerApp> createState() => _ExpenseTrackerAppState();
}

class _ExpenseTrackerAppState extends State<ExpenseTrackerApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget Tracker',
      debugShowCheckedModeBanner: false,
      theme: BlueprintTheme.light(),
      darkTheme: BlueprintTheme.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: widget.initialAddScreen
          ? const AddTransactionScreen()
          : HomeScreen(
              isDarkMode: _isDarkMode,
              onToggleTheme: () => setState(() => _isDarkMode = !_isDarkMode),
            ),
    );
  }
}
