import 'package:hive/hive.dart';
import 'category_model.dart';

class BudgetModel {
  final String id;
  final CategoryModel category;
  final double amountLimit;
  final DateTime monthYear; // To track which month this budget applies to

  BudgetModel({
    required this.id,
    required this.category,
    required this.amountLimit,
    required this.monthYear,
  });
}

class BudgetAdapter extends TypeAdapter<BudgetModel> {
  @override
  final int typeId = 3;

  @override
  BudgetModel read(BinaryReader reader) {
    return BudgetModel(
      id: reader.readString(),
      category: reader.read() as CategoryModel,
      amountLimit: reader.readDouble(),
      monthYear: DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, BudgetModel obj) {
    writer.writeString(obj.id);
    writer.write(obj.category);
    writer.writeDouble(obj.amountLimit);
    writer.writeString(obj.monthYear.toIso8601String());
  }
}
