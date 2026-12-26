import 'package:material_ui/material_ui.dart';

import '../data/student_data.dart';
import '../models/student.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_tile.dart';
import '../widgets/id_card.dart';
import '../widgets/section_block.dart';
import '../widgets/theme_toggle.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onThemeChanged});

  /// Called with true for dark mode, false for light mode.
  final ValueChanged<bool> onThemeChanged;

  /// At this width and above, the badge sits beside the details.
  static const double _wideBreakpoint = 860;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: Text(
          'Digital ID',
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: p.ink,
          ),
        ),
        actions: [
          ThemeToggle(isDark: isDark, onChanged: onThemeChanged),
          const SizedBox(width: 20),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(height: 2, color: p.ink),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= _wideBreakpoint;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 48),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1040),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: const IdCard(student: currentStudent),
          ),
        ),
        const SizedBox(height: 40),
        const _Dossier(student: currentStudent),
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
        SizedBox(width: 380, child: IdCard(student: currentStudent)),
        SizedBox(width: 56),
        Expanded(child: _Dossier(student: currentStudent)),
      ],
    );
  }
}

/// About, skills and contact details.
class _Dossier extends StatelessWidget {
  const _Dossier({required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionBlock(
          title: 'About',
          child: Text(
            student.bio,
            style: TextStyle(fontSize: 19, height: 1.5, color: p.ink),
          ),
        ),
        const SizedBox(height: 44),
        SectionBlock(
          title: 'Skills',
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final skill in student.skills) _SkillTag(label: skill),
            ],
          ),
        ),
        const SizedBox(height: 44),
        SectionBlock(
          title: 'Contact',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final contact in student.contacts)
                ContactTile(contact: contact),
            ],
          ),
        ),
      ],
    );
  }
}

class _SkillTag extends StatelessWidget {
  const _SkillTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        border: Border.all(color: p.ink, width: 1.5),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: AppText.mono,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: p.ink,
        ),
      ),
    );
  }
}
