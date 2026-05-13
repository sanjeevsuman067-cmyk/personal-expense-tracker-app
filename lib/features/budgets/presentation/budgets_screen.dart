import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'controllers/budget_controller.dart';
import '../../transactions/presentation/controllers/transaction_controller.dart';

class BudgetsScreen extends ConsumerWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetsState = ref.watch(budgetControllerProvider);
    final transactionsState = ref.watch(transactionControllerProvider);
    final currencyFormatter = NumberFormat.currency(symbol: '\$');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Budgets'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Implement add budget dialog
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add Budget feature coming soon!')),
              );
            },
          ),
        ],
      ),
      body: budgetsState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
        data: (budgets) {
          if (budgets.isEmpty) {
            return const Center(child: Text('No budgets set for this month.'));
          }

          final transactions = transactionsState.value ?? [];

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: budgets.length,
            itemBuilder: (context, index) {
              final budget = budgets[index];
              
              // Calculate spent amount for current month
              double spent = 0;
              final now = DateTime.now();
              for (final t in transactions) {
                if (t.category.id == budget.category.id &&
                    t.date.month == now.month &&
                    t.date.year == now.year) {
                  spent += t.amount;
                }
              }

              final progress = (spent / budget.amountLimit).clamp(0.0, 1.0);
              final isWarning = progress > 0.8;
              final progressColor = isWarning ? Colors.red : Colors.green;

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(IconData(budget.category.iconCodePoint, fontFamily: 'MaterialIcons'), 
                                color: Color(budget.category.colorValue)),
                              const SizedBox(width: 8),
                              Text(budget.category.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                          Text(
                            '${currencyFormatter.format(spent)} / ${currencyFormatter.format(budget.amountLimit)}',
                            style: TextStyle(fontWeight: FontWeight.bold, color: isWarning ? Colors.red : null),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: progress,
                        backgroundColor: progressColor.withValues(alpha: 0.2),
                        color: progressColor,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      if (isWarning)
                        const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text('You are approaching or have exceeded your limit!', style: TextStyle(color: Colors.red, fontSize: 12)),
                        )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
