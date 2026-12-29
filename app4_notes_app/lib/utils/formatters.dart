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
