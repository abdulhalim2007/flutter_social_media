// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'userLoggedInOrNotModel.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserLoggedInOrNotAdapter extends TypeAdapter<UserLoggedInOrNot> {
  @override
  final int typeId = 1;

  @override
  UserLoggedInOrNot read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserLoggedInOrNot()..loggedInOrNot = fields[0] as bool;
  }

  @override
  void write(BinaryWriter writer, UserLoggedInOrNot obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.loggedInOrNot);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserLoggedInOrNotAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
