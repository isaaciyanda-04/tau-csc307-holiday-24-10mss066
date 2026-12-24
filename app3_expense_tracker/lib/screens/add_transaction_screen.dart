import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../theme/blueprint_theme.dart';

/// Separate pushed screen for creating a new Income or Expense transaction.
class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  TransactionType _type = TransactionType.expense;
  TransactionCategory _category = TransactionCategory.food;
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final tx = Transaction(
      id: 'tx_${DateTime.now().microsecondsSinceEpoch}',
      title: _titleController.text.trim(),
      amount: double.parse(_amountController.text.trim()),
      type: _type,
      category: _category,
      date: _selectedDate,
    );

    Navigator.of(context).pop(tx);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.blueprint;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add transaction',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 19),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SegmentedButton<TransactionType>(
                          key: const ValueKey('tx_type_segment'),
                          segments: const [
                            ButtonSegment(
                              value: TransactionType.expense,
                              icon: Icon(Icons.north_east_rounded),
                              label: Text('Expense'),
                            ),
                            ButtonSegment(
                              value: TransactionType.income,
                              icon: Icon(Icons.south_west_rounded),
                              label: Text('Income'),
                            ),
                          ],
                          selected: {_type},
                          onSelectionChanged: (values) {
                            setState(() {
                              _type = values.first;
                              if (_type == TransactionType.income) {
                                _category = TransactionCategory.allowance;
                              } else if (_category ==
                                  TransactionCategory.allowance) {
                                _category = TransactionCategory.food;
                              }
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          key: const ValueKey('tx_title_field'),
                          controller: _titleController,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration(
                            labelText: 'Title',
                            hintText: 'e.g. Campus shuttle or Lunch',
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Enter a short title.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          key: const ValueKey('tx_amount_field'),
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Amount (₦)',
                            hintText: 'e.g. 2500',
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Enter an amount.';
                            }
                            final parsed = double.tryParse(value.trim());
                            if (parsed == null || parsed <= 0) {
                              return 'Enter a valid amount greater than 0.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<TransactionCategory>(
                          key: ValueKey('cat_$_category'),
                          initialValue: _category,
                          decoration: const InputDecoration(
                            labelText: 'Category',
                          ),
                          items: TransactionCategory.values
                              .map(
                                (cat) => DropdownMenuItem(
                                  value: cat,
                                  child: Row(
                                    children: [
                                      Icon(cat.icon, size: 18),
                                      const SizedBox(width: 8),
                                      Text(cat.label),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (cat) {
                            if (cat != null) setState(() => _category = cat);
                          },
                        ),
                        const SizedBox(height: 14),
                        InkWell(
                          key: const ValueKey('tx_date_picker'),
                          onTap: _pickDate,
                          borderRadius: BorderRadius.circular(10),
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Date',
                              suffixIcon: Icon(Icons.calendar_today_outlined),
                            ),
                            child: Text(
                              formatShortDate(_selectedDate),
                              style: BlueprintTheme.mono(
                                color: p.ink,
                                size: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        FilledButton(
                          key: const ValueKey('tx_save_button'),
                          onPressed: _submit,
                          style: FilledButton.styleFrom(
                            backgroundColor: p.cobalt,
                            foregroundColor: p.onCobalt,
                            minimumSize: const Size.fromHeight(48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Save transaction',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
