import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/models/category_model.dart';
import '../../../transactions/presentation/controllers/transaction_controller.dart';

final dummyCategories = [
  CategoryModel(
    id: 'c1',
    name: 'Food & Dining',
    colorValue: Colors.orange.toARGB32(),
    iconCodePoint: Icons.restaurant.codePoint,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'c2',
    name: 'Transportation',
    colorValue: Colors.blue.toARGB32(),
    iconCodePoint: Icons.directions_car.codePoint,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'c3',
    name: 'Shopping',
    colorValue: Colors.purple.toARGB32(),
    iconCodePoint: Icons.shopping_bag.codePoint,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'c4',
    name: 'Salary',
    colorValue: Colors.green.toARGB32(),
    iconCodePoint: Icons.attach_money.codePoint,
    type: TransactionType.income,
  ),
];

final dashboardStatsProvider = Provider((ref) {
  final transactionsState = ref.watch(transactionControllerProvider);
  
  double totalIncome = 0;
  double totalExpense = 0;

  final transactions = transactionsState.value ?? [];

  for (final t in transactions) {
    if (t.category.type == TransactionType.income) {
      totalIncome += t.amount;
    } else {
      totalExpense += t.amount;
    }
  }

  return {
    'income': totalIncome,
    'expense': totalExpense,
    'balance': totalIncome - totalExpense,
  };
});
