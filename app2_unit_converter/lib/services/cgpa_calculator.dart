import '../models/course.dart';
import '../models/degree_band.dart';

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

/// Index of the degree band a CGPA falls in (see degreeBands).
int degreeBandIndex(double cgpa) {
  final index = degreeBands.lastIndexWhere((band) => cgpa >= band.min);
  return index < 0 ? 0 : index;
}

/// Class of degree for a CGPA, e.g. "Second Class Upper".
String degreeClass(double cgpa) => degreeBands[degreeBandIndex(cgpa)].name;

/// Form validator for the course name. Returns an error message, or null when
/// the value is fine.
String? validateCourseName(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Enter a course code';
  if (text.length > 40) return 'Keep it under 40 characters';
  return null;
}

/// Form validator for credit units: a whole number from 0 to 10. Some
/// courses carry 0 units; they are allowed but do not count towards the CGPA.
String? validateCreditUnits(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Enter the credit units';

  final units = int.tryParse(text);
  if (units == null) return 'Use a whole number';
  if (units < 0 || units > 10) return 'Units must be from 0 to 10';
  return null;
}
