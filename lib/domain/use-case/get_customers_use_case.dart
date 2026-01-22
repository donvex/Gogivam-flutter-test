import '../entity/customer.dart';
import '../repository/customer_repository.dart';

class GetCustomersUseCase {
  final CustomerRepository _customerRepository;

  const GetCustomersUseCase(this._customerRepository);

  /// Gets all customers with optional filtering
  Future<List<Customer>> getAllCustomers({
    CustomerStatus? status,
    int? limit,
    int? offset,
  }) async {
    try {
      return await _customerRepository.getAllCustomers(
        status: status,
        limit: limit,
        offset: offset,
      );
    } catch (e) {
      throw CustomerException('Failed to load customers: ${e.toString()}');
    }
  }

  /// Gets customer by ID
  Future<Customer?> getCustomerById(String customerId) async {
    try {
      return await _customerRepository.getCustomerById(customerId);
    } catch (e) {
      throw CustomerException('Failed to load customer: ${e.toString()}');
    }
  }

  /// Gets customers by tier
  Future<List<Customer>> getCustomersByTier(CustomerTier tier) async {
    try {
      return await _customerRepository.getCustomersByTier(tier);
    } catch (e) {
      throw CustomerException(
          'Failed to load customers by tier: ${e.toString()}');
    }
  }

  /// Gets top customers by spending
  Future<List<Customer>> getTopCustomers({int limit = 10}) async {
    try {
      return await _customerRepository.getTopCustomersBySpending(limit: limit);
    } catch (e) {
      throw CustomerException('Failed to load top customers: ${e.toString()}');
    }
  }

  /// Gets active customers
  Future<List<Customer>> getActiveCustomers() async {
    try {
      return await _customerRepository.getActiveCustomers();
    } catch (e) {
      throw CustomerException(
          'Failed to load active customers: ${e.toString()}');
    }
  }

  /// Gets customer analytics
  Future<CustomerAnalytics> getCustomerAnalytics() async {
    try {
      final totalCount = await _customerRepository.getTotalCustomersCount();
      final statusCounts =
          await _customerRepository.getCustomersCountByStatus();
      final tierCounts = await _customerRepository.getCustomersCountByTier();
      final totalLifetimeValue =
          await _customerRepository.getTotalCustomerLifetimeValue();
      final avgLifetimeValue =
          await _customerRepository.getAverageCustomerLifetimeValue();

      return CustomerAnalytics(
        totalCustomers: totalCount,
        statusCounts: statusCounts,
        tierCounts: tierCounts,
        totalLifetimeValue: totalLifetimeValue,
        averageLifetimeValue: avgLifetimeValue,
      );
    } catch (e) {
      throw CustomerException(
          'Failed to load customer analytics: ${e.toString()}');
    }
  }

  /// Gets customer acquisition data
  Future<Map<String, int>> getCustomerAcquisition({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      return await _customerRepository.getCustomerAcquisitionByMonth(
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      throw CustomerException(
          'Failed to load customer acquisition data: ${e.toString()}');
    }
  }

  /// Gets customer segments for dashboard
  Future<CustomerSegments> getCustomerSegments() async {
    try {
      final activeCustomers = await _customerRepository.getActiveCustomers();
      final platinumCustomers =
          await _customerRepository.getCustomersByTier(CustomerTier.platinum);
      final goldCustomers =
          await _customerRepository.getCustomersByTier(CustomerTier.gold);
      final silverCustomers =
          await _customerRepository.getCustomersByTier(CustomerTier.silver);
      final bronzeCustomers =
          await _customerRepository.getCustomersByTier(CustomerTier.bronze);

      return CustomerSegments(
        activeCustomers: activeCustomers,
        platinumCustomers: platinumCustomers,
        goldCustomers: goldCustomers,
        silverCustomers: silverCustomers,
        bronzeCustomers: bronzeCustomers,
      );
    } catch (e) {
      throw CustomerException(
          'Failed to load customer segments: ${e.toString()}');
    }
  }
}

class CustomerAnalytics {
  final int totalCustomers;
  final Map<CustomerStatus, int> statusCounts;
  final Map<CustomerTier, int> tierCounts;
  final double totalLifetimeValue;
  final double averageLifetimeValue;

  const CustomerAnalytics({
    required this.totalCustomers,
    required this.statusCounts,
    required this.tierCounts,
    required this.totalLifetimeValue,
    required this.averageLifetimeValue,
  });

  int get activeCustomersCount => statusCounts[CustomerStatus.active] ?? 0;
  int get inactiveCustomersCount => statusCounts[CustomerStatus.inactive] ?? 0;
  int get suspendedCustomersCount =>
      statusCounts[CustomerStatus.suspended] ?? 0;
  int get pendingCustomersCount => statusCounts[CustomerStatus.pending] ?? 0;

  int get platinumCustomersCount => tierCounts[CustomerTier.platinum] ?? 0;
  int get goldCustomersCount => tierCounts[CustomerTier.gold] ?? 0;
  int get silverCustomersCount => tierCounts[CustomerTier.silver] ?? 0;
  int get bronzeCustomersCount => tierCounts[CustomerTier.bronze] ?? 0;

  double get activeCustomersPercentage =>
      totalCustomers > 0 ? (activeCustomersCount / totalCustomers) * 100 : 0;

  double get highTierCustomersPercentage => totalCustomers > 0
      ? ((platinumCustomersCount + goldCustomersCount) / totalCustomers) * 100
      : 0;
}

class CustomerSegments {
  final List<Customer> activeCustomers;
  final List<Customer> platinumCustomers;
  final List<Customer> goldCustomers;
  final List<Customer> silverCustomers;
  final List<Customer> bronzeCustomers;

  const CustomerSegments({
    required this.activeCustomers,
    required this.platinumCustomers,
    required this.goldCustomers,
    required this.silverCustomers,
    required this.bronzeCustomers,
  });

  List<Customer> get highValueCustomers =>
      [...platinumCustomers, ...goldCustomers];
  List<Customer> get allCustomers => [
        ...platinumCustomers,
        ...goldCustomers,
        ...silverCustomers,
        ...bronzeCustomers
      ];

  int get totalHighValueCustomers =>
      platinumCustomers.length + goldCustomers.length;
}

class CustomerException implements Exception {
  final String message;
  const CustomerException(this.message);

  @override
  String toString() => 'CustomerException: $message';
}
