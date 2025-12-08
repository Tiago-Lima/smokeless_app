// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cigarette_entry.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CigaretteEntryAdapter extends TypeAdapter<CigaretteEntry> {
  @override
  final int typeId = 1;

  @override
  CigaretteEntry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CigaretteEntry(
      id: fields[0] as int,
      dateTime: fields[1] as DateTime,
      cravingsLevel: fields[2] as int?,
      mood: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, CigaretteEntry obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.dateTime)
      ..writeByte(2)
      ..write(obj.cravingsLevel)
      ..writeByte(3)
      ..write(obj.mood);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CigaretteEntryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
