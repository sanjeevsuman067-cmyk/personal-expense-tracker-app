import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/transaction_model.dart';

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepository();
});

class TransactionRepository {
  static const String _boxName = 'transactions';

  Future<Box<TransactionModel>> _getBox() async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box<TransactionModel>(_boxName);
    }
    return await Hive.openBox<TransactionModel>(_boxName);
  }

  Future<List<TransactionModel>> getAllTransactions() async {
    final box = await _getBox();
    return box.values.toList()..sort((a, b) => b.date.compareTo(a.date)); // Newest first
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    final box = await _getBox();
    await box.put(transaction.id, transaction);
  }

  Future<void> deleteTransaction(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }
}
