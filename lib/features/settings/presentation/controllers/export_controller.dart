import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/repositories/transaction_repository.dart';

final exportControllerProvider = Provider((ref) {
  return ExportController(ref.watch(transactionRepositoryProvider));
});

class ExportController {
  final TransactionRepository _repository;

  ExportController(this._repository);

  Future<String> exportTransactionsToCSV() async {
    try {
      final transactions = await _repository.getAllTransactions();
      
      List<List<dynamic>> rows = [];
      // Header
      rows.add(["ID", "Title", "Amount", "Type", "Category", "Date", "Payment Method", "Note"]);

      for (var t in transactions) {
        rows.add([
          t.id,
          t.title,
          t.amount,
          t.category.type.name,
          t.category.name,
          t.date.toIso8601String(),
          t.paymentMethod,
          t.note ?? "",
        ]);
      }

      // Convert to CSV manually to avoid dependency issues
      String csv = rows.map((row) {
        return row.map((item) {
          String s = item.toString().replaceAll('"', '""');
          return '"$s"';
        }).join(',');
      }).join('\n');

      final directory = await getApplicationDocumentsDirectory();
      final path = '${directory.path}/transactions_export.csv';
      final file = File(path);
      await file.writeAsString(csv);

      return 'Exported to $path';
    } catch (e) {
      return 'Export failed: $e';
    }
  }
}
