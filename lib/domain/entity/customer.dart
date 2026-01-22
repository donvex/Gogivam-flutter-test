class Customer {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? address;
  final String? city;
  final String? country;
  final CustomerStatus status;
  final DateTime registrationDate;
  final DateTime lastActivity;
  final double totalSpent;
  final int totalOrders;

  const Customer({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.address,
    this.city,
    this.country,
    required this.status,
    required this.registrationDate,
    required this.lastActivity,
    required this.totalSpent,
    required this.totalOrders,
  });

  Customer copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? address,
    String? city,
    String? country,
    CustomerStatus? status,
    DateTime? registrationDate,
    DateTime? lastActivity,
    double? totalSpent,
    int? totalOrders,
  }) {
    return Customer(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      status: status ?? this.status,
      registrationDate: registrationDate ?? this.registrationDate,
      lastActivity: lastActivity ?? this.lastActivity,
      totalSpent: totalSpent ?? this.totalSpent,
      totalOrders: totalOrders ?? this.totalOrders,
    );
  }

  double get averageOrderValue {
    if (totalOrders == 0) return 0;
    return totalSpent / totalOrders;
  }

  bool get isActive {
    final daysSinceLastActivity =
        DateTime.now().difference(lastActivity).inDays;
    return daysSinceLastActivity <= 30;
  }

  CustomerTier get tier {
    if (totalSpent >= 10000) return CustomerTier.platinum;
    if (totalSpent >= 5000) return CustomerTier.gold;
    if (totalSpent >= 1000) return CustomerTier.silver;
    return CustomerTier.bronze;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Customer &&
        other.id == id &&
        other.name == name &&
        other.email == email &&
        other.phoneNumber == phoneNumber &&
        other.address == address &&
        other.city == city &&
        other.country == country &&
        other.status == status &&
        other.registrationDate == registrationDate &&
        other.lastActivity == lastActivity &&
        other.totalSpent == totalSpent &&
        other.totalOrders == totalOrders;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      email,
      phoneNumber,
      address,
      city,
      country,
      status,
      registrationDate,
      lastActivity,
      totalSpent,
      totalOrders,
    );
  }

  @override
  String toString() {
    return 'Customer(id: $id, name: $name, email: $email, phoneNumber: $phoneNumber, address: $address, city: $city, country: $country, status: $status, registrationDate: $registrationDate, lastActivity: $lastActivity, totalSpent: $totalSpent, totalOrders: $totalOrders)';
  }
}

enum CustomerStatus {
  active,
  inactive,
  suspended,
  pending;

  String get displayName {
    switch (this) {
      case CustomerStatus.active:
        return 'Active';
      case CustomerStatus.inactive:
        return 'Inactive';
      case CustomerStatus.suspended:
        return 'Suspended';
      case CustomerStatus.pending:
        return 'Pending';
    }
  }
}

enum CustomerTier {
  bronze,
  silver,
  gold,
  platinum;

  String get displayName {
    switch (this) {
      case CustomerTier.bronze:
        return 'Bronze';
      case CustomerTier.silver:
        return 'Silver';
      case CustomerTier.gold:
        return 'Gold';
      case CustomerTier.platinum:
        return 'Platinum';
    }
  }

  double get discountPercentage {
    switch (this) {
      case CustomerTier.bronze:
        return 0;
      case CustomerTier.silver:
        return 5;
      case CustomerTier.gold:
        return 10;
      case CustomerTier.platinum:
        return 15;
    }
  }
}
