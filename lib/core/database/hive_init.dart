import 'package:hive_flutter/hive_flutter.dart';

import '../../feature/course/data/models/course.dart';
import '../../feature/lesson/data/models/lesson.dart';
import '../../feature/vocabulary/data/models/word.dart';

class HiveInit {
  static Future<void> init() async {
    await Hive.initFlutter();

    /// register adapters
    Hive.registerAdapter(WordAdapter());
    Hive.registerAdapter(CourseAdapter());
    Hive.registerAdapter(LessonAdapter());

    /// open boxes
    await Hive.openBox<Course>('courses');
    await Hive.openBox<Lesson>('lessons');
    await Hive.openBox<Word>('words');

    /// settings box (để check import)
    await Hive.openBox('settings');
  }
}
