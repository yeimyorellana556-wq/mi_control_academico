import 'course.dart';

class Student {
  String name;
  String photoUrl; // can be an asset or network url
  List<Course> courses;

  Student({required this.name, required this.photoUrl, List<Course>? courses})
      : courses = courses ?? [];

  double overallAverage() {
    if (courses.isEmpty) return 0.0;
    final averages = courses.map((c) => c.computeAverage()).toList();
    if (averages.isEmpty) return 0.0;
    final sum = averages.fold(0.0, (a, b) => a + b);
    return sum / averages.length;
  }

  String overallRange() {
    final avg = overallAverage();
    if (avg >= 85) return 'Sobresaliente';
    if (avg >= 60) return 'Aprobado';
    return 'Reprobado';
  }
}
