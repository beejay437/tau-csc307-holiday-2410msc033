import 'package:flutter_test/flutter_test.dart';

import 'package:app2_unit_converter/models/course.dart';
import 'package:app2_unit_converter/services/cgpa_calculator.dart';

void main() {
  group('calculateCgpa', () {
    test('weights each grade by its credit units', () {
      // 3 units of A (15) + 2 units of B (8) + 3 units of C (9) = 32 points
      // over 8 units, so the CGPA is 4.0.
      const courses = [
        Course(name: 'MTH 101', units: 3, grade: 'A'),
        Course(name: 'PHY 101', units: 2, grade: 'B'),
        Course(name: 'CSC 101', units: 3, grade: 'C'),
      ];

      expect(totalUnits(courses), 8);
      expect(totalQualityPoints(courses), 32);
      expect(calculateCgpa(courses), closeTo(4.0, 1e-9));
    });

    test('returns null when there are no courses', () {
      expect(calculateCgpa([]), isNull);
    });

    test('an F adds zero points but its units still count', () {
      const courses = [
        Course(name: 'MTH 101', units: 3, grade: 'A'),
        Course(name: 'PHY 101', units: 3, grade: 'F'),
      ];

      expect(calculateCgpa(courses), closeTo(2.5, 1e-9));
    });

    test('a 0-unit course does not change the CGPA', () {
      const courses = [
        Course(name: 'MTH 101', units: 3, grade: 'A'),
        Course(name: 'GST 101', units: 0, grade: 'F'),
      ];

      expect(totalUnits(courses), 3);
      expect(calculateCgpa(courses), closeTo(5.0, 1e-9));
    });

    test('returns null when every course has 0 units', () {
      const courses = [Course(name: 'GST 101', units: 0, grade: 'A')];

      expect(calculateCgpa(courses), isNull);
    });

    test('a single course gives its own grade point', () {
      const courses = [Course(name: 'MTH 101', units: 4, grade: 'D')];

      expect(calculateCgpa(courses), closeTo(2.0, 1e-9));
    });
  });

  group('degreeClass', () {
    test('uses the 5-point cut-offs', () {
      expect(degreeClass(4.5), 'First Class');
      expect(degreeClass(4.49), 'Second Class Upper');
      expect(degreeClass(3.5), 'Second Class Upper');
      expect(degreeClass(3.49), 'Second Class Lower');
      expect(degreeClass(2.4), 'Second Class Lower');
      expect(degreeClass(2.39), 'Third Class');
      expect(degreeClass(1.5), 'Third Class');
      expect(degreeClass(1.49), 'Pass');
      expect(degreeClass(1.0), 'Pass');
      expect(degreeClass(0.99), 'Fail');
    });
  });

  group('degreeBandIndex', () {
    test('places a CGPA in the right band of the ruler', () {
      expect(degreeBandIndex(0), 0);
      expect(degreeBandIndex(1.2), 1);
      expect(degreeBandIndex(2.0), 2);
      expect(degreeBandIndex(3.0), 3);
      expect(degreeBandIndex(4.0), 4);
      expect(degreeBandIndex(5.0), 5);
    });
  });

  group('validateCourseName', () {
    test('rejects empty and blank names', () {
      expect(validateCourseName(null), isNotNull);
      expect(validateCourseName(''), isNotNull);
      expect(validateCourseName('   '), isNotNull);
    });

    test('rejects names longer than 40 characters', () {
      expect(validateCourseName('x' * 41), isNotNull);
    });

    test('accepts a normal course code', () {
      expect(validateCourseName('MTH 301'), isNull);
    });
  });

  group('validateCreditUnits', () {
    test('rejects empty input', () {
      expect(validateCreditUnits(null), isNotNull);
      expect(validateCreditUnits(''), isNotNull);
    });

    test('rejects text and decimals', () {
      expect(validateCreditUnits('abc'), isNotNull);
      expect(validateCreditUnits('3.5'), isNotNull);
    });

    test('rejects negatives and numbers above 10', () {
      expect(validateCreditUnits('-2'), isNotNull);
      expect(validateCreditUnits('11'), isNotNull);
    });

    test('accepts whole numbers from 0 to 10', () {
      expect(validateCreditUnits('0'), isNull);
      expect(validateCreditUnits('1'), isNull);
      expect(validateCreditUnits('3'), isNull);
      expect(validateCreditUnits('10'), isNull);
    });
  });
}
