/// Shared enums and types for chart functionality
enum ChartPeriodFilter {
  today,
  last7Days,
  last15Days,
  last30Days;

  String get displayName {
    switch (this) {
      case ChartPeriodFilter.today:
        return 'Today';
      case ChartPeriodFilter.last7Days:
        return 'Last 7 Days';
      case ChartPeriodFilter.last15Days:
        return 'Last 15 Days';
      case ChartPeriodFilter.last30Days:
        return 'Last 30 Days';
    }
  }

  int get days {
    switch (this) {
      case ChartPeriodFilter.today:
        return 1;
      case ChartPeriodFilter.last7Days:
        return 7;
      case ChartPeriodFilter.last15Days:
        return 15;
      case ChartPeriodFilter.last30Days:
        return 30;
    }
  }
}
