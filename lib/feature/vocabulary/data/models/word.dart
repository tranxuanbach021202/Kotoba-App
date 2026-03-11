import 'package:hive/hive.dart';

part 'word.g.dart';

@HiveType(typeId: 2)
class Word extends HiveObject {
  @HiveField(0)
  int stt;

  @HiveField(1)
  String vocabulary;

  @HiveField(2)
  String romaji;

  @HiveField(3)
  String meaning;

  @HiveField(4)
  String? audioFile;

  @HiveField(5)
  int lessonId;

  @HiveField(6)
  String? wordType; // tu_loai

  @HiveField(7)
  String? kanji; // han_tu

  @HiveField(8)
  String? kanjiReading; // am_han

  @HiveField(9)
  String? audioPath; // audio

  Word({
    required this.stt,
    required this.vocabulary,
    required this.romaji,
    required this.meaning,
    required this.audioFile,
    required this.lessonId,
    this.wordType,
    this.kanji,
    this.kanjiReading,
    this.audioPath,
  });
}
