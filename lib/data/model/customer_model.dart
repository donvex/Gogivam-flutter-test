import '../../domain/entity/customer.dart';

class CustomerModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final double totalSpent;
  final int orderCount;
  final String registrationDate;
  final String lastOrderDate;
  final String loyaltyLevel;

  const CustomerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.totalSpent,
    required this.orderCount,
    required this.registrationDate,
    required this.lastOrderDate,
    required this.loyaltyLevel,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String,
      totalSpent: (json['totalSpent'] as num).toDouble(),
      orderCount: json['orderCount'] as int,
      registrationDate: json['registrationDate'] as String,
      lastOrderDate: json['lastOrderDate'] as String,
      loyaltyLevel: json['loyaltyLevel'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'totalSpent': totalSpent,
      'orderCount': orderCount,
      'registrationDate': registrationDate,
      'lastOrderDate': lastOrderDate,
      'loyaltyLevel': loyaltyLevel,
    };
  }

  Customer toDomain() {
    return Customer(
      id: id,
      name: name,
      email: email,
      phoneNumber: phone,
      address: address,
      status: CustomerStatus.values.firstWhere(
        (status) =>
            status.toString().split('.').last.toLowerCase() ==
            loyaltyLevel.toLowerCase(),
        orElse: () => CustomerStatus.active,
      ),
      registrationDate: DateTime.parse(registrationDate),
      lastActivity: DateTime.parse(lastOrderDate),
      totalSpent: totalSpent,
      totalOrders: orderCount,
    );
  }

  static CustomerModel fromDomain(Customer customer) {
    return CustomerModel(
      id: customer.id,
      name: customer.name,
      email: customer.email,
      phone: customer.phoneNumber ?? '',
      address: customer.address ?? '',
      totalSpent: customer.totalSpent,
      orderCount: customer.totalOrders,
      registrationDate: customer.registrationDate.toIso8601String(),
      lastOrderDate: customer.lastActivity.toIso8601String(),
      loyaltyLevel: customer.status.toString().split('.').last,
    );
  }
}
