import 'package:flutter/material.dart';
import '../layout/layout.dart';
import 'widgets/metric-layout.dart';
import 'widgets/line-chart.dart';
import 'widgets/bar-chart.dart';
import 'component/order-table.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 24),
            // Responsive metrics layout
            LayoutBuilder(
              builder: (context, constraints) {
                final isWeb = constraints.maxWidth > 800;

                const metrics = [
                  MetricWidget(
                    iconColor: Colors.red,
                    icon: Icons.trending_up,
                    value: '250K',
                    label: 'Sales',
                  ),
                  MetricWidget(
                    iconColor: Colors.blue,
                    icon: Icons.people,
                    value: '24M',
                    label: 'Customers',
                  ),
                  MetricWidget(
                    iconColor: Colors.orange,
                    icon: Icons.inventory,
                    value: '15K',
                    label: 'Products',
                  ),
                  MetricWidget(
                    iconColor: Colors.green,
                    icon: Icons.attach_money,
                    value: '180M',
                    label: 'Revenue',
                  ),
                ];

                if (isWeb) {
                  // Web: Single row
                  return Row(
                    children: metrics
                        .map((metric) => Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: metric,
                              ),
                            ))
                        .toList(),
                  );
                } else {
                  // Mobile: Column
                  return Column(
                    children: metrics
                        .map((metric) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: metric,
                            ))
                        .toList(),
                  );
                }
              },
            ),
            const SizedBox(height: 32),
            // Charts Section
            LayoutBuilder(
              builder: (context, constraints) {
                final isWeb = constraints.maxWidth > 1200;

                if (isWeb) {
                  // Desktop: Side by side charts
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Expanded(
                          child: SalesRevenueLineChart(),
                        ),
                        const SizedBox(width: 24),
                        const Expanded(
                          child: SalesBarChart(),
                        ),
                      ],
                    ),
                  );
                } else {
                  // Mobile/Tablet: Stacked charts
                  return const Column(
                    children: [
                      SalesRevenueLineChart(),
                      SizedBox(height: 24),
                      SalesBarChart(),
                    ],
                  );
                }
              },
            ),
            const SizedBox(height: 32),
            // Order Table Section
            const OrderTable(),
          ],
        ),
      ),
    );
  }
}
