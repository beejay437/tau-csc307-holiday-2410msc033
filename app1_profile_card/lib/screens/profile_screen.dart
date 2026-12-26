import 'package:flutter/material.dart';

import '../data/student_data.dart';
import '../models/student.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_tile.dart';
import '../widgets/id_card.dart';
import '../widgets/section_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onThemeChanged});

  /// Called with true for dark mode, false for light mode.
  final ValueChanged<bool> onThemeChanged;

  /// At this width and above, the ID card sits beside the details.
  static const double _wideBreakpoint = 720;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Digital ID',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Icon(
            isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            size: 20,
            color: p.muted,
          ),
          Switch(value: isDark, onChanged: onThemeChanged),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= _wideBreakpoint;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: isWide ? const _WideLayout() : const _NarrowLayout(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NarrowLayout extends StatelessWidget {
  const _NarrowLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IdCard(student: currentStudent),
        SizedBox(height: 16),
        _DetailSections(student: currentStudent),
      ],
    );
  }
}

class _WideLayout extends StatelessWidget {
  const _WideLayout();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 4, child: IdCard(student: currentStudent)),
        SizedBox(width: 16),
        Expanded(flex: 5, child: _DetailSections(student: currentStudent)),
      ],
    );
  }
}

class _DetailSections extends StatelessWidget {
  const _DetailSections({required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          title: 'About',
          child: Text(
            student.bio,
            style: TextStyle(color: p.ink, fontSize: 15, height: 1.5),
          ),
        ),
        const SizedBox(height: 16),
        SectionCard(
          title: 'Skills',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in student.skills) _SkillChip(label: skill),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionCard(
          title: 'Contact',
          childPadding: const EdgeInsets.only(bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final contact in student.contacts)
                ContactTile(contact: contact),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                child: Text(
                  'Tap a contact to copy it.',
                  style: TextStyle(color: p.muted, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: p.accentSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: p.accent,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
