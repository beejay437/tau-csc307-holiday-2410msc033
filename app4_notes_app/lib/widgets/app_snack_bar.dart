import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Shows a short message at the bottom of the screen. Pass [actionLabel] and
/// [onAction] to add a button such as "Undo".
void showAppSnackBar(
  BuildContext context,
  String message, {
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final p = AppPalette.of(context);
  final screenWidth = MediaQuery.sizeOf(context).width;
  final hasAction = actionLabel != null && onAction != null;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        width: screenWidth > 480 ? 440 : screenWidth - 32,
        duration: const Duration(seconds: 5),
        backgroundColor: p.accent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: BorderSide(color: p.ink, width: 1.5),
        ),
        content: Text(
          message,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: p.onAccent,
          ),
        ),
        action: hasAction
            ? SnackBarAction(label: actionLabel, onPressed: onAction)
            : null,
      ),
    );
}
