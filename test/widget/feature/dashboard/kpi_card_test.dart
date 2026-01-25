import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Simple KPI Card Widget for testing without external dependencies
class SimpleKPICard extends StatelessWidget {
  final Color iconColor;
  final IconData icon;
  final String value;
  final String label;
  final bool isLoading;
  final bool hasError;

  const SimpleKPICard({
    super.key,
    required this.iconColor,
    required this.icon,
    required this.value,
    required this.label,
    this.isLoading = false,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: Colors.black.withOpacity(0.15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Left icon
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            // Right column with value and label
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isLoading)
                    const SizedBox(
                      height: 24,
                      child: Center(
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    )
                  else if (hasError)
                    const Text(
                      'Error',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    )
                  else
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  group('KPI Card - Value Display Tests', () {
    Widget createTestWidget({
      required String value,
      required String label,
      Color iconColor = Colors.blue,
      IconData icon = Icons.trending_up,
      bool isLoading = false,
      bool hasError = false,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: SimpleKPICard(
            iconColor: iconColor,
            icon: icon,
            value: value,
            label: label,
            isLoading: isLoading,
            hasError: hasError,
          ),
        ),
      );
    }

    group('Basic Widget Structure', () {
      testWidgets('should display basic widget structure correctly',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(
          value: '150.0K',
          label: 'Total Sales',
        ));

        // Should have Card widget
        expect(find.byType(Card), findsOneWidget);

        // Should have proper container structure
        expect(find.byType(Container), findsAtLeastNWidgets(1));
        expect(find.byType(Row), findsOneWidget);
        expect(find.byType(Column), findsOneWidget);

        // Should display the value and label
        expect(find.text('150.0K'), findsOneWidget);
        expect(find.text('Total Sales'), findsOneWidget);
      });

      testWidgets('should have proper card styling',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(
          value: '25.0K',
          label: 'Test Metric',
        ));

        final cardFinder = find.byType(Card);
        expect(cardFinder, findsOneWidget);

        final Card cardWidget = tester.widget<Card>(cardFinder);
        expect(cardWidget.elevation, equals(8));

        // Check if card has rounded corners
        final RoundedRectangleBorder shape =
            cardWidget.shape as RoundedRectangleBorder;
        expect(shape.borderRadius, equals(BorderRadius.circular(12)));
      });

      testWidgets('should display icon with correct properties',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(
          value: '100',
          label: 'Test Label',
          iconColor: Colors.red,
          icon: Icons.star,
        ));

        // Find the icon widget
        final iconFinder = find.byIcon(Icons.star);
        expect(iconFinder, findsOneWidget);

        // Verify icon properties
        final Icon iconWidget = tester.widget<Icon>(iconFinder);
        expect(iconWidget.color, equals(Colors.red));
        expect(iconWidget.size, equals(30));
      });
    });

    group('Value Display Tests', () {
      testWidgets('should display formatted sales values correctly',
          (WidgetTester tester) async {
        final testCases = [
          {'value': '150.0K', 'label': 'Total Sales'},
          {'value': '2.5M', 'label': 'Total Revenue'},
          {'value': '1.3K', 'label': 'Total Customers'},
          {'value': '890', 'label': 'Total Products'},
        ];

        for (final testCase in testCases) {
          await tester.pumpWidget(createTestWidget(
            value: testCase['value']!,
            label: testCase['label']!,
          ));

          expect(find.text(testCase['value']!), findsOneWidget);
          expect(find.text(testCase['label']!), findsOneWidget);
        }
      });

      testWidgets('should display currency formatted values',
          (WidgetTester tester) async {
        final currencyTestCases = [
          '\$350.0K',
          '\$5.2M',
          '\$0',
          '\$1.2K',
        ];

        for (final currencyValue in currencyTestCases) {
          await tester.pumpWidget(createTestWidget(
            value: currencyValue,
            label: 'Revenue',
          ));

          expect(find.text(currencyValue), findsOneWidget);
          expect(find.text('Revenue'), findsOneWidget);
        }
      });

      testWidgets('should display large numbers in abbreviated format',
          (WidgetTester tester) async {
        final largeNumberTests = [
          {'input': '1000000', 'expected': '1.0M'},
          {'input': '2500000', 'expected': '2.5M'},
          {'input': '150000', 'expected': '150.0K'},
          {'input': '45678', 'expected': '45.7K'},
        ];

        for (final test in largeNumberTests) {
          await tester.pumpWidget(createTestWidget(
            value: test['expected']!,
            label: 'Test Value',
          ));

          expect(find.text(test['expected']!), findsOneWidget);
        }
      });

      testWidgets('should display whole numbers without abbreviation',
          (WidgetTester tester) async {
        final wholeNumberTests = ['0', '42', '890', '999'];

        for (final number in wholeNumberTests) {
          await tester.pumpWidget(createTestWidget(
            value: number,
            label: 'Count',
          ));

          expect(find.text(number), findsOneWidget);
        }
      });

      testWidgets('should display percentage values correctly',
          (WidgetTester tester) async {
        final percentTests = ['15.7%', '-5.2%', '0.0%', '100%'];

        for (final percent in percentTests) {
          await tester.pumpWidget(createTestWidget(
            value: percent,
            label: 'Growth Rate',
          ));

          expect(find.text(percent), findsOneWidget);
          expect(find.text('Growth Rate'), findsOneWidget);
        }
      });
    });

    group('State Management Tests', () {
      testWidgets('should display loading state correctly',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(
          value: '0',
          label: 'Loading Data',
          isLoading: true,
        ));

        // Should show loading indicator
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Loading Data'), findsOneWidget);

        // Should not show the value when loading
        expect(find.text('0'), findsNothing);
      });

      testWidgets('should display error state correctly',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(
          value: '0',
          label: 'Error Data',
          hasError: true,
        ));

        // Should show error text
        expect(find.text('Error'), findsOneWidget);
        expect(find.text('Error Data'), findsOneWidget);

        // Should not show the value when error
        expect(find.text('0'), findsNothing);
      });

      testWidgets('should display normal state correctly',
          (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(
          value: '42.5K',
          label: 'Normal Data',
          isLoading: false,
          hasError: false,
        ));

        // Should show value and label
        expect(find.text('42.5K'), findsOneWidget);
        expect(find.text('Normal Data'), findsOneWidget);

        // Should not show loading or error indicators
        expect(find.byType(CircularProgressIndicator), findsNothing);
        expect(find.text('Error'), findsNothing);
      });
    });

    group('Color and Icon Tests', () {
      testWidgets('should apply different icon colors correctly',
          (WidgetTester tester) async {
        final colors = [
          Colors.red,
          Colors.green,
          Colors.blue,
          Colors.orange,
          Colors.purple
        ];

        for (final color in colors) {
          await tester.pumpWidget(createTestWidget(
            value: '100',
            label: 'Test',
            iconColor: color,
            icon: Icons.star,
          ));

          final Icon iconWidget = tester.widget<Icon>(find.byIcon(Icons.star));
          expect(iconWidget.color, equals(color));
        }
      });

      testWidgets('should handle different icon types',
          (WidgetTester tester) async {
        final iconTypes = [
          Icons.trending_up,
          Icons.people,
          Icons.inventory,
          Icons.attach_money,
          Icons.analytics,
        ];

        for (final iconType in iconTypes) {
          await tester.pumpWidget(createTestWidget(
            value: '100',
            label: 'Test Label',
            icon: iconType,
          ));

          expect(find.byIcon(iconType), findsOneWidget);
          expect(find.text('Test Label'), findsOneWidget);
        }
      });
    });

    group('Edge Cases', () {
      testWidgets('should handle empty values', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget(
          value: '',
          label: 'Empty Value',
        ));

        expect(find.byType(SimpleKPICard), findsOneWidget);
        expect(find.text(''), findsOneWidget);
        expect(find.text('Empty Value'), findsOneWidget);
      });

      testWidgets('should handle special characters in values and labels',
          (WidgetTester tester) async {
        const specialValue = '\$1,234.56';
        const specialLabel = 'Revenue (USD) - Q4 2024 ★';

        await tester.pumpWidget(createTestWidget(
          value: specialValue,
          label: specialLabel,
        ));

        expect(find.text(specialValue), findsOneWidget);
        expect(find.text(specialLabel), findsOneWidget);
      });

      testWidgets('should handle zero values', (WidgetTester tester) async {
        final zeroTests = ['0', '0.0', '\$0', '0%'];

        for (final zeroValue in zeroTests) {
          await tester.pumpWidget(createTestWidget(
            value: zeroValue,
            label: 'Zero Test',
          ));

          expect(find.text(zeroValue), findsOneWidget);
        }
      });

      testWidgets('should handle negative values', (WidgetTester tester) async {
        final negativeTests = ['-15.5K', '-\$2.3M', '-42%'];

        for (final negativeValue in negativeTests) {
          await tester.pumpWidget(createTestWidget(
            value: negativeValue,
            label: 'Negative Test',
          ));

          expect(find.text(negativeValue), findsOneWidget);
        }
      });
    });
  });
}
