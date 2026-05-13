import 'package:flutter/material.dart';

import 'widgets/balance_card.dart';
import 'widgets/expense_chart.dart';
import 'widgets/recent_transactions.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              BalanceCard(),
              SizedBox(height: 32),
              ExpenseChart(),
              SizedBox(height: 32),
              RecentTransactions(),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
