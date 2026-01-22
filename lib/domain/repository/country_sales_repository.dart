import '../entity/country_sales.dart';

abstract class CountrySalesRepository {
  /// Fetches sales data for all countries
  Future<List<CountrySales>> getAllCountrySales({
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Fetches sales data for a specific country
  Future<CountrySales?> getCountrySales({
    required String countryCode,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Fetches top performing countries by sales
  Future<List<CountrySales>> getTopCountriesBySales({
    int limit = 10,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Fetches countries with highest growth rates
  Future<List<CountrySales>> getCountriesWithHighestGrowth({
    int limit = 5,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Gets total global sales
  Future<double> getTotalGlobalSales({
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Gets country sales for current period
  Future<List<CountrySales>> getCurrentPeriodCountrySales();

  /// Gets country sales comparison between periods
  Future<List<CountrySales>> getCountrySalesComparison({
    required DateTime currentPeriodStart,
    required DateTime currentPeriodEnd,
    required DateTime previousPeriodStart,
    required DateTime previousPeriodEnd,
  });

  // Chart-specific filtering functions
  /// Fetches country sales data for today (for bar chart)
  Future<List<CountrySales>> getCountrySalesToday({int? limit});

  /// Fetches country sales data for last 7 days (for bar chart)
  Future<List<CountrySales>> getCountrySalesLast7Days({int? limit});

  /// Fetches country sales data for last 15 days (for bar chart)
  Future<List<CountrySales>> getCountrySalesLast15Days({int? limit});

  /// Fetches country sales data for last 30 days (for bar chart)
  Future<List<CountrySales>> getCountrySalesLast30Days({int? limit});

  /// Fetches country sales data for custom day range (for bar chart)
  Future<List<CountrySales>> getCountrySalesLastNDays(int days, {int? limit});

  /// Gets top countries by sales for specific period
  Future<List<CountrySales>> getTopCountriesForPeriod({
    required int days,
    int limit = 10,
  });

  /// Gets country sales summary for period (total sales by country)
  Future<Map<String, double>> getCountrySalesSummaryByPeriod(int days);
}
