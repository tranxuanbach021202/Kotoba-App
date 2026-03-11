import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import '../models/word.dart';

class VocabularyImportService {
  final Box<Word> wordBox;

  VocabularyImportService(this.wordBox);

  Future<void> importN5Vocabulary() async {
    if (wordBox.isNotEmpty) return;

    List<Word> words = [];

    for (int i = 1; i <= 25; i++) {
      try {
        final path = 'assets/data/n5/lesson_$i.json';

        print("📂 Loading lesson file: $path");

        final jsonString = await rootBundle.loadString(path);
        final data = jsonDecode(jsonString);

        int lessonId = data['lesson'];

        print("📘 Importing lesson $lessonId");

        for (var item in data['vocabulary']) {
          try {
            words.add(
              Word(
                stt: item['stt'],
                vocabulary: item['tu_vung'],
                romaji: item['romaji'],
                meaning: item['nghia'],
                audioFile: item['audio_file'],
                lessonId: lessonId,
                wordType: item['tu_loai'],
                kanji: item['han_tu'],
                kanjiReading: item['am_han'],
                audioPath: item['audio'],
              ),
            );
          } catch (e) {
            debugPrint("❌ Error parsing word:");
            debugPrint(item.toString());
            debugPrint("Error: $e");
          }
        }
      } catch (e) {
        debugPrint("❌ Error loading lesson $i");
        debugPrint(e.toString());
      }
    }

    debugPrint("✅ Total words imported: ${words.length}");

    await wordBox.addAll(words);
  }
}
