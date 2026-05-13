import 'package:hive/hive.dart';

enum TransactionType { income, expense }

class CategoryModel {
  final String id;
  final String name;
  final int colorValue;
  final int iconCodePoint;
  final TransactionType type;

  CategoryModel({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.iconCodePoint,
    required this.type,
  });
}

class CategoryAdapter extends TypeAdapter<CategoryModel> {
  @override
  final int typeId = 1;

  @override
  CategoryModel read(BinaryReader reader) {
    return CategoryModel(
      id: reader.readString(),
      name: reader.readString(),
      colorValue: reader.readInt(),
      iconCodePoint: reader.readInt(),
      type: TransactionType.values[reader.readInt()],
    );
  }

  @override
  void write(BinaryWriter writer, CategoryModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeInt(obj.colorValue);
    writer.writeInt(obj.iconCodePoint);
    writer.writeInt(obj.type.index);
  }
}
