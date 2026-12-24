import 'package:app1_profile_card/main.dart';
import 'package:app1_profile_card/models/student_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders student name, matric, department, and contacts',
      (tester) async {
    await tester.pumpWidget(const CampusIdApp());

    expect(find.text(isaacRecord.fullName), findsOneWidget);
    expect(find.text(isaacRecord.matricNo), findsOneWidget);
    expect(find.text(isaacRecord.department), findsOneWidget);
    expect(find.text(isaacRecord.level), findsOneWidget);
    expect(find.text(isaacRecord.email), findsOneWidget);
    expect(find.text(isaacRecord.github), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
  });

  testWidgets('toggles light and dark theme', (tester) async {
    await tester.pumpWidget(const CampusIdApp());

    final toggle = find.byKey(const ValueKey('blueprint_theme_switch'));
    expect(tester.widget<Switch>(toggle).value, isFalse);

    await tester.tap(toggle);
    await tester.pumpAndSettle();

    expect(tester.widget<Switch>(toggle).value, isTrue);
    final ctx = tester.element(find.byType(Scaffold));
    expect(Theme.of(ctx).brightness, Brightness.dark);
  });

  testWidgets('handles narrow screen at 1.3x text scale with zero overflow',
      (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(1.3)),
        child: CampusIdApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
