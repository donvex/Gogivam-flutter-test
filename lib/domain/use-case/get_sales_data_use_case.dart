import '../entity/sales_data.dart';
import '../repository/sales_repository.dart';
import '../shared/chart_types.dart';

class GetSalesDataUseCase {
  final SalesRepository _salesRepository;

  const GetSalesDataUseCase(this._salesRepository);

  /// Gets sales data for line chart with period filtering
  Future<SalesChartData> getSalesChartData({
    required ChartPeriodFilter period,
  }) async {
    try {
      List<SalesData> salesData;

      switch (period) {
        case ChartPeriodFilter.last7Days:
          salesData = await _salesRepository.getSalesDataLast7Days();
          break;
        case ChartPeriodFilter.last15Days:
          salesData = await _salesRepository.getSalesDataLast15Days();
          break;
        case ChartPeriodFilter.last30Days:
          salesData = await _salesRepository.getSalesDataLast30Days();
          break;
        case ChartPeriodFilter.custom:
          throw SalesDataException(
              'Custom period requires date range parameters');
      }

      return _createSalesChartData(salesData, period);
    } catch (e) {
      throw SalesDataException(
          'Failed to load sales chart data: ${e.toString()}');
    }
  }

  /// Gets sales data for custom date range
  Future<SalesChartData> getSalesChartDataForRange({
    required DateTime startDate,
    required DateTime endDate,
    required PeriodType periodType,
  }) async {
    try {
      final salesData = await _salesRepository.getSalesDataByDateRange(
        startDate: startDate,
        endDate: endDate,
        periodType: periodType,
      );

      return _createSalesChartData(salesData, ChartPeriodFilter.custom);
    } catch (e) {
      throw SalesDataException(
          'Failed to load sales data for range: ${e.toString()}');
    }
  }

  /// Gets recent sales data for dashboard
  Future<List<SalesData>> getRecentSalesData({
    required PeriodType periodType,
    int periods = 12,
  }) async {
    try {
      return await _salesRepository.getRecentSalesData(
        periodType: periodType,
        periods: periods,
      );
    } catch (e) {
      throw SalesDataException(
          'Failed to load recent sales data: ${e.toString()}');
    }
  }

  /// Gets sales analytics summary
  Future<SalesAnalytics> getSalesAnalytics() async {
    try {
      final totalSales = await _salesRepository.getTotalSales();
      final totalRevenue = await _salesRepository.getTotalRevenue();
      final currentPeriodSales =
          await _salesRepository.getCurrentPeriodSales(PeriodType.monthly);
      final previousPeriodSales =
          await _salesRepository.getPreviousPeriodSales(PeriodType.monthly);

      double? growthRate;
      if (currentPeriodSales != null && previousPeriodSales != null) {
        growthRate = ((currentPeriodSales.salesAmount -
                    previousPeriodSales.salesAmount) /
                previousPeriodSales.salesAmount) *
            100;
      }

      return SalesAnalytics(
        totalSales: totalSales,
        totalRevenue: totalRevenue,
        currentPeriodSales: currentPeriodSales?.salesAmount ?? 0,
        previousPeriodSales: previousPeriodSales?.salesAmount ?? 0,
        growthRate: growthRate,
        profitMargin: totalRevenue > 0
            ? ((totalRevenue - totalSales) / totalRevenue) * 100
            : 0,
      );
    } catch (e) {
      throw SalesDataException(
          'Failed to load sales analytics: ${e.toString()}');
    }
  }

  /// Gets sales comparison data
  Future<Map<String, double>> getSalesComparison({
    required int days,
    bool includeRevenue = true,
  }) async {
    try {
      return await _salesRepository.getSalesComparisonByPeriod(
        days: days,
        includeRevenue: includeRevenue,
      );
    } catch (e) {
      throw SalesDataException(
          'Failed to load sales comparison: ${e.toString()}');
    }
  }

  SalesChartData _createSalesChartData(
      List<SalesData> salesData, ChartPeriodFilter period) {
    if (salesData.isEmpty) {
      return SalesChartData(
        salesData: [],
        maxSales: 0,
        maxRevenue: 0,
        period: period,
        totalSales: 0,
        totalRevenue: 0,
      );
    }

    final maxSales =
        salesData.map((d) => d.salesAmount).reduce((a, b) => a > b ? a : b);
    final maxRevenue =
        salesData.map((d) => d.revenueAmount).reduce((a, b) => a > b ? a : b);
    final totalSales =
        salesData.fold(0.0, (sum, data) => sum + data.salesAmount);
    final totalRevenue =
        salesData.fold(0.0, (sum, data) => sum + data.revenueAmount);

    return SalesChartData(
      salesData: salesData,
      maxSales: maxSales,
      maxRevenue: maxRevenue,
      period: period,
      totalSales: totalSales,
      totalRevenue: totalRevenue,
    );
  }
}

class SalesChartData {
  final List<SalesData> salesData;
  final double maxSales;
  final double maxRevenue;
  final ChartPeriodFilter period;
  final double totalSales;
  final double totalRevenue;

  const SalesChartData({
    required this.salesData,
    required this.maxSales,
    required this.maxRevenue,
    required this.period,
    required this.totalSales,
    required this.totalRevenue,
  });

  bool get hasData => salesData.isNotEmpty;
  double get averageSales => hasData ? totalSales / salesData.length : 0;
  double get averageRevenue => hasData ? totalRevenue / salesData.length : 0;
}

class SalesAnalytics {
  final double totalSales;
  final double totalRevenue;
  final double currentPeriodSales;
  final double previousPeriodSales;
  final double? growthRate;
  final double profitMargin;

  const SalesAnalytics({
    required this.totalSales,
    required this.totalRevenue,
    required this.currentPeriodSales,
    required this.previousPeriodSales,
    this.growthRate,
    required this.profitMargin,
  });

  bool get isGrowthPositive => growthRate != null && growthRate! > 0;
  bool get isGrowthNegative => growthRate != null && growthRate! < 0;
  String get growthRateFormatted =>
      growthRate != null ? '${growthRate!.toStringAsFixed(1)}%' : 'N/A';
}

class SalesDataException implements Exception {
  final String message;
  const SalesDataException(this.message);

  @override
  String toString() => 'SalesDataException: $message';
}
