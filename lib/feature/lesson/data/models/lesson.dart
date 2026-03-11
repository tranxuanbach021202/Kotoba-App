import 'package:hive/hive.dart';

part 'lesson.g.dart';

@HiveType(typeId: 1)
class Lesson extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  int courseId;

  @HiveField(2)
  int lessonNumber;

  @HiveField(3)
  String title;

  @HiveField(4)
  int totalWords;

  Lesson({
    required this.id,
    required this.courseId,
    required this.lessonNumber,
    required this.title,
    required this.totalWords,
  });
}
