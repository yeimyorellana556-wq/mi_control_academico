class Course {
  String name;
  List<double> partials; // notas por parcial
  double? finalAverage;

  Course({required this.name, List<double>? partials}) : partials = partials ?? [];

  double computeAverage() {
    if (partials.isEmpty) return 0.0;
    final sum = partials.fold(0.0, (a, b) => a + b);
    finalAverage = sum / partials.length;
    return finalAverage!;
  }
}
