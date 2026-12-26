import 'package:material_ui/material_ui.dart';

class ContactInfo {
  const ContactInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

class Student {
  const Student({
    required this.fullName,
    required this.matricNo,
    required this.department,
    required this.level,
    required this.bio,
    required this.skills,
    required this.contacts,
  });

  final String fullName;
  final String matricNo;
  final String department;
  final String level;
  final String bio;
  final List<String> skills;
  final List<ContactInfo> contacts;

  /// First letters of the first two names, e.g. "Bolaji Akintunde" -> "BA".
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  /// Short code printed under the barcode, e.g. "TAU<<24<10MSC033<<300".
  String get badgeCode {
    final year = level.split(' ').first;
    return 'TAU<<${matricNo.replaceAll('/', '<')}<<$year';
  }
}
