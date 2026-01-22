import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/dashboard/dashboard_providers.dart';
import '../../../domain/entity/entities.dart' as domain;

enum MetricType {
  totalSales,
  totalCustomers,
  totalProducts,
  totalRevenue,
}

class RiverpodMetricWidget extends ConsumerWidget {
  final Color iconColor;
  final IconData icon;
  final MetricType metricType;
  final String label;

  const RiverpodMetricWidget({
    super.key,
    required this.iconColor,
    required this.icon,
    required this.metricType,
    required this.label,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricsAsync = ref.watch(dashboardMetricsProvider);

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
                  metricsAsync.when(
                    data: (metrics) => Text(
                      _getMetricValue(metrics),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    loading: () => const SizedBox(
                      height: 24,
                      child: Center(
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ),
                    error: (error, stack) => const Text(
                      'Error',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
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

  String _getMetricValue(List<dynamic> metrics) {
    try {
      // Convert to proper Metric objects first
      final metricList = metrics.cast<domain.Metric>();

      switch (metricType) {
        case MetricType.totalSales:
          try {
            final salesMetric = metricList.firstWhere((metric) =>
                metric.type.name.toLowerCase() == 'sales' ||
                metric.label.toLowerCase().contains('sales'));
            return _formatNumber(salesMetric.numericValue ?? 0);
          } catch (_) {
            return '0';
          }

        case MetricType.totalCustomers:
          try {
            final customerMetric = metricList.firstWhere((metric) =>
                metric.type.name.toLowerCase() == 'customers' ||
                metric.label.toLowerCase().contains('customer'));
            return _formatNumber(customerMetric.numericValue ?? 0);
          } catch (_) {
            return '0';
          }

        case MetricType.totalProducts:
          try {
            final productMetric = metricList.firstWhere((metric) =>
                metric.type.name.toLowerCase() == 'products' ||
                metric.label.toLowerCase().contains('product'));
            return _formatNumber(productMetric.numericValue ?? 0);
          } catch (_) {
            return '0';
          }

        case MetricType.totalRevenue:
          try {
            final revenueMetric = metricList.firstWhere((metric) =>
                metric.type.name.toLowerCase() == 'revenue' ||
                metric.label.toLowerCase().contains('revenue'));
            return _formatCurrency(revenueMetric.numericValue ?? 0);
          } catch (_) {
            return '\$0';
          }
      }
    } catch (e) {
      return 'Error: $e';
    }
  }

  String _formatNumber(double value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    }
    return value.toStringAsFixed(0);
  }

  String _formatCurrency(double value) {
    if (value >= 1000000) {
      return '\$${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '\$${(value / 1000).toStringAsFixed(1)}K';
    }
    return '\$${value.toStringAsFixed(0)}';
  }
}
