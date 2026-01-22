import 'order.dart';
import 'metric.dart';
import 'sales_data.dart';
import 'country_sales.dart';

class DashboardData {
  final List<Order> recentOrders;
  final List<Metric> metrics;
  final List<SalesData> salesHistory;
  final List<CountrySales> countrySales;
  final DateTime lastUpdated;

  const DashboardData({
    required this.recentOrders,
    required this.metrics,
    required this.salesHistory,
    required this.countrySales,
    required this.lastUpdated,
  });

  DashboardData copyWith({
    List<Order>? recentOrders,
    List<Metric>? metrics,
    List<SalesData>? salesHistory,
    List<CountrySales>? countrySales,
    DateTime? lastUpdated,
  }) {
    return DashboardData(
      recentOrders: recentOrders ?? this.recentOrders,
      metrics: metrics ?? this.metrics,
      salesHistory: salesHistory ?? this.salesHistory,
      countrySales: countrySales ?? this.countrySales,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  // Computed properties
  double get totalRevenue {
    return salesHistory.fold(0.0, (sum, data) => sum + data.revenueAmount);
  }

  double get totalSales {
    return salesHistory.fold(0.0, (sum, data) => sum + data.salesAmount);
  }

  int get totalCustomers {
    final customersMetric = metrics
        .where((metric) => metric.type == MetricType.customers)
        .firstOrNull;
    return customersMetric?.numericValue?.toInt() ?? 0;
  }

  int get totalProducts {
    final productsMetric = metrics
        .where((metric) => metric.type == MetricType.products)
        .firstOrNull;
    return productsMetric?.numericValue?.toInt() ?? 0;
  }

  CountrySales? get topPerformingCountry {
    if (countrySales.isEmpty) return null;
    return countrySales.reduce((current, next) =>
        current.salesAmount > next.salesAmount ? current : next);
  }

  double get averageOrderValue {
    if (recentOrders.isEmpty) return 0;
    final totalAmount =
        recentOrders.fold(0.0, (sum, order) => sum + order.amount);
    return totalAmount / recentOrders.length;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DashboardData &&
        other.recentOrders.toString() == recentOrders.toString() &&
        other.metrics.toString() == metrics.toString() &&
        other.salesHistory.toString() == salesHistory.toString() &&
        other.countrySales.toString() == countrySales.toString() &&
        other.lastUpdated == lastUpdated;
  }

  @override
  int get hashCode {
    return Object.hash(
      recentOrders,
      metrics,
      salesHistory,
      countrySales,
      lastUpdated,
    );
  }

  @override
  String toString() {
    return 'DashboardData(recentOrders: ${recentOrders.length} items, metrics: ${metrics.length} items, salesHistory: ${salesHistory.length} items, countrySales: ${countrySales.length} items, lastUpdated: $lastUpdated)';
  }
}

// Extension to add null-safety helper
extension ListExtension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
