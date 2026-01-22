import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/entity/order.dart';
import '../../domain/repository/order_repository.dart';
import '../model/order_model.dart';

class OrderRepositoryImpl implements OrderRepository {
  List<OrderModel>? _cachedOrders;

  Future<List<OrderModel>> _loadOrders() async {
    if (_cachedOrders != null) return _cachedOrders!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/source/mock_orders.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> ordersJson = jsonData['orders'] as List<dynamic>;

      _cachedOrders = ordersJson
          .map((json) => OrderModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedOrders!;
    } catch (e) {
      throw Exception('Failed to load orders: $e');
    }
  }

  @override
  Future<List<Order>> getRecentOrders({int limit = 10}) async {
    final orders = await _loadOrders();
    final sortedOrders = orders.map((model) => model.toDomain()).toList()
      ..sort((a, b) => b.orderDate.compareTo(a.orderDate));

    return sortedOrders.take(limit).toList();
  }

  @override
  Future<List<Order>> getOrdersByCustomer(String customerId) async {
    final orders = await _loadOrders();
    return orders
        .where((model) => model.customerId == customerId)
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Order>> getOrdersByStatus(PaymentStatus status) async {
    final orders = await _loadOrders();
    return orders
        .where((model) =>
            model.paymentStatus.toLowerCase() ==
            status.toString().split('.').last.toLowerCase())
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Order>> getOrdersByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final orders = await _loadOrders();
    return orders
        .where((model) {
          final orderDate = DateTime.parse(model.orderDate);
          return orderDate.isAfter(startDate.subtract(Duration(days: 1))) &&
              orderDate.isBefore(endDate.add(Duration(days: 1)));
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<int> getTotalOrdersCount() async {
    final orders = await _loadOrders();
    return orders.length;
  }

  @override
  Future<Map<PaymentStatus, int>> getOrdersCountByStatus() async {
    final orders = await _loadOrders();
    final Map<PaymentStatus, int> statusCount = {};

    for (final status in PaymentStatus.values) {
      statusCount[status] = orders
          .where((model) =>
              model.paymentStatus.toLowerCase() ==
              status.toString().split('.').last.toLowerCase())
          .length;
    }

    return statusCount;
  }

  @override
  Future<double> getTotalRevenue() async {
    final orders = await _loadOrders();
    double total = 0.0;
    for (final order in orders) {
      total += order.amount;
    }
    return total;
  }

  @override
  Future<double> getAverageOrderValue() async {
    final orders = await _loadOrders();
    if (orders.isEmpty) return 0.0;

    final total = await getTotalRevenue();
    return total / orders.length;
  }
}
