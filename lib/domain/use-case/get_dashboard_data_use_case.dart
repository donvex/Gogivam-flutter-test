import '../entity/dashboard_data.dart';
import '../repository/dashboard_repository.dart';

class GetDashboardDataUseCase {
  final DashboardRepository _dashboardRepository;

  const GetDashboardDataUseCase(this._dashboardRepository);

  /// Executes the use case to get complete dashboard data
  Future<DashboardData> execute() async {
    try {
      return await _dashboardRepository.getDashboardData();
    } catch (e) {
      throw DashboardException(
          'Failed to load dashboard data: ${e.toString()}');
    }
  }

  /// Gets dashboard data for a specific period
  Future<DashboardData> executeForPeriod({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      return await _dashboardRepository.getDashboardDataForPeriod(
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      throw DashboardException(
          'Failed to load dashboard data for period: ${e.toString()}');
    }
  }

  /// Refreshes dashboard data
  Future<DashboardData> refresh() async {
    try {
      return await _dashboardRepository.refreshDashboardData();
    } catch (e) {
      throw DashboardException(
          'Failed to refresh dashboard data: ${e.toString()}');
    }
  }

  /// Checks if dashboard data needs refresh
  Future<bool> needsRefresh() async {
    try {
      return await _dashboardRepository.needsDataRefresh();
    } catch (e) {
      throw DashboardException(
          'Failed to check refresh status: ${e.toString()}');
    }
  }
}

class DashboardException implements Exception {
  final String message;
  const DashboardException(this.message);

  @override
  String toString() => 'DashboardException: $message';
}
