import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/models/budget_model.dart';
import '../../../../core/repositories/budget_repository.dart';

final budgetControllerProvider = AsyncNotifierProvider<BudgetController, List<BudgetModel>>(() {
  return BudgetController();
});

class BudgetController extends AsyncNotifier<List<BudgetModel>> {
  late BudgetRepository _repository;

  @override
  FutureOr<List<BudgetModel>> build() async {
    _repository = ref.watch(budgetRepositoryProvider);
    return _repository.getAllBudgets();
  }

  Future<void> saveBudget(BudgetModel budget) async {
    state = const AsyncValue.loading();
    try {
      await _repository.addOrUpdateBudget(budget);
      state = AsyncValue.data(await _repository.getAllBudgets());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteBudget(String id) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteBudget(id);
      state = AsyncValue.data(await _repository.getAllBudgets());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
