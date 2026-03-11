import 'package:hive/hive.dart';

import '../../feature/course/data/service/course_import_service.dart';
import '../../feature/lesson/data/service/lesson_import_service.dart';
import '../../feature/vocabulary/data/service/vocabulary_import_service.dart';

class DatabaseSeeder {
  static Future<void> seed() async {
    final settings = Hive.box('settings');

    bool seeded = settings.get('seeded', defaultValue: false);

    if (seeded) return;

    await CourseImportService(Hive.box('courses')).importCourses();

    await LessonImportService(Hive.box('lessons')).importN5Lessons();

    await VocabularyImportService(Hive.box('words')).importN5Vocabulary();

    settings.put('seeded', true);
  }
}
