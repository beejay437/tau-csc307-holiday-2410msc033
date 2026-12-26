import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../models/student.dart';
import '../theme/app_theme.dart';

class ContactTile extends StatefulWidget {
  const ContactTile({super.key, required this.contact});

  final ContactInfo contact;

  @override
  State<ContactTile> createState() => _ContactTileState();
}

class _ContactTileState extends State<ContactTile> {
  bool _copied = false;
  Timer? _resetTimer;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.contact.value));
    if (!mounted) return;

    setState(() => _copied = true);
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(milliseconds: 1600), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final contact = widget.contact;

    return InkWell(
      onTap: _copy,
      hoverColor: p.accentSoft,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: p.border)),
        ),
        child: Row(
          children: [
            Icon(contact.icon, size: 22, color: p.ink),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.label,
                    style: TextStyle(
                      fontFamily: AppText.mono,
                      fontSize: 12,
                      color: p.muted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    contact.value,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w500,
                      color: p.ink,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: _copied
                  ? _CopiedBadge(key: const ValueKey('copied'), palette: p)
                  : _CopyHint(key: const ValueKey('copy'), palette: p),
            ),
          ],
        ),
      ),
    );
  }
}

class _CopyHint extends StatelessWidget {
  const _CopyHint({super.key, required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.content_copy_outlined, size: 16, color: p.muted),
        const SizedBox(width: 6),
        Text(
          'Copy',
          style: TextStyle(
            fontFamily: AppText.mono,
            fontSize: 12,
            color: p.muted,
          ),
        ),
      ],
    );
  }
}

class _CopiedBadge extends StatelessWidget {
  const _CopiedBadge({super.key, required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: p.accent,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check, size: 14, color: p.onAccent),
          const SizedBox(width: 4),
          Text(
            'Copied',
            style: TextStyle(
              fontFamily: AppText.mono,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: p.onAccent,
            ),
          ),
        ],
      ),
    );
  }
}
