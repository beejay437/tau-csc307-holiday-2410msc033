/// Validator for the note title: required, up to 60 characters. Returns an
/// error message, or null when the value is fine.
String? validateNoteTitle(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Enter a title';
  if (text.length > 60) return 'Keep it under 60 characters';
  return null;
}

/// Validator for the note body: optional, up to 2000 characters.
String? validateNoteBody(String? value) {
  if ((value ?? '').length > 2000) return 'Keep it under 2000 characters';
  return null;
}
