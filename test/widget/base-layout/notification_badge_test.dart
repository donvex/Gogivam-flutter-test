import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Simple News Notification Badge Widget for testing without external dependencies
class NewsNotificationBadge extends StatelessWidget {
  final int leadCount;
  final VoidCallback? onTap;

  const NewsNotificationBadge({
    super.key,
    required this.leadCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(width: 8),
            const Text(
              'You have ',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF374151),
              ),
            ),
            Text(
              leadCount.toString(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF10B981),
              ),
            ),
            const SizedBox(width: 4),
            const Text(
              ' news leads',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF374151),
              ),
            ),
            const Icon(
              Icons.notifications_outlined,
              size: 18,
              color: Color(0xFF6B7280),
            ),
          ],
        ),
      ),
    );
  }
}

/// Simple NavBar Widget for testing notification badge in context
class SimpleNavBar extends StatelessWidget {
  final int leadCount;
  final String username;
  final bool isMobile;

  const SimpleNavBar({
    super.key,
    required this.leadCount,
    this.username = 'donvex',
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE5E7EB),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Left side - App Title
          Text(
            'GOGIVAM',
            style: TextStyle(
              fontSize: isMobile ? 20 : 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1F2937),
            ),
          ),
          const Spacer(),
          // Desktop view - show notification
          if (!isMobile) ...[
            NewsNotificationBadge(leadCount: leadCount),
            const SizedBox(width: 20),
            // Username
            Text(
              username,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF374151),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

void main() {
  group('Notification Badge Tests', () {
    Widget createNotificationBadgeWidget({
      required int leadCount,
      VoidCallback? onTap,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: NewsNotificationBadge(
            leadCount: leadCount,
            onTap: onTap,
          ),
        ),
      );
    }

    Widget createNavBarWidget({
      required int leadCount,
      String username = 'donvex',
      bool isMobile = false,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: SimpleNavBar(
            leadCount: leadCount,
            username: username,
            isMobile: isMobile,
          ),
        ),
      );
    }

    group('Lead Count Display Tests', () {
      testWidgets('should display single lead count correctly',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 1));

        // Should display the notification badge
        expect(find.byType(NewsNotificationBadge), findsOneWidget);

        // Should display the lead count
        expect(find.text('1'), findsOneWidget);
        expect(find.text('You have '), findsOneWidget);
        expect(find.text(' news leads'), findsOneWidget);

        // Should have notification icon
        expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);

        // Should have proper container styling
        final containerFinder = find.byType(Container);
        expect(containerFinder, findsOneWidget);

        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(decoration.color, equals(const Color(0xFFF9FAFB)));
        expect(decoration.borderRadius, equals(BorderRadius.circular(6)));
      });

      testWidgets('should display multiple lead counts correctly',
          (WidgetTester tester) async {
        final testCases = [0, 5, 21, 99, 100, 999, 1234];

        for (final leadCount in testCases) {
          await tester
              .pumpWidget(createNotificationBadgeWidget(leadCount: leadCount));

          expect(find.text(leadCount.toString()), findsOneWidget);
          expect(find.text('You have '), findsOneWidget);
          expect(find.text(' news leads'), findsOneWidget);
          expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);
        }
      });

      testWidgets('should display zero leads correctly',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 0));

        expect(find.text('0'), findsOneWidget);
        expect(find.text('You have '), findsOneWidget);
        expect(find.text(' news leads'), findsOneWidget);

        // Verify the count is displayed in green color
        final textFinder = find.text('0');
        final Text textWidget = tester.widget<Text>(textFinder);
        expect(textWidget.style?.color, equals(const Color(0xFF10B981)));
        expect(textWidget.style?.fontWeight, equals(FontWeight.bold));
        expect(textWidget.style?.fontSize, equals(14));
      });

      testWidgets('should display large lead counts correctly',
          (WidgetTester tester) async {
        final largeCounts = [1000, 5000, 10000, 99999];

        for (final count in largeCounts) {
          await tester
              .pumpWidget(createNotificationBadgeWidget(leadCount: count));

          expect(find.text(count.toString()), findsOneWidget);
          expect(find.byType(NewsNotificationBadge), findsOneWidget);
        }
      });

      testWidgets('should highlight lead count with green color',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 42));

        final leadCountFinder = find.text('42');
        expect(leadCountFinder, findsOneWidget);

        final Text leadCountWidget = tester.widget<Text>(leadCountFinder);
        expect(leadCountWidget.style?.color, equals(const Color(0xFF10B981)));
        expect(leadCountWidget.style?.fontWeight, equals(FontWeight.bold));
        expect(leadCountWidget.style?.fontSize, equals(14));

        // Verify other text elements have different styling
        final prefixFinder = find.text('You have ');
        final Text prefixWidget = tester.widget<Text>(prefixFinder);
        expect(prefixWidget.style?.color, equals(const Color(0xFF374151)));
        expect(prefixWidget.style?.fontWeight, isNot(FontWeight.bold));
      });
    });

    group('Text Content Tests', () {
      testWidgets(
          'should display correct text content for different lead counts',
          (WidgetTester tester) async {
        final testCases = [
          {'count': 1, 'expectedText': 'You have 1 news leads'},
          {'count': 21, 'expectedText': 'You have 21 news leads'},
          {'count': 100, 'expectedText': 'You have 100 news leads'},
        ];

        for (final testCase in testCases) {
          await tester.pumpWidget(createNotificationBadgeWidget(
            leadCount: testCase['count'] as int,
          ));

          // Check that all parts of the text are present
          expect(find.text('You have '), findsOneWidget);
          expect(
              find.text((testCase['count'] as int).toString()), findsOneWidget);
          expect(find.text(' news leads'), findsOneWidget);
        }
      });
    });

    group('Icon Display Tests', () {
      testWidgets('should display notification icon with correct properties',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 10));

        final iconFinder = find.byIcon(Icons.notifications_outlined);
        expect(iconFinder, findsOneWidget);

        final Icon iconWidget = tester.widget<Icon>(iconFinder);
        expect(iconWidget.size, equals(18));
        expect(iconWidget.color, equals(const Color(0xFF6B7280)));
      });

      testWidgets('should display icon regardless of lead count',
          (WidgetTester tester) async {
        final leadCounts = [0, 1, 50, 999];

        for (final count in leadCounts) {
          await tester
              .pumpWidget(createNotificationBadgeWidget(leadCount: count));
          expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);
        }
      });
    });

    group('Badge Styling Tests', () {
      testWidgets('should have consistent container styling',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 25));

        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);

        expect(containerWidget.padding,
            equals(const EdgeInsets.symmetric(horizontal: 12, vertical: 8)));

        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(decoration.color, equals(const Color(0xFFF9FAFB)));
        expect(decoration.borderRadius, equals(BorderRadius.circular(6)));
      });

      testWidgets('should maintain layout structure',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 15));

        // Should have main Row container
        expect(find.byType(Row), findsOneWidget);

        // Row should have MainAxisSize.min
        final rowFinder = find.byType(Row);
        final Row rowWidget = tester.widget<Row>(rowFinder);
        expect(rowWidget.mainAxisSize, equals(MainAxisSize.min));

        // Should have proper spacing elements
        expect(find.byType(SizedBox), findsAtLeastNWidgets(1));
      });
    });

    group('Interaction Tests', () {
      testWidgets('should handle tap interaction', (WidgetTester tester) async {
        bool wasTapped = false;

        await tester.pumpWidget(createNotificationBadgeWidget(
          leadCount: 5,
          onTap: () {
            wasTapped = true;
          },
        ));

        // Should have GestureDetector
        expect(find.byType(GestureDetector), findsOneWidget);

        // Tap on the notification badge
        await tester.tap(find.byType(NewsNotificationBadge));
        await tester.pump();

        expect(wasTapped, isTrue);
      });

      testWidgets('should handle tap interaction on different elements',
          (WidgetTester tester) async {
        int tapCount = 0;

        await tester.pumpWidget(createNotificationBadgeWidget(
          leadCount: 12,
          onTap: () {
            tapCount++;
          },
        ));

        // Tap on different parts of the badge
        await tester.tap(find.text('12'));
        await tester.pump();
        expect(tapCount, equals(1));

        await tester.tap(find.byIcon(Icons.notifications_outlined));
        await tester.pump();
        expect(tapCount, equals(2));

        await tester.tap(find.text('You have '));
        await tester.pump();
        expect(tapCount, equals(3));
      });
    });

    group('NavBar Integration Tests', () {
      testWidgets('should display notification badge in navbar context',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNavBarWidget(leadCount: 21));

        // Should display navbar elements
        expect(find.text('GOGIVAM'), findsOneWidget);
        expect(find.text('donvex'), findsOneWidget);

        // Should display notification badge
        expect(find.byType(NewsNotificationBadge), findsOneWidget);
        expect(find.text('21'), findsOneWidget);
        expect(find.text('You have '), findsOneWidget);
        expect(find.text(' news leads'), findsOneWidget);

        // Should have proper navbar structure
        expect(find.byType(Container), findsAtLeastNWidgets(1));
      });

      testWidgets('should hide notification badge on mobile view',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNavBarWidget(
          leadCount: 15,
          isMobile: true,
        ));

        // Should display app title
        expect(find.text('GOGIVAM'), findsOneWidget);

        // Should NOT display notification badge on mobile
        expect(find.byType(NewsNotificationBadge), findsNothing);
        expect(find.text('15'), findsNothing);
        expect(find.text('You have '), findsNothing);
      });

      testWidgets('should display notification badge on desktop view',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNavBarWidget(
          leadCount: 42,
          isMobile: false,
        ));

        // Should display app title
        expect(find.text('GOGIVAM'), findsOneWidget);

        // Should display notification badge on desktop
        expect(find.byType(NewsNotificationBadge), findsOneWidget);
        expect(find.text('42'), findsOneWidget);
        expect(find.text('donvex'), findsOneWidget);
      });

      testWidgets('should handle different usernames with notification badge',
          (WidgetTester tester) async {
        final usernames = ['admin', 'john_doe', 'test_user'];

        for (final username in usernames) {
          await tester.pumpWidget(createNavBarWidget(
            leadCount: 10,
            username: username,
            isMobile: false,
          ));

          expect(find.text(username), findsOneWidget);
          expect(find.byType(NewsNotificationBadge), findsOneWidget);
          expect(find.text('10'), findsOneWidget);
        }
      });
    });

    group('Responsive Design Tests', () {
      testWidgets('should adapt to different screen contexts',
          (WidgetTester tester) async {
        // Test desktop context
        await tester.binding.setSurfaceSize(const Size(1200, 800));
        await tester
            .pumpWidget(createNavBarWidget(leadCount: 8, isMobile: false));

        expect(find.byType(NewsNotificationBadge), findsOneWidget);
        expect(find.text('8'), findsOneWidget);

        // Test mobile context
        await tester.binding.setSurfaceSize(const Size(400, 600));
        await tester
            .pumpWidget(createNavBarWidget(leadCount: 8, isMobile: true));

        expect(find.byType(NewsNotificationBadge), findsNothing);
        expect(find.text('8'), findsNothing);
      });

      testWidgets('should maintain badge size across different lead counts',
          (WidgetTester tester) async {
        final counts = [1, 99, 999, 9999];

        for (final count in counts) {
          await tester
              .pumpWidget(createNotificationBadgeWidget(leadCount: count));

          final containerFinder = find.byType(Container);
          final Container containerWidget =
              tester.widget<Container>(containerFinder);

          // Padding should remain consistent
          expect(containerWidget.padding,
              equals(const EdgeInsets.symmetric(horizontal: 12, vertical: 8)));

          // Should display the count
          expect(find.text(count.toString()), findsOneWidget);
        }
      });
    });

    group('Edge Cases Tests', () {
      testWidgets('should handle negative lead counts gracefully',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: -5));

        // Should still display the badge
        expect(find.byType(NewsNotificationBadge), findsOneWidget);
        expect(find.text('-5'), findsOneWidget);
        expect(find.text('You have '), findsOneWidget);
        expect(find.text(' news leads'), findsOneWidget);
      });

      testWidgets('should handle large lead counts',
          (WidgetTester tester) async {
        const largeCount = 9999;

        await tester
            .pumpWidget(createNotificationBadgeWidget(leadCount: largeCount));

        expect(find.text(largeCount.toString()), findsOneWidget);
        expect(find.byType(NewsNotificationBadge), findsOneWidget);
        expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);
      });

      testWidgets('should maintain styling consistency across edge cases',
          (WidgetTester tester) async {
        final edgeCases = [0, -1, 999];

        for (final count in edgeCases) {
          await tester
              .pumpWidget(createNotificationBadgeWidget(leadCount: count));

          // Should maintain consistent styling
          final textFinder = find.text(count.toString());
          final Text textWidget = tester.widget<Text>(textFinder);
          expect(textWidget.style?.color, equals(const Color(0xFF10B981)));
          expect(textWidget.style?.fontWeight, equals(FontWeight.bold));

          // Should have consistent container styling
          final containerFinder = find.byType(Container);
          final Container containerWidget =
              tester.widget<Container>(containerFinder);
          final BoxDecoration decoration =
              containerWidget.decoration as BoxDecoration;
          expect(decoration.color, equals(const Color(0xFFF9FAFB)));
        }
      });
    });

    group('Accessibility Tests', () {
      testWidgets('should provide accessible content',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 12));

        // Should have readable text content
        expect(find.text('You have '), findsOneWidget);
        expect(find.text('12'), findsOneWidget);
        expect(find.text(' news leads'), findsOneWidget);

        // Should have semantic icon
        expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);

        // Should be tappable
        expect(find.byType(GestureDetector), findsOneWidget);
      });

      testWidgets('should maintain text contrast for readability',
          (WidgetTester tester) async {
        await tester.pumpWidget(createNotificationBadgeWidget(leadCount: 7));

        // Lead count should be green (high contrast)
        final leadCountFinder = find.text('7');
        final Text leadCountWidget = tester.widget<Text>(leadCountFinder);
        expect(leadCountWidget.style?.color, equals(const Color(0xFF10B981)));

        // Regular text should be dark gray (good contrast)
        final prefixFinder = find.text('You have ');
        final Text prefixWidget = tester.widget<Text>(prefixFinder);
        expect(prefixWidget.style?.color, equals(const Color(0xFF374151)));
      });
    });
  });
}
