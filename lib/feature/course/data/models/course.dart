import 'package:hive/hive.dart';

part 'course.g.dart';

@HiveType(typeId: 0)
class Course extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String title;

  @HiveField(3)
  int totalLessons;

  Course({
    required this.id,
    required this.name,
    required this.title,
    required this.totalLessons,
  });
}
