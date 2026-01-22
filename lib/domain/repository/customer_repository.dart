import '../entity/customer.dart';

abstract class CustomerRepository {
  /// Fetches all customers with optional filtering
  Future<List<Customer>> getAllCustomers({
    CustomerStatus? status,
    int? limit,
    int? offset,
  });

  /// Fetches a customer by ID
  Future<Customer?> getCustomerById(String customerId);

  /// Fetches customers by status
  Future<List<Customer>> getCustomersByStatus(CustomerStatus status);

  /// Fetches customers by tier
  Future<List<Customer>> getCustomersByTier(CustomerTier tier);

  /// Fetches top customers by total spent
  Future<List<Customer>> getTopCustomersBySpending({int limit = 10});

  /// Fetches active customers (customers with recent activity)
  Future<List<Customer>> getActiveCustomers();

  /// Gets total customers count
  Future<int> getTotalCustomersCount();

  /// Gets customers count by status
  Future<Map<CustomerStatus, int>> getCustomersCountByStatus();

  /// Gets customers count by tier
  Future<Map<CustomerTier, int>> getCustomersCountByTier();

  /// Gets total customer lifetime value
  Future<double> getTotalCustomerLifetimeValue();

  /// Gets average customer lifetime value
  Future<double> getAverageCustomerLifetimeValue();

  /// Gets customer acquisition data for dashboard
  Future<Map<String, int>> getCustomerAcquisitionByMonth({
    required DateTime startDate,
    required DateTime endDate,
  });
}
