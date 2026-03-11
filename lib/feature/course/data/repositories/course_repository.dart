import 'package:hive/hive.dart';
import '../models/course.dart';

class CourseRepository {
  final Box<Course> _courseBox;

  CourseRepository(this._courseBox);

  List<Course> getCourses() {
    return _courseBox.values.toList();
  }
}
