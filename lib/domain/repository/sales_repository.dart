import '../entity/sales_data.dart';

abstract class SalesRepository {
  /// Fetches sales data for a specific period type
  Future<List<SalesData>> getSalesDataByPeriod({
    required PeriodType periodType,
    int? limit,
  });

  /// Fetches sales data for the last N periods
  Future<List<SalesData>> getRecentSalesData({
    required PeriodType periodType,
    int periods = 12,
  });

  /// Fetches sales data within a date range
  Future<List<SalesData>> getSalesDataByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    required PeriodType periodType,
  });

  /// Fetches current period sales data
  Future<SalesData?> getCurrentPeriodSales(PeriodType periodType);

  /// Fetches previous period sales data for comparison
  Future<SalesData?> getPreviousPeriodSales(PeriodType periodType);

  /// Gets total sales for all time
  Future<double> getTotalSales();

  /// Gets total revenue for all time
  Future<double> getTotalRevenue();

  /// Gets sales growth rate between periods
  Future<double> getSalesGrowthRate({
    required PeriodType periodType,
    required DateTime currentPeriodStart,
    required DateTime previousPeriodStart,
  });

  // Chart-specific filtering functions
  /// Fetches sales data for today (for line chart)
  Future<List<SalesData>> getSalesDataToday();

  /// Fetches sales data for last 7 days (for line chart)
  Future<List<SalesData>> getSalesDataLast7Days();

  /// Fetches sales data for last 15 days (for line chart)
  Future<List<SalesData>> getSalesDataLast15Days();

  /// Fetches sales data for last 30 days (for line chart)
  Future<List<SalesData>> getSalesDataLast30Days();

  /// Fetches sales data for custom day range (for line chart)
  Future<List<SalesData>> getSalesDataLastNDays(int days);

  /// Fetches aggregated sales data for period comparison
  Future<Map<String, double>> getSalesComparisonByPeriod({
    required int days,
    bool includeRevenue = true,
  });
}
