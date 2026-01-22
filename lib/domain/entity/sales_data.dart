class SalesData {
  final String id;
  final String period; // e.g., 'Jan', 'Feb', '2024-Q1', etc.
  final double salesAmount;
  final double revenueAmount;
  final DateTime date;
  final PeriodType periodType;

  const SalesData({
    required this.id,
    required this.period,
    required this.salesAmount,
    required this.revenueAmount,
    required this.date,
    required this.periodType,
  });

  SalesData copyWith({
    String? id,
    String? period,
    double? salesAmount,
    double? revenueAmount,
    DateTime? date,
    PeriodType? periodType,
  }) {
    return SalesData(
      id: id ?? this.id,
      period: period ?? this.period,
      salesAmount: salesAmount ?? this.salesAmount,
      revenueAmount: revenueAmount ?? this.revenueAmount,
      date: date ?? this.date,
      periodType: periodType ?? this.periodType,
    );
  }

  double get profitMargin {
    if (revenueAmount == 0) return 0;
    return ((revenueAmount - salesAmount) / revenueAmount) * 100;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SalesData &&
        other.id == id &&
        other.period == period &&
        other.salesAmount == salesAmount &&
        other.revenueAmount == revenueAmount &&
        other.date == date &&
        other.periodType == periodType;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      period,
      salesAmount,
      revenueAmount,
      date,
      periodType,
    );
  }

  @override
  String toString() {
    return 'SalesData(id: $id, period: $period, salesAmount: $salesAmount, revenueAmount: $revenueAmount, date: $date, periodType: $periodType)';
  }
}

enum PeriodType {
  daily,
  weekly,
  monthly,
  quarterly,
  yearly;

  String get displayName {
    switch (this) {
      case PeriodType.daily:
        return 'Daily';
      case PeriodType.weekly:
        return 'Weekly';
      case PeriodType.monthly:
        return 'Monthly';
      case PeriodType.quarterly:
        return 'Quarterly';
      case PeriodType.yearly:
        return 'Yearly';
    }
  }
}
