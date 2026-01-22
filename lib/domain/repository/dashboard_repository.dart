import '../entity/dashboard_data.dart';
import '../entity/order.dart';
import '../entity/metric.dart';
import '../entity/sales_data.dart';
import '../entity/country_sales.dart';

abstract class DashboardRepository {
  /// Fetches complete dashboard data in a single call
  Future<DashboardData> getDashboardData();

  /// Fetches dashboard data for a specific date range
  Future<DashboardData> getDashboardDataForPeriod({
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Refreshes all dashboard data
  Future<DashboardData> refreshDashboardData();

  /// Fetches dashboard summary metrics only
  Future<List<Metric>> getDashboardSummary();

  /// Fetches recent activity data for dashboard
  Future<Map<String, dynamic>> getRecentActivity({int limit = 5});

  /// Gets dashboard last updated timestamp
  Future<DateTime> getLastUpdatedTime();

  /// Checks if dashboard data needs refresh
  Future<bool> needsDataRefresh();

  /// Gets real-time dashboard updates (if available)
  Stream<DashboardData>? getDashboardUpdatesStream();
}
