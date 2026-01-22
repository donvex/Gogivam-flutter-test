import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repository/repositories.dart';

part 'repository_providers.g.dart';

// Repository Providers - These will be implemented when you create the data layer

@Riverpod(keepAlive: true)
OrderRepository orderRepository(OrderRepositoryRef ref) {
  // TODO: Replace with actual implementation when data layer is created
  throw UnimplementedError('OrderRepository implementation not yet created');
}

@Riverpod(keepAlive: true)
MetricRepository metricRepository(MetricRepositoryRef ref) {
  // TODO: Replace with actual implementation when data layer is created
  throw UnimplementedError('MetricRepository implementation not yet created');
}

@Riverpod(keepAlive: true)
SalesRepository salesRepository(SalesRepositoryRef ref) {
  // TODO: Replace with actual implementation when data layer is created
  throw UnimplementedError('SalesRepository implementation not yet created');
}

@Riverpod(keepAlive: true)
CountrySalesRepository countrySalesRepository(CountrySalesRepositoryRef ref) {
  // TODO: Replace with actual implementation when data layer is created
  throw UnimplementedError(
      'CountrySalesRepository implementation not yet created');
}

@Riverpod(keepAlive: true)
CustomerRepository customerRepository(CustomerRepositoryRef ref) {
  // TODO: Replace with actual implementation when data layer is created
  throw UnimplementedError('CustomerRepository implementation not yet created');
}

@Riverpod(keepAlive: true)
ProductRepository productRepository(ProductRepositoryRef ref) {
  // TODO: Replace with actual implementation when data layer is created
  throw UnimplementedError('ProductRepository implementation not yet created');
}

@Riverpod(keepAlive: true)
DashboardRepository dashboardRepository(DashboardRepositoryRef ref) {
  // TODO: Replace with actual implementation when data layer is created
  throw UnimplementedError(
      'DashboardRepository implementation not yet created');
}
