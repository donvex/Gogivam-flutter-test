import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:mobile_frontend_test_template_gogivan/domain/entity/metric.dart';
import 'package:mobile_frontend_test_template_gogivan/domain/repository/metric_repository.dart';
import 'package:mobile_frontend_test_template_gogivan/domain/use-case/get_metrics_use_case.dart';

// Generate mocks
@GenerateMocks([MetricRepository])
import 'kpi_utils_test.mocks.dart';

void main() {
  group('KPI Utils Tests - Total Sales Use Case', () {
    late MockMetricRepository mockMetricRepository;
    late GetMetricsUseCase getMetricsUseCase;

    setUp(() {
      mockMetricRepository = MockMetricRepository();
      getMetricsUseCase = GetMetricsUseCase(mockMetricRepository);
    });

    group('GetMetricsUseCase - Core Sales Functionality', () {
      test('should return dashboard metrics with total sales', () async {
        // Arrange
        final expectedMetrics = [
          Metric(
            id: '1',
            type: MetricType.sales,
            value: '150.0K',
            numericValue: 150000.0,
            label: 'Total Sales',
            icon: Icons.trending_up,
            iconColor: const Color(0xFF10B981),
            lastUpdated: DateTime(2024, 1, 15),
          ),
          Metric(
            id: '2',
            type: MetricType.customers,
            value: '1.3K',
            numericValue: 1300.0,
            label: 'Total Customers',
            icon: Icons.people,
            iconColor: const Color(0xFF3B82F6),
            lastUpdated: DateTime(2024, 1, 15),
          ),
        ];

        when(mockMetricRepository.getDashboardMetrics())
            .thenAnswer((_) async => expectedMetrics);

        // Act
        final result = await getMetricsUseCase.getDashboardMetrics();

        // Assert
        expect(result, expectedMetrics);
        expect(result.length, 2);

        final salesMetric =
            result.firstWhere((m) => m.type == MetricType.sales);
        expect(salesMetric.value, '150.0K');
        expect(salesMetric.numericValue, 150000.0);
        expect(salesMetric.label, 'Total Sales');
        expect(salesMetric.type, MetricType.sales);

        verify(mockMetricRepository.getDashboardMetrics()).called(1);
      });

      test('should return specific sales metric by type', () async {
        // Arrange
        final salesMetric = Metric(
          id: '1',
          type: MetricType.sales,
          value: '250.5K',
          numericValue: 250500.0,
          label: 'Total Sales',
          icon: Icons.trending_up,
          iconColor: const Color(0xFF10B981),
          lastUpdated: DateTime(2024, 1, 15),
        );

        when(mockMetricRepository.getMetricByType(MetricType.sales))
            .thenAnswer((_) async => salesMetric);

        // Act
        final result =
            await getMetricsUseCase.getMetricByType(MetricType.sales);

        // Assert
        expect(result, isNotNull);
        expect(result?.type, MetricType.sales);
        expect(result?.value, '250.5K');
        expect(result?.numericValue, 250500.0);
        expect(result?.label, 'Total Sales');

        verify(mockMetricRepository.getMetricByType(MetricType.sales))
            .called(1);
      });

      test('should handle null when sales metric not found', () async {
        // Arrange
        when(mockMetricRepository.getMetricByType(MetricType.sales))
            .thenAnswer((_) async => null);

        // Act
        final result =
            await getMetricsUseCase.getMetricByType(MetricType.sales);

        // Assert
        expect(result, isNull);
        verify(mockMetricRepository.getMetricByType(MetricType.sales))
            .called(1);
      });

      test('should handle empty metrics list', () async {
        // Arrange
        when(mockMetricRepository.getDashboardMetrics())
            .thenAnswer((_) async => []);

        // Act
        final result = await getMetricsUseCase.getDashboardMetrics();

        // Assert
        expect(result, isEmpty);
        verify(mockMetricRepository.getDashboardMetrics()).called(1);
      });

      test('should refresh metrics including sales data', () async {
        // Arrange
        final refreshedMetrics = [
          Metric(
            id: '1',
            type: MetricType.sales,
            value: '180.0K',
            numericValue: 180000.0,
            label: 'Total Sales',
            icon: Icons.trending_up,
            iconColor: const Color(0xFF10B981),
            lastUpdated: DateTime.now(),
          ),
        ];

        when(mockMetricRepository.refreshAllMetrics())
            .thenAnswer((_) async => refreshedMetrics);

        // Act
        final result = await getMetricsUseCase.refreshMetrics();

        // Assert
        expect(result, refreshedMetrics);
        expect(result.first.numericValue, 180000.0);
        expect(result.first.type, MetricType.sales);

        verify(mockMetricRepository.refreshAllMetrics()).called(1);
      });

      test('should calculate total sales amount from sales metrics', () async {
        // Arrange
        final salesMetrics = [
          Metric(
            id: '1',
            type: MetricType.sales,
            value: '100.0K',
            numericValue: 100000.0,
            label: 'Q1 Sales',
            icon: Icons.trending_up,
            iconColor: const Color(0xFF10B981),
            lastUpdated: DateTime(2024, 1, 15),
          ),
          Metric(
            id: '2',
            type: MetricType.sales,
            value: '75.0K',
            numericValue: 75000.0,
            label: 'Q2 Sales',
            icon: Icons.trending_up,
            iconColor: const Color(0xFF10B981),
            lastUpdated: DateTime(2024, 1, 15),
          ),
        ];

        when(mockMetricRepository.getSalesMetrics())
            .thenAnswer((_) async => salesMetrics);
        when(mockMetricRepository.getCustomerMetrics())
            .thenAnswer((_) async => <Metric>[]);
        when(mockMetricRepository.getProductMetrics())
            .thenAnswer((_) async => <Metric>[]);

        // Act
        final result = await getMetricsUseCase.getCategorizedMetrics();
        final totalSales = result.salesMetrics
            .fold(0.0, (sum, metric) => sum + (metric.numericValue ?? 0));

        // Assert
        expect(totalSales, 175000.0);
        expect(result.salesMetrics.length, 2);
        verify(mockMetricRepository.getSalesMetrics()).called(1);
      });

      test('should handle repository exception gracefully', () async {
        // Arrange
        const errorMessage = 'Network connection failed';
        when(mockMetricRepository.getDashboardMetrics())
            .thenThrow(Exception(errorMessage));

        // Act & Assert
        expect(
          () async => await getMetricsUseCase.getDashboardMetrics(),
          throwsA(isA<MetricsException>()),
        );

        verify(mockMetricRepository.getDashboardMetrics()).called(1);
      });

      test('should update sales metric successfully', () async {
        // Arrange
        const metricId = 'sales-1';
        const newValue = '190.0K';
        const numericValue = 190000.0;

        when(mockMetricRepository.updateMetric(
                metricId, newValue, numericValue))
            .thenAnswer((_) async {});

        // Act
        await getMetricsUseCase.updateMetric(
          metricId: metricId,
          value: newValue,
          numericValue: numericValue,
        );

        // Assert
        verify(mockMetricRepository.updateMetric(
                metricId, newValue, numericValue))
            .called(1);
      });
    });

  });
}
