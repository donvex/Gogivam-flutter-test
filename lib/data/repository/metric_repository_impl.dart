import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/entity/metric.dart';
import '../../domain/repository/metric_repository.dart';
import '../model/metric_model.dart';

class MetricRepositoryImpl implements MetricRepository {
  List<MetricModel>? _cachedMetrics;

  Future<List<MetricModel>> _loadMetrics() async {
    if (_cachedMetrics != null) return _cachedMetrics!;

    try {
      final String jsonString =
          await rootBundle.loadString('assets/mock_metrics.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> metricsJson = jsonData['metrics'] as List<dynamic>;

      _cachedMetrics = metricsJson
          .map((json) => MetricModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedMetrics!;
    } catch (e) {
      throw Exception('Failed to load metrics: $e');
    }
  }

  @override
  Future<List<Metric>> getDashboardMetrics() async {
    final metrics = await _loadMetrics();
    return metrics.map((model) => model.toDomain()).toList();
  }

  @override
  Future<Metric?> getMetricByType(MetricType type) async {
    final metrics = await _loadMetrics();
    try {
      final metricModel = metrics.firstWhere((model) =>
          model.type.toLowerCase() ==
          type.toString().split('.').last.toLowerCase());
      return metricModel.toDomain();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Metric>> getSalesMetrics() async {
    final metrics = await _loadMetrics();
    const salesTypes = ['sales', 'revenue', 'orders'];

    return metrics
        .where((model) => salesTypes.contains(model.type.toLowerCase()))
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Metric>> getCustomerMetrics() async {
    final metrics = await _loadMetrics();
    const customerTypes = ['customers'];

    return metrics
        .where((model) => customerTypes.contains(model.type.toLowerCase()))
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Metric>> getProductMetrics() async {
    final metrics = await _loadMetrics();
    const productTypes = ['products', 'inventory'];

    return metrics
        .where((model) => productTypes.contains(model.type.toLowerCase()))
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<void> updateMetric(
      String metricId, String value, double? numericValue) async {
    // In a real implementation, this would update the data source
    // For mock data, we'll update the cached metrics
    final metrics = await _loadMetrics();
    final index = metrics.indexWhere((model) => model.id == metricId);

    if (index != -1) {
      final updatedModel = MetricModel(
        id: metrics[index].id,
        label: metrics[index].label,
        value: value,
        icon: metrics[index].icon,
        iconColor: metrics[index].iconColor,
        type: metrics[index].type,
        lastUpdated: DateTime.now().toIso8601String(),
        numericValue: numericValue ?? metrics[index].numericValue,
        unit: metrics[index].unit,
      );

      metrics[index] = updatedModel;
    }
  }

  @override
  Future<List<Metric>> refreshAllMetrics() async {
    // Clear cache to force reload
    _cachedMetrics = null;
    return await getDashboardMetrics();
  }
}
