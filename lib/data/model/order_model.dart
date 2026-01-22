import '../../domain/entity/order.dart';

class OrderModel {
  final String id;
  final String customerId;
  final String customerName;
  final String customerEmail;
  final String productId;
  final String productName;
  final double productPrice;
  final String userId;
  final String orderedPlace;
  final double amount;
  final String paymentStatus;
  final String orderDate;

  const OrderModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.customerEmail,
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.userId,
    required this.orderedPlace,
    required this.amount,
    required this.paymentStatus,
    required this.orderDate,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      customerId: json['userId'] as String,
      customerName: json['customer'] as String,
      customerEmail:
          '${json['customer'].toString().replaceAll(' ', '').toLowerCase()}@example.com',
      productId: json['id'] as String, // Use order ID as product ID for now
      productName: json['product'] as String,
      productPrice: (json['amount'] as num).toDouble(),
      userId: json['userId'] as String,
      orderedPlace: json['orderedPlace'] as String,
      amount: (json['amount'] as num).toDouble(),
      paymentStatus: json['paymentStatus'] as String,
      orderDate: json['orderDate'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer': {
        'id': customerId,
        'name': customerName,
        'email': customerEmail,
      },
      'product': {
        'id': productId,
        'name': productName,
        'price': productPrice,
      },
      'userId': userId,
      'orderedPlace': orderedPlace,
      'amount': amount,
      'paymentStatus': paymentStatus,
      'orderDate': orderDate,
    };
  }

  Order toDomain() {
    return Order(
      id: id,
      customer: customerName, // Use customer name from JSON
      product: productName, // Use product name from JSON
      userId: userId,
      orderedPlace: orderedPlace,
      amount: amount,
      paymentStatus: PaymentStatus.values.firstWhere(
        (status) =>
            status.toString().split('.').last.toLowerCase() ==
            paymentStatus.toLowerCase(),
        orElse: () => PaymentStatus.pending,
      ),
      orderDate: DateTime.parse(orderDate),
    );
  }

  static OrderModel fromDomain(Order order) {
    return OrderModel(
      id: order.id,
      customerId: order.customer, // Customer is a String
      customerName: 'Unknown', // Not available from domain
      customerEmail: 'unknown@example.com', // Not available from domain
      productId: order.product, // Product is a String
      productName: 'Unknown Product', // Not available from domain
      productPrice: 0.0, // Not available from domain
      userId: order.userId,
      orderedPlace: order.orderedPlace,
      amount: order.amount,
      paymentStatus: order.paymentStatus.toString().split('.').last,
      orderDate: order.orderDate.toIso8601String(),
    );
  }
}
