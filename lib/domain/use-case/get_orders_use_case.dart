import '../entity/order.dart';
import '../repository/order_repository.dart';

class GetOrdersUseCase {
  final OrderRepository _orderRepository;

  const GetOrdersUseCase(this._orderRepository);

  /// Gets recent orders for dashboard display
  Future<List<Order>> getRecentOrders({int limit = 10}) async {
    try {
      return await _orderRepository.getRecentOrders(limit: limit);
    } catch (e) {
      throw OrderException('Failed to load recent orders: ${e.toString()}');
    }
  }

  /// Gets orders by customer ID
  Future<List<Order>> getOrdersByCustomer(String customerId) async {
    try {
      return await _orderRepository.getOrdersByCustomer(customerId);
    } catch (e) {
      throw OrderException('Failed to load customer orders: ${e.toString()}');
    }
  }

  /// Gets orders by payment status
  Future<List<Order>> getOrdersByStatus(PaymentStatus status) async {
    try {
      return await _orderRepository.getOrdersByStatus(status);
    } catch (e) {
      throw OrderException('Failed to load orders by status: ${e.toString()}');
    }
  }

  /// Gets orders within date range
  Future<List<Order>> getOrdersByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      return await _orderRepository.getOrdersByDateRange(
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      throw OrderException(
          'Failed to load orders for date range: ${e.toString()}');
    }
  }

  /// Gets order analytics data
  Future<OrderAnalytics> getOrderAnalytics() async {
    try {
      final totalCount = await _orderRepository.getTotalOrdersCount();
      final statusCounts = await _orderRepository.getOrdersCountByStatus();
      final totalRevenue = await _orderRepository.getTotalRevenue();
      final avgOrderValue = await _orderRepository.getAverageOrderValue();

      return OrderAnalytics(
        totalOrders: totalCount,
        statusCounts: statusCounts,
        totalRevenue: totalRevenue,
        averageOrderValue: avgOrderValue,
      );
    } catch (e) {
      throw OrderException('Failed to load order analytics: ${e.toString()}');
    }
  }
}

class OrderAnalytics {
  final int totalOrders;
  final Map<PaymentStatus, int> statusCounts;
  final double totalRevenue;
  final double averageOrderValue;

  const OrderAnalytics({
    required this.totalOrders,
    required this.statusCounts,
    required this.totalRevenue,
    required this.averageOrderValue,
  });

  int get paidOrdersCount => statusCounts[PaymentStatus.paid] ?? 0;
  int get failedOrdersCount => statusCounts[PaymentStatus.failed] ?? 0;
  int get pendingOrdersCount => statusCounts[PaymentStatus.pending] ?? 0;

  double get paidOrdersPercentage =>
      totalOrders > 0 ? (paidOrdersCount / totalOrders) * 100 : 0;
  double get failedOrdersPercentage =>
      totalOrders > 0 ? (failedOrdersCount / totalOrders) * 100 : 0;
}

class OrderException implements Exception {
  final String message;
  const OrderException(this.message);

  @override
  String toString() => 'OrderException: $message';
}
