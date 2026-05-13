import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/models/category_model.dart';
import '../../../transactions/presentation/controllers/transaction_controller.dart';

class ExpenseChart extends ConsumerWidget {
  const ExpenseChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsState = ref.watch(transactionControllerProvider);
    
    return transactionsState.when(
      loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
      error: (err, stack) => SizedBox(height: 200, child: Center(child: Text('Error: $err'))),
      data: (transactions) {
        // Group expenses by category
        final Map<String, double> categoryTotals = {};
        for (final t in transactions) {
          if (t.category.type == TransactionType.expense) {
            categoryTotals[t.category.name] = (categoryTotals[t.category.name] ?? 0) + t.amount;
          }
        }

        if (categoryTotals.isEmpty) {
          return const SizedBox(
            height: 200,
            child: Center(child: Text('No expenses yet. Add a new transaction!')),
          );
        }

        final colors = [
          Colors.orange,
          Colors.blue,
          Colors.purple,
          Colors.red,
          Colors.teal,
        ];

        int colorIndex = 0;
        final pieSections = categoryTotals.entries.map((e) {
          final color = colors[colorIndex % colors.length];
          colorIndex++;
          return PieChartSectionData(
            color: color,
            value: e.value,
            title: '\$${e.value.toStringAsFixed(0)}',
            radius: 50,
            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
          );
        }).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Expense Breakdown',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                  sections: pieSections,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
