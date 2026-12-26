import 'package:flutter/material.dart';

import '../models/student.dart';
import '../theme/app_theme.dart';

class IdCard extends StatelessWidget {
  const IdCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(palette: p),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            child: Column(
              children: [
                _Avatar(initials: student.initials, palette: p),
                const SizedBox(height: 18),
                Text(
                  student.fullName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: p.ink,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  student.matricNo,
                  style: TextStyle(
                    color: p.accent,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 22),
                Divider(color: p.border, height: 1),
                const SizedBox(height: 8),
                _DetailRow(
                  label: 'Department',
                  value: student.department,
                  palette: p,
                ),
                _DetailRow(label: 'Level', value: student.level, palette: p),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Container(
      color: p.accent,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Column(
        children: [
          // Lanyard slot, like the punched hole on a physical ID card.
          Container(
            width: 56,
            height: 10,
            decoration: BoxDecoration(
              color: p.background,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.badge_outlined, size: 20, color: p.onAccent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Student Digital ID',
                  style: TextStyle(
                    color: p.onAccent,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                'TAU',
                style: TextStyle(
                  color: p.onAccent,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.initials, required this.palette});

  final String initials;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    // To use a real photo, add an image to assets/ and replace the child with
    // backgroundImage: const AssetImage('assets/profile.jpg').
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: p.accent, width: 2),
      ),
      child: CircleAvatar(
        radius: 48,
        backgroundColor: p.accentSoft,
        child: Text(
          initials,
          style: TextStyle(
            color: p.accent,
            fontSize: 32,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    required this.palette,
  });

  final String label;
  final String value;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: p.muted, fontSize: 14)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: p.ink,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
