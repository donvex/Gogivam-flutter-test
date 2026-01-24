/// Utility class for formatting dates consistently across the application
class DateFormatter {
  static const List<String> _months = [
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
    'Dec'
  ];

  /// Formats a date to "MMM d" format (e.g., "Jan 15")
  static String formatShort(DateTime date) {
    return '${_months[date.month - 1]} ${date.day}';
  }

  /// Formats a date to "MMM d, yyyy" format (e.g., "Jan 15, 2024")
  static String formatLong(DateTime date) {
    return '${_months[date.month - 1]} ${date.day}, ${date.year}';
  }

  /// Formats a date to "yyyy-MM-dd" format (e.g., "2024-01-15")
  static String formatISO(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  /// Formats a date to a display format based on whether to include year
  static String format(DateTime date, {bool includeYear = true}) {
    return includeYear ? formatLong(date) : formatShort(date);
  }

  /// Formats a date relative to today (e.g., "Today", "Yesterday", "2 days ago")
  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateToCompare = DateTime(date.year, date.month, date.day);
    
    final difference = today.difference(dateToCompare).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference == -1) {
      return 'Tomorrow';
    } else if (difference > 1) {
      return '$difference days ago';
    } else {
      return 'In ${difference.abs()} days';
    }
  }

  /// Formats a date for chart display (month and day only)
  static String formatForChart(DateTime date) {
    return formatShort(date);
  }

  /// Formats a date for order display (includes year)
  static String formatForOrder(DateTime date) {
    return formatLong(date);
  }
}