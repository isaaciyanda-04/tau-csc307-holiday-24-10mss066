import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../theme/blueprint_theme.dart';
import '../widgets/balance_summary_card.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _transactions = starterTransactions();

  TransactionType? _typeFilter;
  TransactionCategory? _categoryFilter;

  double get _totalIncome => _transactions
      .where((t) => t.isIncome)
      .fold<double>(0, (sum, t) => sum + t.amount);

  double get _totalExpense => _transactions
      .where((t) => !t.isIncome)
      .fold<double>(0, (sum, t) => sum + t.amount);

  List<Transaction> get _filteredTransactions {
    return _transactions.where((tx) {
      if (_typeFilter != null && tx.type != _typeFilter) return false;
      if (_categoryFilter != null && tx.category != _categoryFilter) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> _openAddTransaction() async {
    final created = await Navigator.of(context).push<Transaction>(
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (created != null && mounted) {
      setState(() => _transactions.insert(0, created));
    }
  }

  void _removeWithUndo(Transaction target) {
    final originalIndex = _transactions.indexWhere((t) => t.id == target.id);
    if (originalIndex == -1) return;

    setState(() => _transactions.removeAt(originalIndex));

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('Removed "${target.title}"'),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              final insertAt = originalIndex.clamp(0, _transactions.length);
              _transactions.insert(insertAt, target);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.blueprint;
    final visible = _filteredTransactions;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Budget Tracker',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        actions: [
          IconButton(
            tooltip: widget.isDarkMode ? 'Light mode' : 'Dark mode',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('add_tx_fab'),
        backgroundColor: p.cobalt,
        foregroundColor: p.onCobalt,
        onPressed: _openAddTransaction,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add entry'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 6, 18, 14),
                  child: BalanceSummaryCard(
                    totalIncome: _totalIncome,
                    totalExpense: _totalExpense,
                  ),
                ),

                // Type filter chips
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        key: const ValueKey('filter_type_all'),
                        label: const Text('All'),
                        selected: _typeFilter == null,
                        onSelected: (_) => setState(() => _typeFilter = null),
                      ),
                      ChoiceChip(
                        key: const ValueKey('filter_type_income'),
                        label: const Text('Income'),
                        selected: _typeFilter == TransactionType.income,
                        onSelected: (_) => setState(
                          () => _typeFilter = TransactionType.income,
                        ),
                      ),
                      ChoiceChip(
                        key: const ValueKey('filter_type_expense'),
                        label: const Text('Expense'),
                        selected: _typeFilter == TransactionType.expense,
                        onSelected: (_) => setState(
                          () => _typeFilter = TransactionType.expense,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // Category filter chips
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: const Text('All categories'),
                          selected: _categoryFilter == null,
                          onSelected: (_) =>
                              setState(() => _categoryFilter = null),
                        ),
                      ),
                      for (final cat in TransactionCategory.values)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            key: ValueKey('filter_cat_${cat.name}'),
                            label: Text(cat.label),
                            selected: _categoryFilter == cat,
                            onSelected: (selected) => setState(
                              () => _categoryFilter = selected ? cat : null,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Scrollable transaction list with swipe-to-delete
                Expanded(
                  child: visible.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'No transactions match the current filter.',
                              style: TextStyle(color: p.inkMuted),
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(18, 4, 18, 92),
                          itemCount: visible.length,
                          itemBuilder: (context, index) {
                            final tx = visible[index];
                            final amountColor =
                                tx.isIncome ? p.income : p.expense;
                            final prefix = tx.isIncome ? '+' : '-';

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Dismissible(
                                key: ValueKey('dismiss_${tx.id}'),
                                direction: DismissDirection.endToStart,
                                onDismissed: (_) => _removeWithUndo(tx),
                                background: Container(
                                  decoration: BoxDecoration(
                                    color: p.expense,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  child: const Icon(
                                    Icons.delete_outline_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                                child: Card(
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 6,
                                    ),
                                    leading: CircleAvatar(
                                      backgroundColor: p.cobaltSoft,
                                      foregroundColor: p.cobalt,
                                      child: Icon(tx.category.icon, size: 20),
                                    ),
                                    title: Text(
                                      tx.title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: p.ink,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    subtitle: Text(
                                      '${tx.category.label}  |  ${formatShortDate(tx.date)}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: p.inkMuted,
                                      ),
                                    ),
                                    trailing: Text(
                                      '$prefix${formatNaira(tx.amount)}',
                                      style: BlueprintTheme.mono(
                                        color: amountColor,
                                        size: 14,
                                        weight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
