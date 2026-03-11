// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'word.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WordAdapter extends TypeAdapter<Word> {
  @override
  final int typeId = 2;

  @override
  Word read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Word(
      stt: fields[0] as int,
      vocabulary: fields[1] as String,
      romaji: fields[2] as String,
      meaning: fields[3] as String,
      audioFile: fields[4] as String?,
      lessonId: fields[5] as int,
      wordType: fields[6] as String?,
      kanji: fields[7] as String?,
      kanjiReading: fields[8] as String?,
      audioPath: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Word obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.stt)
      ..writeByte(1)
      ..write(obj.vocabulary)
      ..writeByte(2)
      ..write(obj.romaji)
      ..writeByte(3)
      ..write(obj.meaning)
      ..writeByte(4)
      ..write(obj.audioFile)
      ..writeByte(5)
      ..write(obj.lessonId)
      ..writeByte(6)
      ..write(obj.wordType)
      ..writeByte(7)
      ..write(obj.kanji)
      ..writeByte(8)
      ..write(obj.kanjiReading)
      ..writeByte(9)
      ..write(obj.audioPath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
