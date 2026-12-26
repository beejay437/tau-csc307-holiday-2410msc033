import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/student.dart';
import '../theme/app_theme.dart';

class ContactTile extends StatelessWidget {
  const ContactTile({super.key, required this.contact});

  final ContactInfo contact;

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: contact.value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('${contact.label} copied')));
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return InkWell(
      onTap: () => _copy(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: p.accentSoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(contact.icon, size: 20, color: p.accent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.label,
                    style: TextStyle(color: p.muted, fontSize: 13),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    contact.value,
                    style: TextStyle(
                      color: p.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.copy_rounded, size: 18, color: p.muted),
          ],
        ),
      ),
    );
  }
}
