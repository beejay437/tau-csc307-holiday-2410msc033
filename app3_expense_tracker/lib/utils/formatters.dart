/// The naira sign.
const String nairaSign = '\u20A6';

const List<String> _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// 1234567.5 -> "1,234,567.50" and 1000 -> "1,000". The sign is dropped.
String formatAmount(double value) {
  final parts = value.abs().toStringAsFixed(2).split('.');
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
  final decimals = parts[1] == '00' ? '' : '.${parts[1]}';
  return '$whole$decimals';
}

/// 3500 -> "₦3,500" and -2500 -> "-₦2,500".
String formatNaira(double value) {
  final sign = value < 0 ? '-' : '';
  return '$sign$nairaSign${formatAmount(value)}';
}

/// 27 December 2026 -> "27 Dec 2026".
String formatDate(DateTime date) {
  return '${date.day} ${_months[date.month - 1]} ${date.year}';
}

/// "Today", "Yesterday" or the full date. [today] is passed in so the result
/// does not depend on the clock when testing.
String describeDate(DateTime date, DateTime today) {
  // UTC avoids daylight-saving surprises when counting days.
  final day = DateTime.utc(date.year, date.month, date.day);
  final now = DateTime.utc(today.year, today.month, today.day);
  final difference = now.difference(day).inDays;

  if (difference == 0) return 'Today';
  if (difference == 1) return 'Yesterday';
  return formatDate(date);
}
