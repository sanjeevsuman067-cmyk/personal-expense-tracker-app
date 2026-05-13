import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/budget_model.dart';

final budgetRepositoryProvider = Provider<BudgetRepository>((ref) {
  return BudgetRepository();
});

class BudgetRepository {
  static const String _boxName = 'budgets';

  Future<Box<BudgetModel>> _getBox() async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box<BudgetModel>(_boxName);
    }
    return await Hive.openBox<BudgetModel>(_boxName);
  }

  Future<List<BudgetModel>> getAllBudgets() async {
    final box = await _getBox();
    return box.values.toList();
  }

  Future<void> addOrUpdateBudget(BudgetModel budget) async {
    final box = await _getBox();
    await box.put(budget.id, budget);
  }

  Future<void> deleteBudget(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }
}
