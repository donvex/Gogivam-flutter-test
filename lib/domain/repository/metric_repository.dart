import '../entity/metric.dart';

abstract class MetricRepository {
  /// Fetches all dashboard metrics
  Future<List<Metric>> getDashboardMetrics();

  /// Fetches a specific metric by type
  Future<Metric?> getMetricByType(MetricType type);

  /// Fetches sales metrics (sales, revenue, etc.)
  Future<List<Metric>> getSalesMetrics();

  /// Fetches customer metrics (total customers, active customers, etc.)
  Future<List<Metric>> getCustomerMetrics();

  /// Fetches product metrics (total products, inventory, etc.)
  Future<List<Metric>> getProductMetrics();

  /// Updates a specific metric value
  Future<void> updateMetric(
      String metricId, String value, double? numericValue);

  /// Refreshes all metrics data
  Future<List<Metric>> refreshAllMetrics();
}
