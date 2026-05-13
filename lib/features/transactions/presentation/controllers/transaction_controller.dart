import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/models/transaction_model.dart';
import '../../../../core/repositories/transaction_repository.dart';

final transactionControllerProvider = AsyncNotifierProvider<TransactionController, List<TransactionModel>>(() {
  return TransactionController();
});

class TransactionController extends AsyncNotifier<List<TransactionModel>> {
  late TransactionRepository _repository;

  @override
  FutureOr<List<TransactionModel>> build() async {
    _repository = ref.watch(transactionRepositoryProvider);
    return _repository.getAllTransactions();
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    state = const AsyncValue.loading();
    try {
      await _repository.addTransaction(transaction);
      state = AsyncValue.data(await _repository.getAllTransactions());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteTransaction(String id) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteTransaction(id);
      state = AsyncValue.data(await _repository.getAllTransactions());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
