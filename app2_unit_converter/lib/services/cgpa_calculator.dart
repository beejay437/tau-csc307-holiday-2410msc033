import '../models/course.dart';

int totalUnits(List<Course> courses) {
  return courses.fold<int>(0, (sum, course) => sum + course.units);
}

int totalQualityPoints(List<Course> courses) {
  return courses.fold<int>(0, (sum, course) => sum + course.qualityPoints);
}

/// CGPA = sum(grade point x credit units) / sum(credit units).
/// Returns null when there are no courses yet.
double? calculateCgpa(List<Course> courses) {
  final units = totalUnits(courses);
  if (units == 0) return null;
  return totalQualityPoints(courses) / units;
}

/// Class of degree on the 5-point scale. Change these cut-offs if your
/// department uses a different scale.
String degreeClass(double cgpa) {
  if (cgpa >= 4.5) return 'First Class';
  if (cgpa >= 3.5) return 'Second Class Upper';
  if (cgpa >= 2.4) return 'Second Class Lower';
  if (cgpa >= 1.5) return 'Third Class';
  if (cgpa >= 1.0) return 'Pass';
  return 'Fail';
}

/// Form validator for the course name. Returns an error message, or null when
/// the value is fine.
String? validateCourseName(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Enter a course code or title';
  if (text.length > 40) return 'Keep it under 40 characters';
  return null;
}

/// Form validator for credit units: a whole number from 1 to 10.
String? validateCreditUnits(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Enter the credit units';

  final units = int.tryParse(text);
  if (units == null) return 'Use a whole number';
  if (units < 1 || units > 10) return 'Units must be from 1 to 10';
  return null;
}
