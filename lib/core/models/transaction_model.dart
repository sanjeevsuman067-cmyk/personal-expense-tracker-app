import 'package:hive/hive.dart';
import 'category_model.dart';

class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final CategoryModel category;
  final String? note;
  final String paymentMethod;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.note,
    required this.paymentMethod,
  });
}

class TransactionAdapter extends TypeAdapter<TransactionModel> {
  @override
  final int typeId = 2;

  @override
  TransactionModel read(BinaryReader reader) {
    return TransactionModel(
      id: reader.readString(),
      title: reader.readString(),
      amount: reader.readDouble(),
      date: DateTime.parse(reader.readString()),
      category: reader.read() as CategoryModel,
      note: reader.readString(),
      paymentMethod: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, TransactionModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeDouble(obj.amount);
    writer.writeString(obj.date.toIso8601String());
    writer.write(obj.category);
    writer.writeString(obj.note ?? '');
    writer.writeString(obj.paymentMethod);
  }
}
