import '../../data/models/course.dart';

abstract class CourseState {
  const CourseState();
}

class CourseInitial extends CourseState {
  const CourseInitial();
}

class CourseLoading extends CourseState {
  const CourseLoading();
}

class CourseLoaded extends CourseState {
  final List<Course> courses;

  const CourseLoaded(this.courses);
}

class CourseError extends CourseState {
  final String message;

  const CourseError(this.message);
}
