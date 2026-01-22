class Order {
  final String id;
  final String customer;
  final String product;
  final String userId;
  final String orderedPlace;
  final double amount;
  final PaymentStatus paymentStatus;
  final DateTime orderDate;

  const Order({
    required this.id,
    required this.customer,
    required this.product,
    required this.userId,
    required this.orderedPlace,
    required this.amount,
    required this.paymentStatus,
    required this.orderDate,
  });

  Order copyWith({
    String? id,
    String? customer,
    String? product,
    String? userId,
    String? orderedPlace,
    double? amount,
    PaymentStatus? paymentStatus,
    DateTime? orderDate,
  }) {
    return Order(
      id: id ?? this.id,
      customer: customer ?? this.customer,
      product: product ?? this.product,
      userId: userId ?? this.userId,
      orderedPlace: orderedPlace ?? this.orderedPlace,
      amount: amount ?? this.amount,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      orderDate: orderDate ?? this.orderDate,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Order &&
        other.id == id &&
        other.customer == customer &&
        other.product == product &&
        other.userId == userId &&
        other.orderedPlace == orderedPlace &&
        other.amount == amount &&
        other.paymentStatus == paymentStatus &&
        other.orderDate == orderDate;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      customer,
      product,
      userId,
      orderedPlace,
      amount,
      paymentStatus,
      orderDate,
    );
  }

  @override
  String toString() {
    return 'Order(id: $id, customer: $customer, product: $product, userId: $userId, orderedPlace: $orderedPlace, amount: $amount, paymentStatus: $paymentStatus, orderDate: $orderDate)';
  }
}

enum PaymentStatus {
  paid,
  failed,
  pending,
  refunded;

  String get displayName {
    switch (this) {
      case PaymentStatus.paid:
        return 'Paid';
      case PaymentStatus.failed:
        return 'Failed';
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.refunded:
        return 'Refunded';
    }
  }
}
