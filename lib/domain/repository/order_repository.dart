import '../entity/order.dart';

abstract class OrderRepository {
  /// Fetches recent orders for dashboard display
  /// Returns a list of recent orders, typically limited to last N orders
  Future<List<Order>> getRecentOrders({int limit = 10});

  /// Fetches orders by customer ID
  Future<List<Order>> getOrdersByCustomer(String customerId);

  /// Fetches orders by payment status
  Future<List<Order>> getOrdersByStatus(PaymentStatus status);

  /// Fetches orders within a date range
  Future<List<Order>> getOrdersByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Gets total orders count
  Future<int> getTotalOrdersCount();

  /// Gets orders count by status
  Future<Map<PaymentStatus, int>> getOrdersCountByStatus();

  /// Gets total revenue from all orders
  Future<double> getTotalRevenue();

  /// Gets average order value
  Future<double> getAverageOrderValue();
}
