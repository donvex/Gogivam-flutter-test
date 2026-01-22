import '../entity/metric.dart';
import '../repository/metric_repository.dart';

class GetMetricsUseCase {
  final MetricRepository _metricRepository;

  const GetMetricsUseCase(this._metricRepository);

  /// Gets all dashboard metrics
  Future<List<Metric>> getDashboardMetrics() async {
    try {
      return await _metricRepository.getDashboardMetrics();
    } catch (e) {
      throw MetricsException(
          'Failed to load dashboard metrics: ${e.toString()}');
    }
  }

  /// Gets a specific metric by type
  Future<Metric?> getMetricByType(MetricType type) async {
    try {
      return await _metricRepository.getMetricByType(type);
    } catch (e) {
      throw MetricsException('Failed to load metric by type: ${e.toString()}');
    }
  }

  /// Gets categorized metrics
  Future<CategorizedMetrics> getCategorizedMetrics() async {
    try {
      final salesMetrics = await _metricRepository.getSalesMetrics();
      final customerMetrics = await _metricRepository.getCustomerMetrics();
      final productMetrics = await _metricRepository.getProductMetrics();

      return CategorizedMetrics(
        salesMetrics: salesMetrics,
        customerMetrics: customerMetrics,
        productMetrics: productMetrics,
      );
    } catch (e) {
      throw MetricsException(
          'Failed to load categorized metrics: ${e.toString()}');
    }
  }

  /// Refreshes all metrics
  Future<List<Metric>> refreshMetrics() async {
    try {
      return await _metricRepository.refreshAllMetrics();
    } catch (e) {
      throw MetricsException('Failed to refresh metrics: ${e.toString()}');
    }
  }

  /// Updates a specific metric
  Future<void> updateMetric({
    required String metricId,
    required String value,
    double? numericValue,
  }) async {
    try {
      await _metricRepository.updateMetric(metricId, value, numericValue);
    } catch (e) {
      throw MetricsException('Failed to update metric: ${e.toString()}');
    }
  }

  /// Gets key performance indicators
  Future<KPISummary> getKPISummary() async {
    try {
      final metrics = await _metricRepository.getDashboardMetrics();

      final salesMetric =
          metrics.where((m) => m.type == MetricType.sales).firstOrNull;
      final customersMetric =
          metrics.where((m) => m.type == MetricType.customers).firstOrNull;
      final revenueMetric =
          metrics.where((m) => m.type == MetricType.revenue).firstOrNull;
      final productsMetric =
          metrics.where((m) => m.type == MetricType.products).firstOrNull;

      return KPISummary(
        totalSales: salesMetric?.numericValue ?? 0,
        totalCustomers: customersMetric?.numericValue?.toInt() ?? 0,
        totalRevenue: revenueMetric?.numericValue ?? 0,
        totalProducts: productsMetric?.numericValue?.toInt() ?? 0,
        lastUpdated: DateTime.now(),
      );
    } catch (e) {
      throw MetricsException('Failed to load KPI summary: ${e.toString()}');
    }
  }
}

class CategorizedMetrics {
  final List<Metric> salesMetrics;
  final List<Metric> customerMetrics;
  final List<Metric> productMetrics;

  const CategorizedMetrics({
    required this.salesMetrics,
    required this.customerMetrics,
    required this.productMetrics,
  });

  List<Metric> get allMetrics =>
      [...salesMetrics, ...customerMetrics, ...productMetrics];
}

class KPISummary {
  final double totalSales;
  final int totalCustomers;
  final double totalRevenue;
  final int totalProducts;
  final DateTime lastUpdated;

  const KPISummary({
    required this.totalSales,
    required this.totalCustomers,
    required this.totalRevenue,
    required this.totalProducts,
    required this.lastUpdated,
  });

  double get averageRevenuePerCustomer =>
      totalCustomers > 0 ? totalRevenue / totalCustomers : 0;
  double get averageSalesPerProduct =>
      totalProducts > 0 ? totalSales / totalProducts : 0;
}

class MetricsException implements Exception {
  final String message;
  const MetricsException(this.message);

  @override
  String toString() => 'MetricsException: $message';
}

// Extension to add null-safety helper
extension ListExtension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
