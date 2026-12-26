import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../theme/app_theme.dart';
import 'barcode_strip.dart';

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
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: p.outline, width: 1.5),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Smaller type and photo on very narrow phones.
          final compact = constraints.maxWidth < 340;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Band(palette: p),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Avatar(
                          initials: student.initials,
                          size: compact ? 76 : 104,
                          palette: p,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            student.fullName,
                            style: TextStyle(
                              fontFamily: AppText.display,
                              fontSize: compact ? 30 : 38,
                              fontWeight: FontWeight.w700,
                              height: 1.0,
                              color: p.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(height: 1, color: p.border),
                    const SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _Field(
                            label: 'Matric no.',
                            value: student.matricNo,
                            mono: true,
                            palette: p,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _Field(
                            label: 'Level',
                            value: student.level,
                            palette: p,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _Field(
                      label: 'Department',
                      value: student.department,
                      palette: p,
                    ),
                    const SizedBox(height: 24),
                    BarcodeStrip(data: student.matricNo, color: p.ink),
                    const SizedBox(height: 8),
                    Text(
                      student.badgeCode,
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: TextStyle(
                        fontFamily: AppText.mono,
                        fontSize: 11,
                        letterSpacing: 1,
                        color: p.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The orange header with the lanyard slot.
class _Band extends StatelessWidget {
  const _Band({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Container(
      color: p.accent,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
      child: Column(
        children: [
          // Lanyard slot, like the punched hole on a physical badge.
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
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'TAU',
                style: TextStyle(
                  fontFamily: AppText.display,
                  fontSize: 46,
                  fontWeight: FontWeight.w700,
                  height: 1.0,
                  color: p.onAccent,
                ),
              ),
              Expanded(
                child: Text(
                  'Student digital ID',
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppText.mono,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: p.onAccent,
                  ),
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
  const _Avatar({
    required this.initials,
    required this.size,
    required this.palette,
  });

  final String initials;
  final double size;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    // To use a real photo, add an image to assets/ and replace the child with
    // backgroundImage: const AssetImage('assets/profile.jpg').
    // Container: 3px padding + 2px border on each side = 10px in total.
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: p.ink, width: 2),
      ),
      child: CircleAvatar(
        radius: (size - 10) / 2,
        backgroundColor: p.accent,
        child: Text(
          initials,
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: size * 0.42,
            fontWeight: FontWeight.w700,
            color: p.onAccent,
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.value,
    required this.palette,
    this.mono = false,
  });

  final String label;
  final String value;
  final AppPalette palette;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: AppText.mono,
            fontSize: 12,
            color: p.muted,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
            fontFamily: mono ? AppText.mono : AppText.body,
            fontSize: mono ? 16 : 18,
            fontWeight: mono ? FontWeight.w500 : FontWeight.w600,
            height: 1.2,
            color: p.ink,
          ),
        ),
      ],
    );
  }
}
