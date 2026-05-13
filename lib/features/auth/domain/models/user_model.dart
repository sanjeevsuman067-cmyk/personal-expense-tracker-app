import 'package:hive/hive.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String hashedPin;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.hashedPin,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? hashedPin,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      hashedPin: hashedPin ?? this.hashedPin,
    );
  }
}

class UserAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    return UserModel(
      id: reader.readString(),
      name: reader.readString(),
      email: reader.readString(),
      hashedPin: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.email);
    writer.writeString(obj.hashedPin);
  }
}
