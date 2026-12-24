import 'package:flutter/material.dart';

import 'models/student_profile.dart';
import 'screens/profile_screen.dart';
import 'theme/blueprint_theme.dart';

void main() {
  final startDark = Uri.base.queryParameters['theme'] == 'dark';
  runApp(CampusIdApp(initialDarkMode: startDark));
}

class CampusIdApp extends StatefulWidget {
  const CampusIdApp({
    super.key,
    this.record = isaacRecord,
    this.initialDarkMode = false,
  });

  final StudentRecord record;
  final bool initialDarkMode;

  @override
  State<CampusIdApp> createState() => _CampusIdAppState();
}

class _CampusIdAppState extends State<CampusIdApp> {
  late bool _isDarkMode = widget.initialDarkMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus ID',
      debugShowCheckedModeBanner: false,
      theme: BlueprintTheme.light(),
      darkTheme: BlueprintTheme.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: ProfileScreen(
        record: widget.record,
        isDarkMode: _isDarkMode,
        onThemeChanged: (val) => setState(() => _isDarkMode = val),
      ),
    );
  }
}
