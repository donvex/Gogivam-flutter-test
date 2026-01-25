/// Utility class for percentage calculations with various formatting options
class PercentFormatter {
  /// Calculates percentage from two numbers (value/total * 100)
  static double calculatePercent(double value, double total) {
    if (total == 0) return 0.0;
    return (value / total) * 100;
  }

  /// Calculates growth rate percentage between current and previous values
  static double calculateGrowthRate(double current, double previous) {
    if (previous == 0) return current > 0 ? double.infinity : 0.0;
    return ((current - previous) / previous) * 100;
  }

  /// Calculates profit margin percentage (profit/revenue * 100)
  static double calculateProfitMargin(double revenue, double cost) {
    if (revenue == 0) return 0.0;
    final profit = revenue - cost;
    return (profit / revenue) * 100;
  }

  /// Formats percentage to string with specified decimal places
  static String formatPercent(double percentage, {int decimalPlaces = 1}) {
    return '${percentage.toStringAsFixed(decimalPlaces)}%';
  }

  /// Formats percentage to string with automatic decimal places (0 for whole numbers)
  static String formatPercentSmart(double percentage) {
    if (percentage % 1 == 0) {
      return '${percentage.toInt()}%';
    }
    return '${percentage.toStringAsFixed(1)}%';
  }

  /// Calculates completion percentage (completed/total * 100)
  static double calculateCompletion(int completed, int total) {
    if (total == 0) return 0.0;
    return (completed / total) * 100;
  }

  /// Calculates conversion rate percentage (conversions/visitors * 100)
  static double calculateConversionRate(int conversions, int visitors) {
    if (visitors == 0) return 0.0;
    return (conversions / visitors) * 100;
  }

  /// Calculates percentage with bounds checking (returns 0-100)
  static double calculatePercentWithBounds(double value, double total) {
    final percent = calculatePercent(value, total);
    return percent.clamp(0.0, 100.0);
  }

  /// Calculates weighted percentage for multiple values
  static double calculateWeightedPercent(
      List<double> values, List<double> weights) {
    if (values.length != weights.length || values.isEmpty) return 0.0;

    double weightedSum = 0.0;
    double totalWeight = 0.0;

    for (int i = 0; i < values.length; i++) {
      weightedSum += values[i] * weights[i];
      totalWeight += weights[i];
    }

    return totalWeight > 0 ? (weightedSum / totalWeight) : 0.0;
  }

  /// Calculates percentage change between two values (absolute change)
  static double calculatePercentageChange(double oldValue, double newValue) {
    if (oldValue == 0) return newValue > 0 ? 100.0 : 0.0;
    return ((newValue - oldValue) / oldValue.abs()) * 100;
  }

  /// Calculates what percentage one value is of another (value is what % of total)
  static double calculatePercentageOf(double value, double total) {
    return calculatePercent(value, total);
  }

  /// Calculates the actual value from a percentage of a total
  static double calculateValueFromPercent(double percentage, double total) {
    return (percentage / 100) * total;
  }

  /// Validates if a percentage is within normal range (0-100)
  static bool isValidPercentage(double percentage) {
    return percentage >= 0 && percentage <= 100;
  }

  /// Rounds percentage to nearest half (e.g., 23.7% becomes 24.0%, 23.2% becomes 23.0%)
  static double roundToNearestHalf(double percentage) {
    return (percentage * 2).round() / 2;
  }
}
