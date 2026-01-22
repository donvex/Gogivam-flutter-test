import 'package:flutter/material.dart';

class Metric {
  final String id;
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final MetricType type;
  final DateTime lastUpdated;
  final double? numericValue;
  final String? unit;

  const Metric({
    required this.id,
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.type,
    required this.lastUpdated,
    this.numericValue,
    this.unit,
  });

  Metric copyWith({
    String? id,
    String? label,
    String? value,
    IconData? icon,
    Color? iconColor,
    MetricType? type,
    DateTime? lastUpdated,
    double? numericValue,
    String? unit,
  }) {
    return Metric(
      id: id ?? this.id,
      label: label ?? this.label,
      value: value ?? this.value,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      type: type ?? this.type,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      numericValue: numericValue ?? this.numericValue,
      unit: unit ?? this.unit,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Metric &&
        other.id == id &&
        other.label == label &&
        other.value == value &&
        other.icon == icon &&
        other.iconColor == iconColor &&
        other.type == type &&
        other.lastUpdated == lastUpdated &&
        other.numericValue == numericValue &&
        other.unit == unit;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      label,
      value,
      icon,
      iconColor,
      type,
      lastUpdated,
      numericValue,
      unit,
    );
  }

  @override
  String toString() {
    return 'Metric(id: $id, label: $label, value: $value, type: $type, lastUpdated: $lastUpdated, numericValue: $numericValue, unit: $unit)';
  }
}

enum MetricType {
  sales,
  customers,
  products,
  revenue,
  orders,
  inventory,
  performance;

  String get displayName {
    switch (this) {
      case MetricType.sales:
        return 'Sales';
      case MetricType.customers:
        return 'Customers';
      case MetricType.products:
        return 'Products';
      case MetricType.revenue:
        return 'Revenue';
      case MetricType.orders:
        return 'Orders';
      case MetricType.inventory:
        return 'Inventory';
      case MetricType.performance:
        return 'Performance';
    }
  }
}
