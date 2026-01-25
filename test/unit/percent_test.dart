import 'package:flutter_test/flutter_test.dart';
import '../../lib/utils/percent_formatter.dart';

void main() {
  group('PercentFormatter', () {
    group('formatPercent', () {
      test('formats percentage with default decimal places', () {
        expect(PercentFormatter.formatPercent(25.0), equals('25.0%'));
        expect(PercentFormatter.formatPercent(33.333), equals('33.3%'));
      });

      test('formats percentage with custom decimal places', () {
        expect(PercentFormatter.formatPercent(25.0, decimalPlaces: 0),
            equals('25%'));
        expect(PercentFormatter.formatPercent(33.333, decimalPlaces: 2),
            equals('33.33%'));
        expect(PercentFormatter.formatPercent(33.333, decimalPlaces: 3),
            equals('33.333%'));
      });

      test('handles negative percentages', () {
        expect(PercentFormatter.formatPercent(-15.5), equals('-15.5%'));
        expect(PercentFormatter.formatPercent(-15.5, decimalPlaces: 0),
            equals('-16%'));
      });

      test('handles zero percentage', () {
        expect(PercentFormatter.formatPercent(0.0), equals('0.0%'));
        expect(PercentFormatter.formatPercent(0.0, decimalPlaces: 0),
            equals('0%'));
      });
    });

    group('formatPercentSmart', () {
      test('formats whole numbers without decimals', () {
        expect(PercentFormatter.formatPercentSmart(25.0), equals('25%'));
        expect(PercentFormatter.formatPercentSmart(100.0), equals('100%'));
        expect(PercentFormatter.formatPercentSmart(0.0), equals('0%'));
      });

      test('formats decimal numbers with one decimal place', () {
        expect(PercentFormatter.formatPercentSmart(25.5), equals('25.5%'));
        expect(PercentFormatter.formatPercentSmart(33.7), equals('33.7%'));
      });

      test('handles negative percentages', () {
        expect(PercentFormatter.formatPercentSmart(-15.0), equals('-15%'));
        expect(PercentFormatter.formatPercentSmart(-15.5), equals('-15.5%'));
      });
    });
  });
}
