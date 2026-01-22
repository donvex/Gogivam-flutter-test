import '../../domain/entity/dashboard_data.dart';
import '../../domain/entity/metric.dart';
import '../../domain/entity/sales_data.dart';
import '../../domain/entity/order.dart';
import '../../domain/entity/country_sales.dart';
import '../../domain/repository/dashboard_repository.dart';
import 'order_repository_impl.dart';
import 'metric_repository_impl.dart';
import 'sales_repository_impl.dart';
import 'country_sales_repository_impl.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final OrderRepositoryImpl _orderRepository;
  final MetricRepositoryImpl _metricRepository;
  final SalesRepositoryImpl _salesRepository;
  final CountrySalesRepositoryImpl _countrySalesRepository;

  DashboardRepositoryImpl({
    required OrderRepositoryImpl orderRepository,
    required MetricRepositoryImpl metricRepository,
    required SalesRepositoryImpl salesRepository,
    required CountrySalesRepositoryImpl countrySalesRepository,
  })  : _orderRepository = orderRepository,
        _metricRepository = metricRepository,
        _salesRepository = salesRepository,
        _countrySalesRepository = countrySalesRepository;

  @override
  Future<DashboardData> getDashboardData() async {
    try {
      // Fetch data from all repositories in parallel
      final results = await Future.wait([
        _orderRepository.getRecentOrders(limit: 10),
        _metricRepository.getDashboardMetrics(),
        _salesRepository.getRecentSalesData(
          periodType: PeriodType.monthly,
          periods: 12,
        ),
        _countrySalesRepository.getAllCountrySales(),
      ]);

      return DashboardData(
        recentOrders: results[0] as List<Order>,
        metrics: results[1] as List<Metric>,
        salesHistory: results[2] as List<SalesData>,
        countrySales: results[3] as List<CountrySales>,
        lastUpdated: DateTime.now(),
      );
    } catch (e) {
      throw Exception('Failed to fetch dashboard data: $e');
    }
  }

  @override
  Future<DashboardData> getDashboardDataForPeriod({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      // Fetch data for specific period from all repositories in parallel
      final results = await Future.wait([
        _orderRepository.getOrdersByDateRange(
          startDate: startDate,
          endDate: endDate,
        ),
        _metricRepository.getDashboardMetrics(),
        _salesRepository.getSalesDataByDateRange(
          startDate: startDate,
          endDate: endDate,
          periodType: PeriodType.daily,
        ),
        _countrySalesRepository.getAllCountrySales(
          startDate: startDate,
          endDate: endDate,
        ),
      ]);

      return DashboardData(
        recentOrders: results[0] as List<Order>,
        metrics: results[1] as List<Metric>,
        salesHistory: results[2] as List<SalesData>,
        countrySales: results[3] as List<CountrySales>,
        lastUpdated: DateTime.now(),
      );
    } catch (e) {
      throw Exception('Failed to fetch dashboard data for period: $e');
    }
  }

  @override
  Future<DashboardData> refreshDashboardData() async {
    // Clear all caches to force fresh data
    await _metricRepository.refreshAllMetrics();

    return await getDashboardData();
  }

  @override
  Future<List<Metric>> getDashboardSummary() async {
    return await _metricRepository.getDashboardMetrics();
  }

  @override
  Future<Map<String, dynamic>> getRecentActivity({int limit = 5}) async {
    try {
      final recentOrders = await _orderRepository.getRecentOrders(limit: limit);
      final totalRevenue = await _orderRepository.getTotalRevenue();
      final totalCustomers = await _orderRepository.getTotalOrdersCount();

      return {
        'recentOrders': recentOrders,
        'totalRevenue': totalRevenue,
        'totalCustomers': totalCustomers,
        'lastUpdated': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      throw Exception('Failed to fetch recent activity: $e');
    }
  }

  @override
  Future<DateTime> getLastUpdatedTime() async {
    // In a real implementation, this would come from metadata
    // For now, return current time minus a small offset
    return DateTime.now().subtract(Duration(minutes: 5));
  }

  @override
  Future<bool> needsDataRefresh() async {
    final lastUpdated = await getLastUpdatedTime();
    final now = DateTime.now();
    const refreshThreshold = Duration(minutes: 15);

    return now.difference(lastUpdated) > refreshThreshold;
  }

  /// Helper method to get dashboard statistics
  Future<Map<String, dynamic>> getDashboardStatistics() async {
    try {
      final results = await Future.wait([
        _orderRepository.getTotalRevenue(),
        _orderRepository.getTotalOrdersCount(),
        _salesRepository.getTotalSales(),
        _countrySalesRepository.getTotalGlobalSales(),
      ]);

      return {
        'totalRevenue': results[0],
        'totalOrders': results[1],
        'totalSales': results[2],
        'globalSales': results[3],
        'lastCalculated': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      throw Exception('Failed to calculate dashboard statistics: $e');
    }
  }

  /// Helper method to get performance overview
  Future<Map<String, dynamic>> getPerformanceOverview() async {
    try {
      final currentMonthSales =
          await _salesRepository.getCurrentPeriodSales(PeriodType.monthly);
      final previousMonthSales =
          await _salesRepository.getPreviousPeriodSales(PeriodType.monthly);
      final topCountries =
          await _countrySalesRepository.getTopCountriesBySales(limit: 5);

      double growthRate = 0.0;
      if (currentMonthSales != null &&
          previousMonthSales != null &&
          previousMonthSales.salesAmount > 0) {
        growthRate =
            ((currentMonthSales.salesAmount - previousMonthSales.salesAmount) /
                    previousMonthSales.salesAmount) *
                100;
      }

      return {
        'currentMonthSales': currentMonthSales?.salesAmount ?? 0.0,
        'previousMonthSales': previousMonthSales?.salesAmount ?? 0.0,
        'growthRate': growthRate,
        'topCountries': topCountries
            .map((country) => {
                  'name': country.countryName,
                  'sales': country.salesAmount,
                })
            .toList(),
        'lastCalculated': DateTime.now().toIso8601String(),
      };
    } catch (e) {
      throw Exception('Failed to get performance overview: $e');
    }
  }

  @override
  Stream<DashboardData> getDashboardUpdatesStream() {
    // For mock implementation, return a stream that emits data every 30 seconds
    return Stream.periodic(Duration(seconds: 30), (_) async {
      return await getDashboardData();
    }).asyncMap((event) => event);
  }
}
