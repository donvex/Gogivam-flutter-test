import 'package:flutter_test/flutter_test.dart';
import '../../lib/utils/date_formatter.dart';

void main() {
  group('DateFormatter', () {
    group('formatShort', () {
      test('formats date correctly without year', () {
        final date = DateTime(2024, 1, 15);
        expect(DateFormatter.formatShort(date), equals('Jan 15'));
      });

      test('formats date correctly for different months', () {
        expect(
            DateFormatter.formatShort(DateTime(2024, 2, 5)), equals('Feb 5'));
        expect(
            DateFormatter.formatShort(DateTime(2024, 3, 10)), equals('Mar 10'));
        expect(DateFormatter.formatShort(DateTime(2024, 12, 25)),
            equals('Dec 25'));
      });

      test('formats single digit days correctly', () {
        final date = DateTime(2024, 6, 3);
        expect(DateFormatter.formatShort(date), equals('Jun 3'));
      });

      test('formats double digit days correctly', () {
        final date = DateTime(2024, 8, 23);
        expect(DateFormatter.formatShort(date), equals('Aug 23'));
      });
    });

    group('formatLong', () {
      test('formats date correctly with year', () {
        final date = DateTime(2024, 1, 15);
        expect(DateFormatter.formatLong(date), equals('Jan 15, 2024'));
      });

      test('formats date correctly for different years', () {
        expect(DateFormatter.formatLong(DateTime(2023, 5, 10)),
            equals('May 10, 2023'));
        expect(DateFormatter.formatLong(DateTime(2025, 9, 7)),
            equals('Sep 7, 2025'));
      });

      test('formats leap year dates correctly', () {
        final date = DateTime(2024, 2, 29); // Leap year
        expect(DateFormatter.formatLong(date), equals('Feb 29, 2024'));
      });
    });

    group('formatISO', () {
      test('formats date in ISO format', () {
        final date = DateTime(2024, 1, 15);
        expect(DateFormatter.formatISO(date), equals('2024-01-15'));
      });

      test('pads single digit months correctly', () {
        final date = DateTime(2024, 3, 5);
        expect(DateFormatter.formatISO(date), equals('2024-03-05'));
      });

      test('pads single digit days correctly', () {
        final date = DateTime(2024, 11, 7);
        expect(DateFormatter.formatISO(date), equals('2024-11-07'));
      });

      test('handles end of year correctly', () {
        final date = DateTime(2024, 12, 31);
        expect(DateFormatter.formatISO(date), equals('2024-12-31'));
      });
    });

    group('format', () {
      test('includes year when includeYear is true', () {
        final date = DateTime(2024, 6, 15);
        expect(DateFormatter.format(date, includeYear: true),
            equals('Jun 15, 2024'));
      });

      test('excludes year when includeYear is false', () {
        final date = DateTime(2024, 6, 15);
        expect(
            DateFormatter.format(date, includeYear: false), equals('Jun 15'));
      });

      test('includes year by default', () {
        final date = DateTime(2024, 6, 15);
        expect(DateFormatter.format(date), equals('Jun 15, 2024'));
      });
    });

    group('formatRelative', () {
      test('returns "Today" for same date', () {
        final now = DateTime.now();
        final today = DateTime(
            now.year, now.month, now.day, 8, 30, 0); // Same day, different time
        expect(DateFormatter.formatRelative(today), equals('Today'));
      });

      test('returns "Yesterday" for previous day', () {
        final now = DateTime.now();
        final yesterday = DateTime(now.year, now.month, now.day - 1);
        expect(DateFormatter.formatRelative(yesterday), equals('Yesterday'));
      });

      test('returns "Tomorrow" for next day', () {
        final now = DateTime.now();
        final tomorrow = DateTime(now.year, now.month, now.day + 1);
        expect(DateFormatter.formatRelative(tomorrow), equals('Tomorrow'));
      });

      test('returns correct format for multiple days ago', () {
        final now = DateTime.now();
        final threeDaysAgo = DateTime(now.year, now.month, now.day - 3);
        expect(
            DateFormatter.formatRelative(threeDaysAgo), equals('3 days ago'));
      });

      test('returns correct format for future dates', () {
        final now = DateTime.now();
        final inFiveDays = DateTime(now.year, now.month, now.day + 5);
        expect(DateFormatter.formatRelative(inFiveDays), equals('In 5 days'));
      });

      test('handles date differences correctly', () {
        final now = DateTime.now();
        // Test with a date that's more than one day ago
        final someDaysAgo = now.subtract(Duration(days: 7));
        final result = DateFormatter.formatRelative(someDaysAgo);
        expect(result, contains('days ago'));
      });
    });

    group('formatForChart', () {
      test('returns same as formatShort', () {
        final date = DateTime(2024, 7, 20);
        expect(DateFormatter.formatForChart(date),
            equals(DateFormatter.formatShort(date)));
        expect(DateFormatter.formatForChart(date), equals('Jul 20'));
      });
    });

    group('formatForOrder', () {
      test('returns same as formatLong', () {
        final date = DateTime(2024, 7, 20);
        expect(DateFormatter.formatForOrder(date),
            equals(DateFormatter.formatLong(date)));
        expect(DateFormatter.formatForOrder(date), equals('Jul 20, 2024'));
      });
    });

    group('edge cases', () {
      test('handles first day of year', () {
        final newYear = DateTime(2024, 1, 1);
        expect(DateFormatter.formatShort(newYear), equals('Jan 1'));
        expect(DateFormatter.formatLong(newYear), equals('Jan 1, 2024'));
        expect(DateFormatter.formatISO(newYear), equals('2024-01-01'));
      });

      test('handles last day of year', () {
        final newYearEve = DateTime(2024, 12, 31);
        expect(DateFormatter.formatShort(newYearEve), equals('Dec 31'));
        expect(DateFormatter.formatLong(newYearEve), equals('Dec 31, 2024'));
        expect(DateFormatter.formatISO(newYearEve), equals('2024-12-31'));
      });

      test('handles leap year February 29th', () {
        final leapDay = DateTime(2024, 2, 29);
        expect(DateFormatter.formatShort(leapDay), equals('Feb 29'));
        expect(DateFormatter.formatLong(leapDay), equals('Feb 29, 2024'));
        expect(DateFormatter.formatISO(leapDay), equals('2024-02-29'));
      });

      test('handles very old dates', () {
        final oldDate = DateTime(1999, 5, 15);
        expect(DateFormatter.formatLong(oldDate), equals('May 15, 1999'));
      });

      test('handles future dates', () {
        final futureDate = DateTime(2030, 8, 10);
        expect(DateFormatter.formatLong(futureDate), equals('Aug 10, 2030'));
      });
    });

    group('consistency across all months', () {
      test('all months format correctly', () {
        final expectedMonths = [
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

        for (int month = 1; month <= 12; month++) {
          final date = DateTime(2024, month, 15);
          final formatted = DateFormatter.formatShort(date);
          expect(formatted, equals('${expectedMonths[month - 1]} 15'));
        }
      });
    });

    group('performance considerations', () {
      test('handles multiple rapid calls efficiently', () {
        final dates = List.generate(100, (i) => DateTime(2024, 1, i % 28 + 1));

        expect(() {
          for (final date in dates) {
            DateFormatter.formatShort(date);
            DateFormatter.formatLong(date);
            DateFormatter.formatISO(date);
          }
        }, returnsNormally);
      });
    });
  });
}
