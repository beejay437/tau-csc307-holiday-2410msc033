import 'package:flutter/material.dart';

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
}
