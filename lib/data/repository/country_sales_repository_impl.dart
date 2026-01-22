import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/entity/country_sales.dart';
import '../../domain/repository/country_sales_repository.dart';
import '../model/country_sales_model.dart';

class CountrySalesRepositoryImpl implements CountrySalesRepository {
  List<CountrySalesModel>? _cachedCountrySales;

  Future<List<CountrySalesModel>> _loadCountrySales() async {
    if (_cachedCountrySales != null) return _cachedCountrySales!;

    try {
      final String jsonString =
          await rootBundle.loadString('assets/mock_country_sales.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> countrySalesJson =
          jsonData['countries'] as List<dynamic>;

      _cachedCountrySales = countrySalesJson
          .map((json) =>
              CountrySalesModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedCountrySales!;
    } catch (e) {
      throw Exception('Failed to load country sales data: $e');
    }
  }

  @override
  Future<List<CountrySales>> getAllCountrySales({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final countrySales = await _loadCountrySales();
    List<CountrySales> result =
        countrySales.map((model) => model.toDomain()).toList();

    // Filter by date range if provided
    if (startDate != null || endDate != null) {
      result = result.where((sales) {
        bool inRange = true;
        if (startDate != null) {
          inRange &=
              sales.periodStart.isAfter(startDate.subtract(Duration(days: 1)));
        }
        if (endDate != null) {
          inRange &= sales.periodEnd.isBefore(endDate.add(Duration(days: 1)));
        }
        return inRange;
      }).toList();
    }

    return result;
  }

  @override
  Future<CountrySales?> getCountrySales({
    required String countryCode,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final countrySales = await _loadCountrySales();
    final countryModel = countrySales
        .where((model) =>
            model.countryCode.toLowerCase() == countryCode.toLowerCase())
        .firstOrNull;

    if (countryModel == null) return null;

    final result = countryModel.toDomain();

    // Check date range if provided
    if (startDate != null || endDate != null) {
      bool inRange = true;
      if (startDate != null) {
        inRange &=
            result.periodStart.isAfter(startDate.subtract(Duration(days: 1)));
      }
      if (endDate != null) {
        inRange &= result.periodEnd.isBefore(endDate.add(Duration(days: 1)));
      }

      return inRange ? result : null;
    }

    return result;
  }

  @override
  Future<List<CountrySales>> getTopCountriesBySales({
    int limit = 10,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final countrySales = await getAllCountrySales(
      startDate: startDate,
      endDate: endDate,
    );

    final sortedCountries = countrySales.toList()
      ..sort((a, b) => b.salesAmount.compareTo(a.salesAmount));

    return sortedCountries.take(limit).toList();
  }

  @override
  Future<List<CountrySales>> getCountriesWithHighestGrowth({
    int limit = 5,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final countrySales = await getAllCountrySales(
      startDate: startDate,
      endDate: endDate,
    );

    // Filter countries with previous period data for growth calculation
    final countriesWithGrowth = countrySales
        .where((country) => country.growthRate != null)
        .toList()
      ..sort((a, b) => (b.growthRate ?? 0).compareTo(a.growthRate ?? 0));

    return countriesWithGrowth.take(limit).toList();
  }

  @override
  Future<double> getTotalGlobalSales({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final countrySales = await getAllCountrySales(
      startDate: startDate,
      endDate: endDate,
    );

    double total = 0.0;
    for (final country in countrySales) {
      total += country.salesAmount;
    }
    return total;
  }

  @override
  Future<List<CountrySales>> getCurrentPeriodCountrySales() async {
    final cutoffDate = DateTime.now().subtract(const Duration(days: 30));
    return await getAllCountrySales(
      startDate: cutoffDate,
      endDate: DateTime.now(),
    );
  }

  @override
  Future<List<CountrySales>> getCountrySalesComparison({
    required DateTime currentPeriodStart,
    required DateTime currentPeriodEnd,
    required DateTime previousPeriodStart,
    required DateTime previousPeriodEnd,
  }) async {
    final currentPeriodSales = await getAllCountrySales(
      startDate: currentPeriodStart,
      endDate: currentPeriodEnd,
    );
    return currentPeriodSales;
  }

  @override
  Future<List<CountrySales>> getCountrySalesToday({int? limit}) async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final countrySales = await getAllCountrySales(
      startDate: startOfDay,
      endDate: endOfDay,
    );

    if (limit != null) {
      return countrySales.take(limit).toList();
    }
    return countrySales;
  }

  @override
  Future<List<CountrySales>> getCountrySalesLast7Days({int? limit}) async {
    final cutoffDate = DateTime.now().subtract(const Duration(days: 7));
    final countrySales = await getAllCountrySales(
      startDate: cutoffDate,
      endDate: DateTime.now(),
    );

    if (limit != null) {
      return countrySales.take(limit).toList();
    }
    return countrySales;
  }

  @override
  Future<List<CountrySales>> getCountrySalesLast15Days({int? limit}) async {
    final cutoffDate = DateTime.now().subtract(const Duration(days: 15));
    final countrySales = await getAllCountrySales(
      startDate: cutoffDate,
      endDate: DateTime.now(),
    );

    if (limit != null) {
      return countrySales.take(limit).toList();
    }
    return countrySales;
  }

  @override
  Future<List<CountrySales>> getCountrySalesLast30Days({int? limit}) async {
    final cutoffDate = DateTime.now().subtract(const Duration(days: 30));
    final countrySales = await getAllCountrySales(
      startDate: cutoffDate,
      endDate: DateTime.now(),
    );

    if (limit != null) {
      return countrySales.take(limit).toList();
    }
    return countrySales;
  }

  @override
  Future<List<CountrySales>> getCountrySalesLastNDays(int days,
      {int? limit}) async {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    final countrySales = await getAllCountrySales(
      startDate: cutoffDate,
      endDate: DateTime.now(),
    );

    if (limit != null) {
      return countrySales.take(limit).toList();
    }
    return countrySales;
  }

  @override
  Future<List<CountrySales>> getTopCountriesForPeriod({
    required int days,
    int limit = 10,
  }) async {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    final countrySales = await getTopCountriesBySales(
      limit: limit,
      startDate: cutoffDate,
      endDate: DateTime.now(),
    );
    return countrySales;
  }

  @override
  Future<Map<String, double>> getCountrySalesSummaryByPeriod(int days) async {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    final countrySales = await getAllCountrySales(
      startDate: cutoffDate,
      endDate: DateTime.now(),
    );

    final summary = <String, double>{};
    for (final country in countrySales) {
      summary[country.countryName] = country.salesAmount;
    }
    return summary;
  }
}
