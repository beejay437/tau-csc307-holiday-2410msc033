/// Validator for the transaction title. Returns an error message, or null
/// when the value is fine.
String? validateTitle(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Enter a title';
  if (text.length > 40) return 'Keep it under 40 characters';
  return null;
}

/// Validator for the amount: a number above 0 and up to 1,000,000,000.
String? validateAmount(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Enter an amount';

  final amount = double.tryParse(text);
  if (amount == null) return 'Use numbers only';
  if (amount <= 0) return 'Amount must be more than 0';
  if (amount > 1000000000) return 'That amount is too large';
  return null;
}
