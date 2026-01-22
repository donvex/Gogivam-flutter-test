import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/entity/customer.dart';
import '../../domain/repository/customer_repository.dart';
import '../model/customer_model.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  List<CustomerModel>? _cachedCustomers;

  Future<List<CustomerModel>> _loadCustomers() async {
    if (_cachedCustomers != null) return _cachedCustomers!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/source/mock_customers.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> customersJson =
          jsonData['customers'] as List<dynamic>;

      _cachedCustomers = customersJson
          .map((json) => CustomerModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedCustomers!;
    } catch (e) {
      throw Exception('Failed to load customers: $e');
    }
  }

  @override
  Future<List<Customer>> getAllCustomers({
    CustomerStatus? status,
    int? limit,
    int? offset,
  }) async {
    final customers = await _loadCustomers();
    List<Customer> result = customers.map((model) => model.toDomain()).toList();

    // Filter by status if provided
    if (status != null) {
      result = result.where((customer) => customer.status == status).toList();
    }

    // Apply offset and limit
    if (offset != null && offset > 0) {
      result = result.skip(offset).toList();
    }
    if (limit != null && limit > 0) {
      result = result.take(limit).toList();
    }

    return result;
  }

  @override
  Future<Customer?> getCustomerById(String customerId) async {
    final customers = await _loadCustomers();
    final customerModel =
        customers.where((model) => model.id == customerId).firstOrNull;

    return customerModel?.toDomain();
  }

  @override
  Future<List<Customer>> getCustomersByStatus(CustomerStatus status) async {
    final customers = await _loadCustomers();
    return customers
        .where((model) =>
            model.loyaltyLevel.toLowerCase() ==
            status.toString().split('.').last.toLowerCase())
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Customer>> getCustomersByTier(CustomerTier tier) async {
    // Convert tier to loyalty level mapping
    String tierName;
    switch (tier) {
      case CustomerTier.bronze:
        tierName = 'bronze';
        break;
      case CustomerTier.silver:
        tierName = 'silver';
        break;
      case CustomerTier.gold:
        tierName = 'gold';
        break;
      case CustomerTier.platinum:
        tierName = 'platinum';
        break;
    }

    final customers = await _loadCustomers();
    return customers
        .where((model) => model.loyaltyLevel.toLowerCase() == tierName)
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Customer>> getTopCustomersBySpending({int limit = 10}) async {
    final customers = await _loadCustomers();
    final sortedCustomers = customers.map((model) => model.toDomain()).toList()
      ..sort((a, b) => b.totalSpent.compareTo(a.totalSpent));

    return sortedCustomers.take(limit).toList();
  }

  @override
  Future<List<Customer>> getActiveCustomers() async {
    final customers = await _loadCustomers();
    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(Duration(days: 30));

    return customers
        .where((model) {
          final lastOrderDate = DateTime.parse(model.lastOrderDate);
          return lastOrderDate.isAfter(thirtyDaysAgo);
        })
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<int> getTotalCustomersCount() async {
    final customers = await _loadCustomers();
    return customers.length;
  }

  @override
  Future<Map<CustomerStatus, int>> getCustomersCountByStatus() async {
    final customers = await _loadCustomers();
    final Map<CustomerStatus, int> statusCount = {};

    for (final status in CustomerStatus.values) {
      statusCount[status] = customers
          .where((model) =>
              model.loyaltyLevel.toLowerCase() ==
              status.toString().split('.').last.toLowerCase())
          .length;
    }

    return statusCount;
  }

  /// Gets customers count by tier
  Future<Map<CustomerTier, int>> getCustomersCountByTier() async {
    final customers = await _loadCustomers();
    final Map<CustomerTier, int> tierCount = {};

    for (final tier in CustomerTier.values) {
      final tierName = tier.toString().split('.').last.toLowerCase();
      tierCount[tier] = customers
          .where((model) => model.loyaltyLevel.toLowerCase() == tierName)
          .length;
    }

    return tierCount;
  }

  @override
  Future<double> getTotalCustomerLifetimeValue() async {
    final customers = await _loadCustomers();
    double total = 0.0;
    for (final customer in customers) {
      total += customer.totalSpent;
    }
    return total;
  }

  @override
  Future<double> getAverageCustomerLifetimeValue() async {
    final customers = await _loadCustomers();
    if (customers.isEmpty) return 0.0;

    final total = await getTotalCustomerLifetimeValue();
    return total / customers.length;
  }

  @override
  Future<Map<String, int>> getCustomerAcquisitionByMonth({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final customers = await _loadCustomers();
    final Map<String, int> acquisitionByMonth = {};

    for (final customer in customers) {
      final registrationDate = DateTime.parse(customer.registrationDate);
      if (registrationDate.isAfter(startDate.subtract(Duration(days: 1))) &&
          registrationDate.isBefore(endDate.add(Duration(days: 1)))) {
        final monthKey =
            '${registrationDate.year}-${registrationDate.month.toString().padLeft(2, '0')}';
        acquisitionByMonth[monthKey] = (acquisitionByMonth[monthKey] ?? 0) + 1;
      }
    }

    return acquisitionByMonth;
  }
}
