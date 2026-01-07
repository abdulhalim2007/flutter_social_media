// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loggedInUserData.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LoggedInUserDataAdapter extends TypeAdapter<LoggedInUserData> {
  @override
  final int typeId = 2;

  @override
  LoggedInUserData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LoggedInUserData()
      ..userId = fields[0] as dynamic
      ..username = fields[1] as String
      ..fullName = fields[2] as String
      ..email = fields[3] as String
      ..profilePicture = fields[4] as String
      ..coverPicture = fields[5] as String
      ..followers = (fields[6] as List).cast<dynamic>()
      ..following = (fields[7] as List).cast<dynamic>();
  }

  @override
  void write(BinaryWriter writer, LoggedInUserData obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.userId)
      ..writeByte(1)
      ..write(obj.username)
      ..writeByte(2)
      ..write(obj.fullName)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.profilePicture)
      ..writeByte(5)
      ..write(obj.coverPicture)
      ..writeByte(6)
      ..write(obj.followers)
      ..writeByte(7)
      ..write(obj.following);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoggedInUserDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
