import 'package:flutter/material.dart';

enum TransactionType {
  income('Income'),
  expense('Expense');

  const TransactionType(this.label);
  final String label;
}

enum TransactionCategory {
  food('Food', Icons.restaurant_outlined),
  transport('Transport', Icons.directions_bus_outlined),
  data('Data', Icons.wifi_rounded),
  books('Books', Icons.menu_book_outlined),
  allowance('Allowance', Icons.account_balance_wallet_outlined),
  other('Other', Icons.category_outlined);

  const TransactionCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

@immutable
class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;

  bool get isIncome => type == TransactionType.income;
}

String formatNaira(double amount) {
  final isNegative = amount < 0;
  final rounded = amount.abs().round().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < rounded.length; i++) {
    final posFromRight = rounded.length - i;
    if (i > 0 && posFromRight % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(rounded[i]);
  }
  return '${isNegative ? '-' : ''}₦${buffer.toString()}';
}

String formatShortDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

List<Transaction> starterTransactions() {
  final today = DateTime.now();
  return [
    Transaction(
      id: 'tx-1',
      title: 'Holiday allowance',
      amount: 45000,
      type: TransactionType.income,
      category: TransactionCategory.allowance,
      date: today.subtract(const Duration(days: 5)),
    ),
    Transaction(
      id: 'tx-2',
      title: 'Monthly mobile data plan',
      amount: 6000,
      type: TransactionType.expense,
      category: TransactionCategory.data,
      date: today.subtract(const Duration(days: 4)),
    ),
    Transaction(
      id: 'tx-3',
      title: 'Groceries and lunch',
      amount: 8500,
      type: TransactionType.expense,
      category: TransactionCategory.food,
      date: today.subtract(const Duration(days: 2)),
    ),
    Transaction(
      id: 'tx-4',
      title: 'Interstate bus fare',
      amount: 4500,
      type: TransactionType.expense,
      category: TransactionCategory.transport,
      date: today.subtract(const Duration(days: 1)),
    ),
    Transaction(
      id: 'tx-5',
      title: 'Freelance UI help',
      amount: 12000,
      type: TransactionType.income,
      category: TransactionCategory.other,
      date: today,
    ),
  ];
}
