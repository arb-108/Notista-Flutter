// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notemodel.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NoteModelAdapter extends TypeAdapter<NoteModel> {
  @override
  final int typeId = 0;

  @override
  NoteModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NoteModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      title: fields[2] as String,
      color: fields[3] as String,
      type: fields[4] as String,
      isPasswordProtected: fields[5] as bool,
      password: fields[6] as String?,
      content: fields[7] as String,
      isPinned: fields[8] as bool,
      isArchived: fields[9] as bool,
      isDeleted: fields[10] as bool,
      tags: (fields[11] as List).cast<String>(),
      createdAt: fields[12] as String,
      updatedAt: fields[13] as String,
      lastOpened: fields[14] as String,
      syncStatus: fields[15] as String,
      sync: fields[16] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, NoteModel obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.color)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.isPasswordProtected)
      ..writeByte(6)
      ..write(obj.password)
      ..writeByte(7)
      ..write(obj.content)
      ..writeByte(8)
      ..write(obj.isPinned)
      ..writeByte(9)
      ..write(obj.isArchived)
      ..writeByte(10)
      ..write(obj.isDeleted)
      ..writeByte(11)
      ..write(obj.tags)
      ..writeByte(12)
      ..write(obj.createdAt)
      ..writeByte(13)
      ..write(obj.updatedAt)
      ..writeByte(14)
      ..write(obj.lastOpened)
      ..writeByte(15)
      ..write(obj.syncStatus)
      ..writeByte(16)
      ..write(obj.sync);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NoteModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
