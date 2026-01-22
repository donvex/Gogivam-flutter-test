import '../../domain/entity/country_sales.dart';

class CountrySalesModel {
  final String id;
  final String countryCode;
  final String countryName;
  final double salesAmount;
  final int totalOrders;
  final String periodStart;
  final String periodEnd;

  const CountrySalesModel({
    required this.id,
    required this.countryCode,
    required this.countryName,
    required this.salesAmount,
    required this.totalOrders,
    required this.periodStart,
    required this.periodEnd,
  });

  factory CountrySalesModel.fromJson(Map<String, dynamic> json) {
    return CountrySalesModel(
      id: json['id'] as String,
      countryCode: json['countryCode'] as String? ??
          json['countryName']?.toString().substring(0, 2).toUpperCase() ??
          'XX',
      countryName: json['countryName'] as String,
      salesAmount: (json['salesAmount'] as num).toDouble(),
      totalOrders:
          json['orderCount'] as int? ?? json['totalOrders'] as int? ?? 0,
      periodStart: json['periodStart'] as String? ??
          json['lastUpdate'] as String? ??
          DateTime.now().toIso8601String(),
      periodEnd:
          json['periodEnd'] as String? ?? DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'countryCode': countryCode,
      'countryName': countryName,
      'salesAmount': salesAmount,
      'totalOrders': totalOrders,
      'periodStart': periodStart,
      'periodEnd': periodEnd,
    };
  }

  CountrySales toDomain() {
    return CountrySales(
      id: id,
      countryCode: countryCode,
      countryName: countryName,
      salesAmount: salesAmount,
      totalOrders: totalOrders,
      periodStart: DateTime.parse(periodStart),
      periodEnd: DateTime.parse(periodEnd),
    );
  }

  static CountrySalesModel fromDomain(CountrySales countrySales) {
    return CountrySalesModel(
      id: countrySales.id,
      countryCode: countrySales.countryCode,
      countryName: countrySales.countryName,
      salesAmount: countrySales.salesAmount,
      totalOrders: countrySales.totalOrders,
      periodStart: countrySales.periodStart.toIso8601String(),
      periodEnd: countrySales.periodEnd.toIso8601String(),
    );
  }
}
