import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/use-case/use_cases.dart';
import 'repository_providers.dart';

part 'use_case_providers.g.dart';

// Use Case Providers - These depend on repository providers

@riverpod
GetDashboardDataUseCase getDashboardDataUseCase(
    GetDashboardDataUseCaseRef ref) {
  final dashboardRepo = ref.watch(dashboardRepositoryProvider);
  return GetDashboardDataUseCase(dashboardRepo);
}

@riverpod
GetOrdersUseCase getOrdersUseCase(GetOrdersUseCaseRef ref) {
  final orderRepo = ref.watch(orderRepositoryProvider);
  return GetOrdersUseCase(orderRepo);
}

@riverpod
GetMetricsUseCase getMetricsUseCase(GetMetricsUseCaseRef ref) {
  final metricRepo = ref.watch(metricRepositoryProvider);
  return GetMetricsUseCase(metricRepo);
}

@riverpod
GetSalesDataUseCase getSalesDataUseCase(GetSalesDataUseCaseRef ref) {
  final salesRepo = ref.watch(salesRepositoryProvider);
  return GetSalesDataUseCase(salesRepo);
}

@riverpod
GetCountrySalesUseCase getCountrySalesUseCase(GetCountrySalesUseCaseRef ref) {
  final countrySalesRepo = ref.watch(countrySalesRepositoryProvider);
  return GetCountrySalesUseCase(countrySalesRepo);
}

@riverpod
GetCustomersUseCase getCustomersUseCase(GetCustomersUseCaseRef ref) {
  final customerRepo = ref.watch(customerRepositoryProvider);
  return GetCustomersUseCase(customerRepo);
}

@riverpod
GetProductsUseCase getProductsUseCase(GetProductsUseCaseRef ref) {
  final productRepo = ref.watch(productRepositoryProvider);
  return GetProductsUseCase(productRepo);
}
