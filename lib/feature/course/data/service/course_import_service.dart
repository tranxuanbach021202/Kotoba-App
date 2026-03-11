import 'package:hive/hive.dart';
import '../models/course.dart';

class CourseImportService {
  final Box<Course> courseBox;

  CourseImportService(this.courseBox);

  Future<void> importCourses() async {
    if (courseBox.isNotEmpty) return;

    final courses = [
      Course(id: 1, name: 'Minna no Nihongo N5', title: 'N5', totalLessons: 25),
      Course(id: 2, name: 'Minna no Nihongo N4', title: 'N4', totalLessons: 25),
    ];

    await courseBox.addAll(courses);
  }
}
