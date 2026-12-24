import 'package:flutter/material.dart';

@immutable
class ContactItem {
  const ContactItem({
    required this.title,
    required this.displayValue,
    required this.copyValue,
    required this.icon,
    this.isCode = false,
  });

  final String title;
  final String displayValue;
  final String copyValue;
  final IconData icon;
  final bool isCode;
}

@immutable
class StudentRecord {
  const StudentRecord({
    required this.fullName,
    required this.initials,
    required this.matricNo,
    required this.institution,
    required this.department,
    required this.level,
    required this.session,
    required this.bio,
    required this.email,
    required this.phone,
    required this.github,
  });

  final String fullName;
  final String initials;
  final String matricNo;
  final String institution;
  final String department;
  final String level;
  final String session;
  final String bio;
  final String email;
  final String phone;
  final String github;

  List<ContactItem> get contactItems => [
        ContactItem(
          title: 'Email',
          displayValue: email,
          copyValue: email,
          icon: Icons.email_outlined,
        ),
        ContactItem(
          title: 'Phone',
          displayValue: phone,
          copyValue: phone,
          icon: Icons.phone_android_rounded,
          isCode: true,
        ),
        ContactItem(
          title: 'GitHub',
          displayValue: github,
          copyValue: 'https://github.com/${github.replaceFirst('@', '')}',
          icon: Icons.code_rounded,
          isCode: true,
        ),
      ];
}

/// Update any field here to customize Isaac's digital student ID.
const StudentRecord isaacRecord = StudentRecord(
  fullName: 'Iyanda Isaac Akorede',
  initials: 'IA',
  matricNo: '24/10MSS066',
  institution: 'Thomas Adewumi University',
  department: 'Software Engineering',
  level: '300 Level',
  session: '2025/2026',
  bio:
      'Software Engineering student in 300 Level at Thomas Adewumi University. Focused on learning Flutter UI layout, navigation patterns, and practical mobile tools for day-to-day student life.',
  email: 'isaac.iyanda@tau.edu.ng',
  phone: '+234 806 000 0066',
  github: '@isaac-iyanda',
);
