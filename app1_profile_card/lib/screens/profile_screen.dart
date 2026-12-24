import 'package:flutter/material.dart';

import '../models/student_profile.dart';
import '../theme/blueprint_theme.dart';
import '../widgets/contact_sheet.dart';
import '../widgets/smart_id_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.record,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final StudentRecord record;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.blueprint;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Campus ID',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        actions: [
          Row(
            children: [
              Text(
                isDarkMode ? 'Dark' : 'Light',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: p.inkMuted,
                ),
              ),
              const SizedBox(width: 4),
              Switch(
                key: const ValueKey('blueprint_theme_switch'),
                value: isDarkMode,
                onChanged: onThemeChanged,
              ),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SmartIdCard(record: record),
                  const SizedBox(height: 22),
                  Text(
                    'About me',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: p.ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        record.bio,
                        style: TextStyle(
                          fontSize: 14.5,
                          height: 1.55,
                          color: p.ink,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  ContactSheet(items: record.contactItems),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
