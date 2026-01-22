import '../entity/country_sales.dart';
import '../repository/country_sales_repository.dart';
import '../shared/chart_types.dart';

class GetCountrySalesUseCase {
  final CountrySalesRepository _countrySalesRepository;

  const GetCountrySalesUseCase(this._countrySalesRepository);

  /// Gets country sales data for bar chart with period filtering
  Future<CountrySalesChartData> getCountrySalesChartData({
    required ChartPeriodFilter period,
    int? limit,
  }) async {
    try {
      List<CountrySales> countrySales;

      switch (period) {
        case ChartPeriodFilter.today:
          countrySales =
              await _countrySalesRepository.getCountrySalesToday(limit: limit);
          break;
        case ChartPeriodFilter.last7Days:
          countrySales = await _countrySalesRepository.getCountrySalesLast7Days(
              limit: limit);
          break;
        case ChartPeriodFilter.last15Days:
          countrySales = await _countrySalesRepository
              .getCountrySalesLast15Days(limit: limit);
          break;
        case ChartPeriodFilter.last30Days:
          countrySales = await _countrySalesRepository
              .getCountrySalesLast30Days(limit: limit);
          break;
      }

      return _createCountrySalesChartData(countrySales, period);
    } catch (e) {
      throw CountrySalesException(
          'Failed to load country sales chart data: ${e.toString()}');
    }
  }

  /// Gets country sales data for custom date range
  Future<CountrySalesChartData> getCountrySalesChartDataForRange({
    required DateTime startDate,
    required DateTime endDate,
    int? limit,
  }) async {
    try {
      final countrySales = await _countrySalesRepository.getAllCountrySales(
        startDate: startDate,
        endDate: endDate,
      );

      // Apply limit if specified
      final limitedData = limit != null && countrySales.length > limit
          ? countrySales.take(limit).toList()
          : countrySales;

      return _createCountrySalesChartData(limitedData, ChartPeriodFilter.today);
    } catch (e) {
      throw CountrySalesException(
          'Failed to load country sales for range: ${e.toString()}');
    }
  }

  /// Gets top performing countries
  Future<List<CountrySales>> getTopCountries({
    int limit = 10,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      return await _countrySalesRepository.getTopCountriesBySales(
        limit: limit,
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      throw CountrySalesException(
          'Failed to load top countries: ${e.toString()}');
    }
  }

  /// Gets countries with highest growth rates
  Future<List<CountrySales>> getHighestGrowthCountries({
    int limit = 5,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      return await _countrySalesRepository.getCountriesWithHighestGrowth(
        limit: limit,
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      throw CountrySalesException(
          'Failed to load highest growth countries: ${e.toString()}');
    }
  }

  /// Gets country sales analytics
  Future<CountrySalesAnalytics> getCountrySalesAnalytics() async {
    try {
      final allCountries = await _countrySalesRepository.getAllCountrySales();
      final totalGlobalSales =
          await _countrySalesRepository.getTotalGlobalSales();
      final topCountries =
          await _countrySalesRepository.getTopCountriesBySales(limit: 5);

      return CountrySalesAnalytics(
        totalCountries: allCountries.length,
        totalGlobalSales: totalGlobalSales,
        topPerformingCountry:
            topCountries.isNotEmpty ? topCountries.first : null,
        averageSalesPerCountry: allCountries.isNotEmpty
            ? totalGlobalSales / allCountries.length
            : 0,
        countriesWithGrowth: allCountries
            .where((c) => c.growthRate != null && c.growthRate! > 0)
            .length,
      );
    } catch (e) {
      throw CountrySalesException(
          'Failed to load country sales analytics: ${e.toString()}');
    }
  }

  /// Gets specific country sales data
  Future<CountrySales?> getCountrySales({
    required String countryCode,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      return await _countrySalesRepository.getCountrySales(
        countryCode: countryCode,
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      throw CountrySalesException(
          'Failed to load country sales: ${e.toString()}');
    }
  }

  /// Gets country sales summary for period
  Future<Map<String, double>> getCountrySalesSummary(int days) async {
    try {
      return await _countrySalesRepository.getCountrySalesSummaryByPeriod(days);
    } catch (e) {
      throw CountrySalesException(
          'Failed to load country sales summary: ${e.toString()}');
    }
  }

  CountrySalesChartData _createCountrySalesChartData(
      List<CountrySales> countrySales, ChartPeriodFilter period) {
    if (countrySales.isEmpty) {
      return CountrySalesChartData(
        countrySales: [],
        maxSales: 0,
        period: period,
        totalSales: 0,
        totalOrders: 0,
      );
    }

    final maxSales =
        countrySales.map((c) => c.salesAmount).reduce((a, b) => a > b ? a : b);
    final totalSales =
        countrySales.fold(0.0, (sum, country) => sum + country.salesAmount);
    final totalOrders =
        countrySales.fold(0, (sum, country) => sum + country.totalOrders);

    return CountrySalesChartData(
      countrySales: countrySales,
      maxSales: maxSales,
      period: period,
      totalSales: totalSales,
      totalOrders: totalOrders,
    );
  }
}

class CountrySalesChartData {
  final List<CountrySales> countrySales;
  final double maxSales;
  final ChartPeriodFilter period;
  final double totalSales;
  final int totalOrders;

  const CountrySalesChartData({
    required this.countrySales,
    required this.maxSales,
    required this.period,
    required this.totalSales,
    required this.totalOrders,
  });

  bool get hasData => countrySales.isNotEmpty;
  double get averageSalesPerCountry =>
      hasData ? totalSales / countrySales.length : 0;
  double get averageOrdersPerCountry =>
      hasData ? totalOrders / countrySales.length : 0;
  CountrySales? get topPerformingCountry => hasData ? countrySales.first : null;
}

class CountrySalesAnalytics {
  final int totalCountries;
  final double totalGlobalSales;
  final CountrySales? topPerformingCountry;
  final double averageSalesPerCountry;
  final int countriesWithGrowth;

  const CountrySalesAnalytics({
    required this.totalCountries,
    required this.totalGlobalSales,
    this.topPerformingCountry,
    required this.averageSalesPerCountry,
    required this.countriesWithGrowth,
  });

  double get growthCountriesPercentage =>
      totalCountries > 0 ? (countriesWithGrowth / totalCountries) * 100 : 0;
}

class CountrySalesException implements Exception {
  final String message;
  const CountrySalesException(this.message);

  @override
  String toString() => 'CountrySalesException: $message';
}
