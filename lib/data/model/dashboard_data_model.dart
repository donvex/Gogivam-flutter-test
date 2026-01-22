import '../../domain/entity/dashboard_data.dart';
import 'order_model.dart';
import 'metric_model.dart';
import 'sales_data_model.dart';
import 'country_sales_model.dart';

class DashboardDataModel {
  final List<OrderModel> orders;
  final List<MetricModel> metrics;
  final List<SalesDataModel> salesData;
  final List<CountrySalesModel> countrySales;
  final String lastUpdated;

  const DashboardDataModel({
    required this.orders,
    required this.metrics,
    required this.salesData,
    required this.countrySales,
    required this.lastUpdated,
  });

  factory DashboardDataModel.fromJson(Map<String, dynamic> json) {
    return DashboardDataModel(
      orders: (json['orders'] as List<dynamic>?)
              ?.map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      metrics: (json['metrics'] as List<dynamic>?)
              ?.map((e) => MetricModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      salesData: (json['salesData'] as List<dynamic>?)
              ?.map((e) => SalesDataModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      countrySales: (json['countrySales'] as List<dynamic>?)
              ?.map(
                  (e) => CountrySalesModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      lastUpdated:
          json['lastUpdated'] as String? ?? DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orders': orders.map((order) => order.toJson()).toList(),
      'metrics': metrics.map((metric) => metric.toJson()).toList(),
      'salesData': salesData.map((data) => data.toJson()).toList(),
      'countrySales': countrySales.map((country) => country.toJson()).toList(),
      'lastUpdated': lastUpdated,
    };
  }

  DashboardData toDomain() {
    return DashboardData(
      recentOrders: orders.map((order) => order.toDomain()).toList(),
      metrics: metrics.map((metric) => metric.toDomain()).toList(),
      salesHistory: salesData.map((data) => data.toDomain()).toList(),
      countrySales: countrySales.map((country) => country.toDomain()).toList(),
      lastUpdated: DateTime.parse(lastUpdated),
    );
  }

  static DashboardDataModel fromDomain(DashboardData dashboardData) {
    return DashboardDataModel(
      orders: dashboardData.recentOrders
          .map((order) => OrderModel.fromDomain(order))
          .toList(),
      metrics: dashboardData.metrics
          .map((metric) => MetricModel.fromDomain(metric))
          .toList(),
      salesData: dashboardData.salesHistory
          .map((data) => SalesDataModel.fromDomain(data))
          .toList(),
      countrySales: dashboardData.countrySales
          .map((country) => CountrySalesModel.fromDomain(country))
          .toList(),
      lastUpdated: dashboardData.lastUpdated.toIso8601String(),
    );
  }

  // Factory constructor for creating from separate JSON sources
  factory DashboardDataModel.fromSeparateJsonSources({
    required List<Map<String, dynamic>> ordersJson,
    required List<Map<String, dynamic>> metricsJson,
    required List<Map<String, dynamic>> salesDataJson,
    required List<Map<String, dynamic>> countrySalesJson,
  }) {
    return DashboardDataModel(
      orders: ordersJson.map((json) => OrderModel.fromJson(json)).toList(),
      metrics: metricsJson.map((json) => MetricModel.fromJson(json)).toList(),
      salesData:
          salesDataJson.map((json) => SalesDataModel.fromJson(json)).toList(),
      countrySales: countrySalesJson
          .map((json) => CountrySalesModel.fromJson(json))
          .toList(),
      lastUpdated: DateTime.now().toIso8601String(),
    );
  }
}
