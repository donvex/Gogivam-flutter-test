import '../../domain/entity/sales_data.dart';

class SalesDataModel {
  final String id;
  final String period;
  final double salesAmount;
  final double revenueAmount;
  final String date;
  final String periodType;

  const SalesDataModel({
    required this.id,
    required this.period,
    required this.salesAmount,
    required this.revenueAmount,
    required this.date,
    required this.periodType,
  });

  factory SalesDataModel.fromJson(Map<String, dynamic> json) {
    return SalesDataModel(
      id: json['id'] as String,
      period: json['period'] as String,
      salesAmount: (json['salesAmount'] as num).toDouble(),
      revenueAmount: (json['revenueAmount'] as num).toDouble(),
      date: json['date'] as String,
      periodType: json['periodType'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'period': period,
      'salesAmount': salesAmount,
      'revenueAmount': revenueAmount,
      'date': date,
      'periodType': periodType,
    };
  }

  SalesData toDomain() {
    return SalesData(
      id: id,
      period: period,
      salesAmount: salesAmount,
      revenueAmount: revenueAmount,
      date: DateTime.parse(date),
      periodType: PeriodType.values.firstWhere(
        (type) =>
            type.toString().split('.').last.toLowerCase() ==
            periodType.toLowerCase(),
        orElse: () => PeriodType.daily,
      ),
    );
  }

  static SalesDataModel fromDomain(SalesData salesData) {
    return SalesDataModel(
      id: salesData.id,
      period: salesData.period,
      salesAmount: salesData.salesAmount,
      revenueAmount: salesData.revenueAmount,
      date: salesData.date.toIso8601String(),
      periodType: salesData.periodType.toString().split('.').last,
    );
  }
}
