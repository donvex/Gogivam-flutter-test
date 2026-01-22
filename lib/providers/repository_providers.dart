import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repository/repositories.dart';
import '../../data/repository/order_repository_impl.dart';
import '../../data/repository/metric_repository_impl.dart';
import '../../data/repository/sales_repository_impl.dart';
import '../../data/repository/country_sales_repository_impl.dart';
import '../../data/repository/customer_repository_impl.dart';
import '../../data/repository/product_repository_impl.dart';
import '../../data/repository/dashboard_repository_impl.dart';

part 'repository_providers.g.dart';

// Repository Providers - Concrete implementations

@Riverpod(keepAlive: true)
OrderRepository orderRepository(OrderRepositoryRef ref) {
  return OrderRepositoryImpl();
}

@Riverpod(keepAlive: true)
MetricRepository metricRepository(MetricRepositoryRef ref) {
  return MetricRepositoryImpl();
}

@Riverpod(keepAlive: true)
SalesRepository salesRepository(SalesRepositoryRef ref) {
  return SalesRepositoryImpl();
}

@Riverpod(keepAlive: true)
CountrySalesRepository countrySalesRepository(CountrySalesRepositoryRef ref) {
  return CountrySalesRepositoryImpl();
}

@Riverpod(keepAlive: true)
CustomerRepository customerRepository(CustomerRepositoryRef ref) {
  return CustomerRepositoryImpl();
}

@Riverpod(keepAlive: true)
ProductRepository productRepository(ProductRepositoryRef ref) {
  return ProductRepositoryImpl();
}

@Riverpod(keepAlive: true)
DashboardRepository dashboardRepository(DashboardRepositoryRef ref) {
  return DashboardRepositoryImpl(
    orderRepository: ref.read(orderRepositoryProvider) as OrderRepositoryImpl,
    metricRepository:
        ref.read(metricRepositoryProvider) as MetricRepositoryImpl,
    salesRepository: ref.read(salesRepositoryProvider) as SalesRepositoryImpl,
    countrySalesRepository:
        ref.read(countrySalesRepositoryProvider) as CountrySalesRepositoryImpl,
  );
}
