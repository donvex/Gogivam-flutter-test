class CountrySales {
  final String id;
  final String countryCode;
  final String countryName;
  final double salesAmount;
  final int totalOrders;
  final DateTime periodStart;
  final DateTime periodEnd;
  final double? previousPeriodSales;

  const CountrySales({
    required this.id,
    required this.countryCode,
    required this.countryName,
    required this.salesAmount,
    required this.totalOrders,
    required this.periodStart,
    required this.periodEnd,
    this.previousPeriodSales,
  });

  CountrySales copyWith({
    String? id,
    String? countryCode,
    String? countryName,
    double? salesAmount,
    int? totalOrders,
    DateTime? periodStart,
    DateTime? periodEnd,
    double? previousPeriodSales,
  }) {
    return CountrySales(
      id: id ?? this.id,
      countryCode: countryCode ?? this.countryCode,
      countryName: countryName ?? this.countryName,
      salesAmount: salesAmount ?? this.salesAmount,
      totalOrders: totalOrders ?? this.totalOrders,
      periodStart: periodStart ?? this.periodStart,
      periodEnd: periodEnd ?? this.periodEnd,
      previousPeriodSales: previousPeriodSales ?? this.previousPeriodSales,
    );
  }

  double get averageOrderValue {
    if (totalOrders == 0) return 0;
    return salesAmount / totalOrders;
  }

  double? get growthRate {
    if (previousPeriodSales == null || previousPeriodSales == 0) return null;
    return ((salesAmount - previousPeriodSales!) / previousPeriodSales!) * 100;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CountrySales &&
        other.id == id &&
        other.countryCode == countryCode &&
        other.countryName == countryName &&
        other.salesAmount == salesAmount &&
        other.totalOrders == totalOrders &&
        other.periodStart == periodStart &&
        other.periodEnd == periodEnd &&
        other.previousPeriodSales == previousPeriodSales;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      countryCode,
      countryName,
      salesAmount,
      totalOrders,
      periodStart,
      periodEnd,
      previousPeriodSales,
    );
  }

  @override
  String toString() {
    return 'CountrySales(id: $id, countryCode: $countryCode, countryName: $countryName, salesAmount: $salesAmount, totalOrders: $totalOrders, periodStart: $periodStart, periodEnd: $periodEnd, previousPeriodSales: $previousPeriodSales)';
  }
}
