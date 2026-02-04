// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TranslateEntityAdapter extends TypeAdapter<TranslateEntity> {
  @override
  final int typeId = 1;

  @override
  TranslateEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TranslateEntity(
      translatedId: fields[1] as int,
      trans: fields[2] as String,
      original: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TranslateEntity obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.translatedId)
      ..writeByte(2)
      ..write(obj.trans)
      ..writeByte(3)
      ..write(obj.original);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TranslateEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
