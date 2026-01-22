import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entity/entities.dart';
import '../../domain/shared/shared.dart';
import '../../providers/providers.dart';

/// Example widget showing how to consume dashboard data with Riverpod
class DashboardMetricsWidget extends ConsumerWidget {
  const DashboardMetricsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricsAsync = ref.watch(dashboardMetricsProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Dashboard Metrics',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () {
                    // Refresh metrics
                    ref.read(dashboardMetricsProvider.notifier).refresh();
                  },
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
            const SizedBox(height: 16),
            metricsAsync.when(
              data: (metrics) => _buildMetricsGrid(metrics),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Column(
                  children: [
                    Text('Error: $error'),
                    ElevatedButton(
                      onPressed: () {
                        ref.read(dashboardMetricsProvider.notifier).refresh();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsGrid(List<Metric> metrics) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: metrics.length,
      itemBuilder: (context, index) {
        final metric = metrics[index];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: metric.iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(metric.icon, color: metric.iconColor),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      metric.value,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      metric.label,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Example widget showing how to use chart data with period filtering
class SalesChartWidget extends ConsumerWidget {
  const SalesChartWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chartDataAsync = ref.watch(
        salesChartDataProviderProvider(period: ChartPeriodFilter.last30Days));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Sales Chart',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                _buildPeriodDropdown(ref),
              ],
            ),
            const SizedBox(height: 16),
            chartDataAsync.when(
              data: (chartData) => _buildChart(chartData),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Text('Error loading chart: $error'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodDropdown(WidgetRef ref) {
    return DropdownButton<ChartPeriodFilter>(
      value: ChartPeriodFilter.last30Days,
      onChanged: (period) {
        if (period != null) {
          ref
              .read(salesChartDataProviderProvider(period: period).notifier)
              .updatePeriod(period);
        }
      },
      items: ChartPeriodFilter.values.map((period) {
        return DropdownMenuItem(
          value: period,
          child: Text(period.displayName),
        );
      }).toList(),
    );
  }

  Widget _buildChart(dynamic chartData) {
    // This would integrate with your existing chart widgets
    return Container(
      height: 200,
      child: Center(
        child: Text(
            'Chart will be rendered here\nData points: ${chartData.salesData?.length ?? 0}'),
      ),
    );
  }
}
