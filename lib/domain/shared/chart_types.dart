/// Shared enums and types for chart functionality
enum ChartPeriodFilter {
  last7Days,
  last15Days,
  last30Days,
  custom;

  String get displayName {
    switch (this) {
      case ChartPeriodFilter.last7Days:
        return 'Last 7 Days';
      case ChartPeriodFilter.last15Days:
        return 'Last 15 Days';
      case ChartPeriodFilter.last30Days:
        return 'Last 30 Days';
      case ChartPeriodFilter.custom:
        return 'Custom Range';
    }
  }

  int get days {
    switch (this) {
      case ChartPeriodFilter.last7Days:
        return 7;
      case ChartPeriodFilter.last15Days:
        return 15;
      case ChartPeriodFilter.last30Days:
        return 30;
      case ChartPeriodFilter.custom:
        return 0; // Custom range doesn't have fixed days
    }
  }
}
