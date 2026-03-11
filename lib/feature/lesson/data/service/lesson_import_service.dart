import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import '../models/lesson.dart';

class LessonImportService {
  final Box<Lesson> lessonBox;

  LessonImportService(this.lessonBox);

  Future<void> importN5Lessons() async {
    // Nếu đã có dữ liệu thì không import lại
    if (lessonBox.isNotEmpty) return;

    List<Lesson> lessons = [];

    for (int i = 1; i <= 25; i++) {
      final path = 'assets/data/n5/lesson_$i.json';

      final jsonString = await rootBundle.loadString(path);
      final data = jsonDecode(jsonString);

      lessons.add(
        Lesson(
          id: i,
          courseId: 1, // N5
          lessonNumber: data['lesson'],
          title: 'Bài ${data['lesson']}',
          totalWords: data['total_words'],
        ),
      );
    }

    await lessonBox.addAll(lessons);
  }
}
