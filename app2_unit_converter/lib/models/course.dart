/// Grade points on the 5-point scale. To use a 4-point scale instead, change
/// the numbers here (A: 4, B: 3, C: 2, D: 1, E: 0, F: 0) and update
/// degreeClass() in services/cgpa_calculator.dart.
const Map<String, int> gradePoints = {
  'A': 5,
  'B': 4,
  'C': 3,
  'D': 2,
  'E': 1,
  'F': 0,
};

/// Grades in the order they appear in the dropdown.
final List<String> gradeLetters = gradePoints.keys.toList();

class Course {
  const Course({required this.name, required this.units, required this.grade});

  final String name;
  final int units; // credit units
  final String grade; // a key of gradePoints

  int get gradePoint => gradePoints[grade] ?? 0;

  /// Grade point multiplied by credit units.
  int get qualityPoints => units * gradePoint;
}
