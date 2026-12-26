import 'package:flutter/material.dart';

import '../models/student.dart';

const Student currentStudent = Student(
  fullName: 'Bolaji Akintunde Ayomide',
  matricNo: '24/10MSC033',
  department: 'Mathematics and Science',
  level: '300 Level',
  bio: 'I study Mathematics and Science, and I am passionate about AI '
      'automation and cybersecurity. I like building tools that remove '
      'repetitive work, and learning how to keep systems secure while I do it.',
  skills: ['AI automation', 'Cybersecurity', 'Mathematics', 'Flutter'],
  contacts: [
    ContactInfo(
      icon: Icons.email_outlined,
      label: 'Email',
      value: 'bolajiakintunde216@gmail.com',
    ),
    // Placeholder number. Replace it if you want your real number shown.
    ContactInfo(
      icon: Icons.phone_outlined,
      label: 'Phone',
      value: '+234 800 000 0000',
    ),
    ContactInfo(
      icon: Icons.code,
      label: 'GitHub',
      value: 'github.com/beejay437',
    ),
  ],
);
