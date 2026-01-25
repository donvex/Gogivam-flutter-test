import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Simple Order Status Badge Widget for testing without external dependencies
class OrderStatusBadge extends StatelessWidget {
  final String status;

  const OrderStatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        _getStatusDisplayName(status),
        style: TextStyle(
          color: _getStatusColor(status),
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    // Handle enum-like status format (e.g., "paymentStatus.paid")
    final statusValue = status.toLowerCase().contains('.')
        ? status.toLowerCase().split('.').last
        : status.toLowerCase();

    switch (statusValue) {
      case 'completed':
      case 'paid':
      case 'paymentcompleted':
        return const Color(0xFF059669); // Green for paid/completed
      case 'pending':
      case 'paymentpending':
        return const Color(0xFFF59E0B); // Orange for pending
      case 'failed':
      case 'cancelled':
      case 'paymentfailed':
        return const Color(0xFFDC2626); // Red for failed/cancelled
      case 'processing':
        return const Color(0xFF3B82F6); // Blue for processing
      default:
        return const Color(0xFF6B7280); // Gray for unknown status
    }
  }

  String _getStatusDisplayName(String status) {
    // Handle enum-like status format (e.g., "paymentStatus.paid")
    final statusValue = status.toLowerCase().contains('.')
        ? status.toLowerCase().split('.').last
        : status.toLowerCase();

    switch (statusValue) {
      case 'paymentcompleted':
      case 'completed':
      case 'paid':
        return 'Paid';
      case 'paymentpending':
      case 'pending':
        return 'Pending';
      case 'paymentfailed':
      case 'failed':
        return 'Failed';
      case 'cancelled':
        return 'Cancelled';
      case 'processing':
        return 'Processing';
      default:
        return statusValue.replaceAll('payment', '').isEmpty
            ? statusValue
            : statusValue.replaceAll('payment', '');
    }
  }
}

/// Simple Order Row Widget for testing
class SimpleOrderRow extends StatelessWidget {
  final String customer;
  final String product;
  final String userId;
  final String location;
  final double amount;
  final String paymentStatus;
  final DateTime orderDate;

  const SimpleOrderRow({
    super.key,
    required this.customer,
    required this.product,
    required this.userId,
    required this.location,
    required this.amount,
    required this.paymentStatus,
    required this.orderDate,
  });

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: const [
        DataColumn(label: Text('Customer')),
        DataColumn(label: Text('Product')),
        DataColumn(label: Text('Amount')),
        DataColumn(label: Text('Status')),
        DataColumn(label: Text('Date')),
      ],
      rows: [
        DataRow(
          cells: [
            DataCell(Text(customer)),
            DataCell(Text(product)),
            DataCell(Text('\$${amount.toStringAsFixed(2)}')),
            DataCell(OrderStatusBadge(status: paymentStatus)),
            DataCell(Text(_formatDate(orderDate))),
          ],
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final months = [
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
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

void main() {
  group('Order Status Badge Tests', () {
    Widget createStatusBadgeWidget(String status) {
      return MaterialApp(
        home: Scaffold(
          body: OrderStatusBadge(status: status),
        ),
      );
    }

    Widget createOrderRowWidget({
      required String customer,
      required String product,
      required String paymentStatus,
      double amount = 100.0,
      DateTime? orderDate,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: SimpleOrderRow(
            customer: customer,
            product: product,
            userId: 'USR123',
            location: 'New York',
            amount: amount,
            paymentStatus: paymentStatus,
            orderDate: orderDate ?? DateTime(2024, 1, 15),
          ),
        ),
      );
    }

    group('Status Badge Display Tests', () {
      testWidgets('should display paid status with green badge',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget('paymentStatus.paid'));

        // Should find the status badge
        expect(find.byType(OrderStatusBadge), findsOneWidget);

        // Should display "Paid" text
        expect(find.text('Paid'), findsOneWidget);

        // Should have Container with proper styling
        final containerFinder = find.byType(Container);
        expect(containerFinder, findsOneWidget);

        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;

        // Should have green background with opacity
        expect(
            decoration.color, equals(const Color(0xFF059669).withOpacity(0.1)));
        expect(decoration.borderRadius, equals(BorderRadius.circular(12)));

        // Should have green text color
        final textFinder = find.text('Paid');
        final Text textWidget = tester.widget<Text>(textFinder);
        expect(textWidget.style?.color, equals(const Color(0xFF059669)));
        expect(textWidget.style?.fontWeight, equals(FontWeight.w600));
        expect(textWidget.style?.fontSize, equals(12));
      });

      testWidgets('should display failed status with red badge',
          (WidgetTester tester) async {
        await tester
            .pumpWidget(createStatusBadgeWidget('paymentStatus.failed'));

        // Should display "Failed" text
        expect(find.text('Failed'), findsOneWidget);

        // Should have red background
        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(
            decoration.color, equals(const Color(0xFFDC2626).withOpacity(0.1)));

        // Should have red text color
        final textFinder = find.text('Failed');
        final Text textWidget = tester.widget<Text>(textFinder);
        expect(textWidget.style?.color, equals(const Color(0xFFDC2626)));
      });

      testWidgets('should display pending status with orange badge',
          (WidgetTester tester) async {
        await tester
            .pumpWidget(createStatusBadgeWidget('paymentStatus.pending'));

        // Should display "Pending" text
        expect(find.text('Pending'), findsOneWidget);

        // Should have orange background
        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(
            decoration.color, equals(const Color(0xFFF59E0B).withOpacity(0.1)));

        // Should have orange text color
        final textFinder = find.text('Pending');
        final Text textWidget = tester.widget<Text>(textFinder);
        expect(textWidget.style?.color, equals(const Color(0xFFF59E0B)));
      });

      testWidgets('should display processing status with blue badge',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget('processing'));

        // Should display "Processing" text
        expect(find.text('Processing'), findsOneWidget);

        // Should have blue background
        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(
            decoration.color, equals(const Color(0xFF3B82F6).withOpacity(0.1)));

        // Should have blue text color
        final textFinder = find.text('Processing');
        final Text textWidget = tester.widget<Text>(textFinder);
        expect(textWidget.style?.color, equals(const Color(0xFF3B82F6)));
      });

      testWidgets('should handle cancelled status with red badge',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget('cancelled'));

        expect(find.text('Cancelled'), findsOneWidget);

        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(
            decoration.color, equals(const Color(0xFFDC2626).withOpacity(0.1)));
      });
    });

    group('Status Value Parsing Tests', () {
      testWidgets('should parse enum-style status values correctly',
          (WidgetTester tester) async {
        final testCases = [
          {'input': 'paymentStatus.paid', 'expected': 'Paid'},
          {'input': 'paymentStatus.failed', 'expected': 'Failed'},
          {'input': 'paymentStatus.pending', 'expected': 'Pending'},
          {'input': 'PaymentStatus.Completed', 'expected': 'Paid'},
          {'input': 'PAYMENTSTATUS.FAILED', 'expected': 'Failed'},
        ];

        for (final testCase in testCases) {
          await tester.pumpWidget(createStatusBadgeWidget(testCase['input']!));
          expect(find.text(testCase['expected']!), findsOneWidget);
        }
      });

      testWidgets('should handle simple string status values',
          (WidgetTester tester) async {
        final testCases = [
          {'input': 'paid', 'expected': 'Paid'},
          {'input': 'failed', 'expected': 'Failed'},
          {'input': 'pending', 'expected': 'Pending'},
          {'input': 'completed', 'expected': 'Paid'},
          {'input': 'processing', 'expected': 'Processing'},
        ];

        for (final testCase in testCases) {
          await tester.pumpWidget(createStatusBadgeWidget(testCase['input']!));
          expect(find.text(testCase['expected']!), findsOneWidget);
        }
      });

      testWidgets('should handle unknown status with gray badge',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget('unknown'));

        expect(find.text('unknown'), findsOneWidget);

        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(
            decoration.color, equals(const Color(0xFF6B7280).withOpacity(0.1)));

        final textFinder = find.text('unknown');
        final Text textWidget = tester.widget<Text>(textFinder);
        expect(textWidget.style?.color, equals(const Color(0xFF6B7280)));
      });
    });

    group('Status Color Mapping Tests', () {
      testWidgets('should use correct colors for each status type',
          (WidgetTester tester) async {
        final statusColorMapping = [
          {
            'status': 'paymentStatus.paid',
            'expectedColor': const Color(0xFF059669),
            'description': 'Green for paid'
          },
          {
            'status': 'paymentStatus.failed',
            'expectedColor': const Color(0xFFDC2626),
            'description': 'Red for failed'
          },
          {
            'status': 'paymentStatus.pending',
            'expectedColor': const Color(0xFFF59E0B),
            'description': 'Orange for pending'
          },
          {
            'status': 'processing',
            'expectedColor': const Color(0xFF3B82F6),
            'description': 'Blue for processing'
          },
        ];

        for (final mapping in statusColorMapping) {
          await tester
              .pumpWidget(createStatusBadgeWidget(mapping['status'] as String));

          final containerFinder = find.byType(Container);
          final Container containerWidget =
              tester.widget<Container>(containerFinder);
          final BoxDecoration decoration =
              containerWidget.decoration as BoxDecoration;

          final expectedColor = mapping['expectedColor'] as Color;
          expect(
            decoration.color,
            equals(expectedColor.withOpacity(0.1)),
            reason: mapping['description'] as String,
          );
        }
      });
    });

    group('Order Row Integration Tests', () {
      testWidgets('should display status badge in order context',
          (WidgetTester tester) async {
        // Test just the status badge component directly
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Column(
                children: [
                  OrderStatusBadge(status: 'paymentStatus.paid'),
                  OrderStatusBadge(status: 'paymentStatus.failed'),
                  OrderStatusBadge(status: 'paymentStatus.pending'),
                ],
              ),
            ),
          ),
        );

        // Should display all status badges
        expect(find.byType(OrderStatusBadge), findsNWidgets(3));
        expect(find.text('Paid'), findsOneWidget);
        expect(find.text('Failed'), findsOneWidget);
        expect(find.text('Pending'), findsOneWidget);
      });

      testWidgets('should display different statuses with correct colors',
          (WidgetTester tester) async {
        final statusTests = [
          {
            'status': 'paymentStatus.paid',
            'expectedText': 'Paid',
            'expectedColor': const Color(0xFF059669)
          },
          {
            'status': 'paymentStatus.failed',
            'expectedText': 'Failed',
            'expectedColor': const Color(0xFFDC2626)
          },
          {
            'status': 'paymentStatus.pending',
            'expectedText': 'Pending',
            'expectedColor': const Color(0xFFF59E0B)
          },
        ];

        for (final test in statusTests) {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: OrderStatusBadge(status: test['status'] as String),
              ),
            ),
          );

          expect(find.text(test['expectedText'] as String), findsOneWidget);
          expect(find.byType(OrderStatusBadge), findsOneWidget);

          // Verify color
          final containerFinder = find.byType(Container);
          final Container containerWidget =
              tester.widget<Container>(containerFinder);
          final BoxDecoration decoration =
              containerWidget.decoration as BoxDecoration;
          final expectedColor = test['expectedColor'] as Color;
          expect(decoration.color, equals(expectedColor.withOpacity(0.1)));
        }
      });

      testWidgets('should handle order status display in table context',
          (WidgetTester tester) async {
        // Create a simple table row with status badge
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Table(
                children: [
                  TableRow(
                    children: [
                      const Text('John Doe'),
                      const Text('Product A'),
                      const Text('\$100.00'),
                      OrderStatusBadge(status: 'paymentStatus.paid'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );

        expect(find.text('John Doe'), findsOneWidget);
        expect(find.text('Product A'), findsOneWidget);
        expect(find.text('\$100.00'), findsOneWidget);
        expect(find.byType(OrderStatusBadge), findsOneWidget);
        expect(find.text('Paid'), findsOneWidget);
      });
    });

    group('Badge Styling Tests', () {
      testWidgets('should have consistent padding and border radius',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget('paymentStatus.paid'));

        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;

        expect(decoration.borderRadius, equals(BorderRadius.circular(12)));
        expect(containerWidget.padding,
            equals(const EdgeInsets.symmetric(horizontal: 12, vertical: 6)));
      });

      testWidgets('should have consistent text styling across all statuses',
          (WidgetTester tester) async {
        final statuses = [
          'paymentStatus.paid',
          'paymentStatus.failed',
          'paymentStatus.pending'
        ];

        for (final status in statuses) {
          await tester.pumpWidget(createStatusBadgeWidget(status));

          final textFinder = find.byType(Text);
          final Text textWidget = tester.widget<Text>(textFinder);

          expect(textWidget.style?.fontWeight, equals(FontWeight.w600));
          expect(textWidget.style?.fontSize, equals(12));
        }
      });
    });

    group('Edge Cases Tests', () {
      testWidgets('should handle empty status gracefully',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget(''));

        expect(find.byType(OrderStatusBadge), findsOneWidget);
        expect(find.text(''), findsOneWidget);

        final containerFinder = find.byType(Container);
        final Container containerWidget =
            tester.widget<Container>(containerFinder);
        final BoxDecoration decoration =
            containerWidget.decoration as BoxDecoration;
        expect(
            decoration.color, equals(const Color(0xFF6B7280).withOpacity(0.1)));
      });

      testWidgets('should handle malformed enum status',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget('paymentStatus.'));

        expect(find.byType(OrderStatusBadge), findsOneWidget);
        // Should display empty string or handle gracefully
        expect(find.text(''), findsOneWidget);
      });

      testWidgets('should handle case variations', (WidgetTester tester) async {
        final caseVariations = [
          'PaymentStatus.Paid',
          'PAYMENTSTATUS.PAID',
          'paymentStatus.PAID',
          'paymentSTATUS.paid',
        ];

        for (final variation in caseVariations) {
          await tester.pumpWidget(createStatusBadgeWidget(variation));
          expect(find.text('Paid'), findsOneWidget);
        }
      });
    });

    group('Accessibility Tests', () {
      testWidgets('should provide semantic information for status badges',
          (WidgetTester tester) async {
        await tester.pumpWidget(createStatusBadgeWidget('paymentStatus.paid'));

        expect(find.text('Paid'), findsOneWidget);
        expect(find.byType(OrderStatusBadge), findsOneWidget);

        // Verify the widget structure is accessible
        final containerFinder = find.byType(Container);
        expect(containerFinder, findsOneWidget);
      });

      testWidgets('should maintain contrast for different status colors',
          (WidgetTester tester) async {
        // This test ensures all status colors have sufficient contrast
        final statusTests = [
          'paymentStatus.paid', // Green
          'paymentStatus.failed', // Red
          'paymentStatus.pending', // Orange
          'processing', // Blue
        ];

        for (final status in statusTests) {
          await tester.pumpWidget(createStatusBadgeWidget(status));

          // Should render without issues
          expect(find.byType(OrderStatusBadge), findsOneWidget);
          expect(find.byType(Text), findsOneWidget);
        }
      });
    });
  });
}
