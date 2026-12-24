import 'package:app3_expense_tracker/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('computes summary balance and filters transactions by type',
      (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());

    // Income: 45,000 + 12,000 = 57,000; Expense: 6,000 + 8,500 + 4,500 = 19,000; Balance = 38,000
    expect(find.text('₦38,000'), findsOneWidget);
    expect(find.text('Holiday allowance'), findsOneWidget);
    expect(find.text('Groceries and lunch'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('filter_type_income')));
    await tester.pumpAndSettle();

    expect(find.text('Holiday allowance'), findsOneWidget);
    expect(find.text('Groceries and lunch'), findsNothing);
  });

  testWidgets('pushes AddTransactionScreen, validates, and adds a transaction',
      (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());

    await tester.tap(find.byKey(const ValueKey('add_tx_fab')));
    await tester.pumpAndSettle();

    // Empty save shows validation messages
    await tester.tap(find.byKey(const ValueKey('tx_save_button')));
    await tester.pump();
    expect(find.text('Enter a short title.'), findsOneWidget);
    expect(find.text('Enter an amount.'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('tx_title_field')),
      'Coffee with friends',
    );
    await tester.enterText(
      find.byKey(const ValueKey('tx_amount_field')),
      '3000',
    );
    await tester.tap(find.byKey(const ValueKey('tx_save_button')));
    await tester.pumpAndSettle();

    expect(find.text('Coffee with friends'), findsOneWidget);
    expect(find.text('₦35,000'), findsOneWidget);
  });

  testWidgets('supports swipe-to-delete with Undo SnackBar', (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());

    expect(find.text('Holiday allowance'), findsOneWidget);

    await tester.drag(find.text('Holiday allowance'), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(find.text('Holiday allowance'), findsNothing);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('Holiday allowance'), findsOneWidget);
  });
}
