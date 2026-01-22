import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../layout/layout.dart';
import 'widgets/riverpod_metric_layout.dart';
import 'widgets/riverpod_line_chart.dart';
import 'widgets/riverpod_bar_chart.dart';
import 'widgets/chart_period_filter_tags.dart';
import 'component/riverpod_order_table.dart';
import '../../providers/dashboard/dashboard_providers.dart';
import '../../providers/dashboard/chart_filter_provider.dart';

class RiverpodDashboardPage extends ConsumerWidget {
  const RiverpodDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppLayout(
      child: RefreshIndicator(
        onRefresh: () async {
          // Refresh all dashboard data
          await Future.wait([
            ref.refresh(dashboardMetricsProvider.future),
            ref.refresh(salesChartDataProvider(
              period: ref.read(chartFilterProvider),
            ).future),
            ref.refresh(countrySalesChartDataProvider(
              period: ref.read(chartFilterProvider),
            ).future),
            ref.refresh(recentOrdersProvider(limit: 10).future),
          ]);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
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
            // Responsive metrics layout with Riverpod
            LayoutBuilder(
              builder: (context, constraints) {
                final isWeb = constraints.maxWidth > 800;

                const metrics = [
                  RiverpodMetricWidget(
                    iconColor: Colors.red,
                    icon: Icons.trending_up,
                    metricType: MetricType.totalSales,
                    label: 'Total Sales',
                  ),
                  RiverpodMetricWidget(
                    iconColor: Colors.blue,
                    icon: Icons.people,
                    metricType: MetricType.totalCustomers,
                    label: 'Total Customers',
                  ),
                  RiverpodMetricWidget(
                    iconColor: Colors.orange,
                    icon: Icons.inventory,
                    metricType: MetricType.totalProducts,
                    label: 'Total Products',
                  ),
                  RiverpodMetricWidget(
                    iconColor: Colors.green,
                    icon: Icons.attach_money,
                    metricType: MetricType.totalRevenue,
                    label: 'Total Revenue',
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
            const SizedBox(height: 16),
            // Period Filter Tags
            const ChartPeriodFilterTags(),

            // Charts Section with Riverpod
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
                          child: RiverpodSalesRevenueLineChart(),
                        ),
                        const SizedBox(width: 24),
                        const Expanded(
                          child: RiverpodSalesBarChart(),
                        ),
                      ],
                    ),
                  );
                } else {
                  // Mobile/Tablet: Stacked charts
                  return const Column(
                    children: [
                      RiverpodSalesRevenueLineChart(),
                      SizedBox(height: 24),
                      RiverpodSalesBarChart(),
                    ],
                  );
                }
              },
            ),

            const SizedBox(height: 32),
            // Order Table Section with Riverpod
            const RiverpodOrderTable(),
            ],
          ),
        ),
      ),
    );
  }
}
