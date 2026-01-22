import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/entity/sales_data.dart';
import '../../domain/repository/sales_repository.dart';
import '../model/sales_data_model.dart';

class SalesRepositoryImpl implements SalesRepository {
  List<SalesDataModel>? _cachedMonthlySales;
  List<SalesDataModel>? _cachedDailySales;

  Future<List<SalesDataModel>> _loadSalesData() async {
    if (_cachedMonthlySales != null && _cachedDailySales != null) {
      return [..._cachedMonthlySales!, ..._cachedDailySales!];
    }

    try {
      final String jsonString =
          await rootBundle.loadString('assets/mock_sales_data.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      final List<dynamic> monthlySalesJson =
          jsonData['salesData'] as List<dynamic>;
      final List<dynamic> dailySalesJson =
          jsonData['dailySalesData'] as List<dynamic>;

      _cachedMonthlySales = monthlySalesJson
          .map((json) => SalesDataModel.fromJson(json as Map<String, dynamic>))
          .toList();

      _cachedDailySales = dailySalesJson
          .map((json) => SalesDataModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return [..._cachedMonthlySales!, ..._cachedDailySales!];
    } catch (e) {
      throw Exception('Failed to load sales data: $e');
    }
  }

  @override
  Future<List<SalesData>> getSalesDataByPeriod({
    required PeriodType periodType,
    int? limit,
  }) async {
    final salesData = await _loadSalesData();
    List<SalesData> result = salesData
        .where((model) =>
            model.periodType.toLowerCase() ==
            periodType.toString().split('.').last.toLowerCase())
        .map((model) => model.toDomain())
        .toList();

    // Sort by date descending (most recent first)
    result.sort((a, b) => b.date.compareTo(a.date));

    if (limit != null && limit > 0) {
      result = result.take(limit).toList();
    }

    return result;
  }

  @override
  Future<List<SalesData>> getRecentSalesData({
    required PeriodType periodType,
    int periods = 12,
  }) async {
    return await getSalesDataByPeriod(
      periodType: periodType,
      limit: periods,
    );
  }

  @override
  Future<List<SalesData>> getSalesDataByDateRange({
    required DateTime startDate,
    required DateTime endDate,
    required PeriodType periodType,
  }) async {
    final salesData = await _loadSalesData();
    return salesData
        .where((model) {
          final isCorrectPeriod = model.periodType.toLowerCase() ==
              periodType.toString().split('.').last.toLowerCase();
          if (!isCorrectPeriod) return false;

          final dataDate = DateTime.parse(model.date);
          return dataDate.isAfter(startDate.subtract(Duration(days: 1))) &&
              dataDate.isBefore(endDate.add(Duration(days: 1)));
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<SalesData?> getCurrentPeriodSales(PeriodType periodType) async {
    final salesData = await getSalesDataByPeriod(
      periodType: periodType,
      limit: 1,
    );

    return salesData.isNotEmpty ? salesData.first : null;
  }

  @override
  Future<SalesData?> getPreviousPeriodSales(PeriodType periodType) async {
    final salesData = await getSalesDataByPeriod(
      periodType: periodType,
      limit: 2,
    );

    return salesData.length > 1 ? salesData[1] : null;
  }

  @override
  Future<double> getTotalSales() async {
    final salesData = await _loadSalesData();
    double total = 0.0;
    for (final data in salesData) {
      total += data.salesAmount;
    }
    return total;
  }

  @override
  Future<double> getTotalRevenue() async {
    final salesData = await _loadSalesData();
    double total = 0.0;
    for (final data in salesData) {
      total += data.revenueAmount;
    }
    return total;
  }

  @override
  Future<List<SalesData>> getSalesDataToday() async {
    final allSalesData = await _loadSalesData();
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return allSalesData
        .where((model) {
          final dataDate = DateTime.parse(model.date);
          return dataDate.isAfter(startOfDay) && dataDate.isBefore(endOfDay);
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<SalesData>> getSalesDataLast7Days() async {
    final allSalesData = await _loadSalesData();
    final cutoffDate = DateTime.now().subtract(const Duration(days: 7));
    return allSalesData
        .where((model) {
          final dataDate = DateTime.parse(model.date);
          return dataDate.isAfter(cutoffDate);
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<SalesData>> getSalesDataLast15Days() async {
    final allSalesData = await _loadSalesData();
    final cutoffDate = DateTime.now().subtract(const Duration(days: 15));
    return allSalesData
        .where((model) {
          final dataDate = DateTime.parse(model.date);
          return dataDate.isAfter(cutoffDate);
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<SalesData>> getSalesDataLast30Days() async {
    final allSalesData = await _loadSalesData();
    final cutoffDate = DateTime.now().subtract(const Duration(days: 30));
    return allSalesData
        .where((model) {
          final dataDate = DateTime.parse(model.date);
          return dataDate.isAfter(cutoffDate);
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<SalesData>> getSalesDataLastNDays(int days) async {
    final allSalesData = await _loadSalesData();
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    return allSalesData
        .where((model) {
          final dataDate = DateTime.parse(model.date);
          return dataDate.isAfter(cutoffDate);
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<Map<String, double>> getSalesComparisonByPeriod({
    required int days,
    bool includeRevenue = true,
  }) async {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    final allSalesData = await _loadSalesData();
    final filteredData = allSalesData.where((model) {
      final dataDate = DateTime.parse(model.date);
      return dataDate.isAfter(cutoffDate);
    });

    double totalSales = 0;
    double totalRevenue = 0;
    for (final model in filteredData) {
      totalSales += model.salesAmount;
      totalRevenue += model.revenueAmount;
    }

    final result = <String, double>{'sales': totalSales};
    if (includeRevenue) {
      result['revenue'] = totalRevenue;
    }
    return result;
  }

  @override
  Future<double> getSalesGrowthRate({
    required PeriodType periodType,
    required DateTime currentPeriodStart,
    required DateTime previousPeriodStart,
  }) async {
    final allSalesData = await _loadSalesData();

    double currentSales = 0;
    double previousSales = 0;

    for (final model in allSalesData) {
      final dataDate = DateTime.parse(model.date);
      if (dataDate.isAfter(currentPeriodStart)) {
        currentSales += model.salesAmount;
      } else if (dataDate.isAfter(previousPeriodStart) &&
          dataDate.isBefore(currentPeriodStart)) {
        previousSales += model.salesAmount;
      }
    }

    if (previousSales == 0) return 0;
    return ((currentSales - previousSales) / previousSales) * 100;
  }
}
