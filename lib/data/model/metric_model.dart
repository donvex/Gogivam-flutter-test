import 'package:flutter/material.dart';
import '../../domain/entity/metric.dart';

class MetricModel {
  final String id;
  final String label;
  final String value;
  final String icon;
  final String iconColor;
  final String type;
  final String lastUpdated;
  final double numericValue;
  final String unit;

  const MetricModel({
    required this.id,
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.type,
    required this.lastUpdated,
    required this.numericValue,
    required this.unit,
  });

  factory MetricModel.fromJson(Map<String, dynamic> json) {
    return MetricModel(
      id: json['id'] as String,
      label: json['label'] as String,
      value: json['value'] as String,
      icon: json['icon'] as String,
      iconColor: json['iconColor'] as String,
      type: json['type'] as String,
      lastUpdated: json['lastUpdated'] as String,
      numericValue: (json['numericValue'] as num).toDouble(),
      unit: json['unit'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'value': value,
      'icon': icon,
      'iconColor': iconColor,
      'type': type,
      'lastUpdated': lastUpdated,
      'numericValue': numericValue,
      'unit': unit,
    };
  }

  Metric toDomain() {
    return Metric(
      id: id,
      label: label,
      value: value,
      icon: _getIconDataFromString(icon),
      iconColor: _getColorFromString(iconColor),
      type: MetricType.values.firstWhere(
        (t) => t.toString().split('.').last.toLowerCase() == type.toLowerCase(),
        orElse: () => MetricType.sales,
      ),
      lastUpdated: DateTime.parse(lastUpdated),
      numericValue: numericValue,
      unit: unit,
    );
  }

  IconData _getIconDataFromString(String iconName) {
    // Simple mapping for common icons
    switch (iconName.toLowerCase()) {
      case 'trending_up':
        return Icons.trending_up;
      case 'shopping_cart':
        return Icons.shopping_cart;
      case 'people':
        return Icons.people;
      case 'attach_money':
        return Icons.attach_money;
      case 'inventory':
        return Icons.inventory;
      case 'analytics':
        return Icons.analytics;
      case 'receipt':
        return Icons.receipt;
      default:
        return Icons.info;
    }
  }

  Color _getColorFromString(String colorName) {
    // Handle hex colors
    if (colorName.startsWith('#')) {
      try {
        final hexColor = colorName.substring(1);
        return Color(int.parse('FF$hexColor', radix: 16));
      } catch (_) {
        return Colors.blue;
      }
    }

    // Simple mapping for common colors
    switch (colorName.toLowerCase()) {
      case 'green':
        return Colors.green;
      case 'blue':
        return Colors.blue;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'red':
        return Colors.red;
      case 'teal':
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }

  static MetricModel fromDomain(Metric metric) {
    return MetricModel(
      id: metric.id,
      label: metric.label,
      value: metric.value,
      icon: _getStringFromIconData(metric.icon),
      iconColor: _getStringFromColor(metric.iconColor),
      type: metric.type.toString().split('.').last,
      lastUpdated: metric.lastUpdated.toIso8601String(),
      numericValue: metric.numericValue ?? 0.0,
      unit: metric.unit ?? '',
    );
  }

  static String _getStringFromIconData(IconData iconData) {
    // Simple mapping back to string
    if (iconData == Icons.trending_up) return 'trending_up';
    if (iconData == Icons.shopping_cart) return 'shopping_cart';
    if (iconData == Icons.people) return 'people';
    if (iconData == Icons.attach_money) return 'attach_money';
    if (iconData == Icons.inventory) return 'inventory';
    if (iconData == Icons.analytics) return 'analytics';
    if (iconData == Icons.receipt) return 'receipt';
    return 'info';
  }

  static String _getStringFromColor(Color color) {
    // Simple mapping back to string
    if (color == Colors.green) return 'green';
    if (color == Colors.blue) return 'blue';
    if (color == Colors.orange) return 'orange';
    if (color == Colors.purple) return 'purple';
    if (color == Colors.red) return 'red';
    if (color == Colors.teal) return 'teal';
    return 'blue';
  }
}
