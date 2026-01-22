import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entity/entities.dart' as domain;
import '../../domain/shared/shared.dart';
import '../../domain/use-case/get_sales_data_use_case.dart' as sales_uc;
import '../../domain/use-case/get_country_sales_use_case.dart' as country_uc;
import '../use_case_providers.dart';

part 'dashboard_providers.g.dart';

// Dashboard Data Providers - These manage the state of dashboard data

@riverpod
class DashboardDataProvider extends _$DashboardDataProvider {
  @override
  FutureOr<domain.DashboardData> build() async {
    // Get the use case
    final useCase = ref.read(getDashboardDataUseCaseProvider);

    // Fetch dashboard data
    return await useCase.execute();
  }

  /// Refresh dashboard data
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final useCase = ref.read(getDashboardDataUseCaseProvider);
      final newData = await useCase.refresh();
      state = AsyncValue.data(newData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  /// Get dashboard data for specific period
  Future<void> loadForPeriod({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    state = const AsyncValue.loading();
    try {
      final useCase = ref.read(getDashboardDataUseCaseProvider);
      final newData = await useCase.executeForPeriod(
        startDate: startDate,
        endDate: endDate,
      );
      state = AsyncValue.data(newData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

@riverpod
class RecentOrders extends _$RecentOrders {
  @override
  FutureOr<List<domain.Order>> build({int limit = 10}) async {
    final useCase = ref.read(getOrdersUseCaseProvider);
    return await useCase.getRecentOrders(limit: limit);
  }

  /// Refresh recent orders
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final useCase = ref.read(getOrdersUseCaseProvider);
      final orders = await useCase.getRecentOrders(limit: 10);
      state = AsyncValue.data(orders);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

@riverpod
class DashboardMetrics extends _$DashboardMetrics {
  @override
  FutureOr<List<domain.Metric>> build() async {
    final useCase = ref.read(getMetricsUseCaseProvider);
    return await useCase.getDashboardMetrics();
  }

  /// Refresh metrics
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final useCase = ref.read(getMetricsUseCaseProvider);
      final metrics = await useCase.refreshMetrics();
      state = AsyncValue.data(metrics);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

@riverpod
class SalesChartDataProvider extends _$SalesChartDataProvider {
  @override
  FutureOr<sales_uc.SalesChartData> build({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
  }) async {
    final useCase = ref.read(getSalesDataUseCaseProvider);
    return await useCase.getSalesChartData(period: period);
  }

  /// Update chart period
  Future<void> updatePeriod(ChartPeriodFilter newPeriod) async {
    state = const AsyncValue.loading();
    try {
      final useCase = ref.read(getSalesDataUseCaseProvider);
      final chartData = await useCase.getSalesChartData(period: newPeriod);
      state = AsyncValue.data(chartData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

@riverpod
class CountrySalesChartDataProvider extends _$CountrySalesChartDataProvider {
  @override
  FutureOr<country_uc.CountrySalesChartData> build({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
    int? limit = 10,
  }) async {
    final useCase = ref.read(getCountrySalesUseCaseProvider);
    return await useCase.getCountrySalesChartData(
      period: period,
      limit: limit,
    );
  }

  /// Update chart period
  Future<void> updatePeriod(ChartPeriodFilter newPeriod) async {
    state = const AsyncValue.loading();
    try {
      final useCase = ref.read(getCountrySalesUseCaseProvider);
      final chartData = await useCase.getCountrySalesChartData(
        period: newPeriod,
        limit: 10,
      );
      state = AsyncValue.data(chartData);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
