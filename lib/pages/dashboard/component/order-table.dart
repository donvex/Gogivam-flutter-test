import 'package:flutter/material.dart';

class OrderTable extends StatelessWidget {
  const OrderTable({super.key});

  // Sample order data
  static final List<Map<String, dynamic>> _orderData = [
    {
      'customer': 'John Smith',
      'product': 'iPhone 15 Pro',
      'userId': 'USR001',
      'orderedPlace': 'New York',
      'amount': '\$1,199',
      'paymentStatus': 'Paid',
    },
    {
      'customer': 'Sarah Johnson',
      'product': 'MacBook Air M3',
      'userId': 'USR002',
      'orderedPlace': 'Los Angeles',
      'amount': '\$1,299',
      'paymentStatus': 'Failed',
    },
    {
      'customer': 'Mike Wilson',
      'product': 'iPad Pro',
      'userId': 'USR003',
      'orderedPlace': 'Chicago',
      'amount': '\$899',
      'paymentStatus': 'Paid',
    },
    {
      'customer': 'Emily Davis',
      'product': 'AirPods Pro',
      'userId': 'USR004',
      'orderedPlace': 'Miami',
      'amount': '\$249',
      'paymentStatus': 'Paid',
    },
    {
      'customer': 'David Brown',
      'product': 'Apple Watch',
      'userId': 'USR005',
      'orderedPlace': 'Seattle',
      'amount': '\$399',
      'paymentStatus': 'Failed',
    },
    {
      'customer': 'Lisa Anderson',
      'product': 'Mac Studio',
      'userId': 'USR006',
      'orderedPlace': 'Boston',
      'amount': '\$1,999',
      'paymentStatus': 'Paid',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Orders',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: MaterialStateProperty.all(
                    Colors.grey.withOpacity(0.1),
                  ),
                  headingTextStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                    fontSize: 14,
                  ),
                  dataTextStyle: const TextStyle(
                    color: Color(0xFF374151),
                    fontSize: 13,
                  ),
                  columnSpacing: 24,
                  columns: const [
                    DataColumn(label: Text('Customer')),
                    DataColumn(label: Text('Product')),
                    DataColumn(label: Text('User ID')),
                    DataColumn(label: Text('Ordered Place')),
                    DataColumn(label: Text('Amount')),
                    DataColumn(label: Text('Payment Status')),
                    DataColumn(label: Text('Action')),
                  ],
                  rows: _orderData.map((order) {
                    return DataRow(
                      cells: [
                        DataCell(
                          SizedBox(
                            width: 120,
                            child: Text(
                              order['customer'],
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 140,
                            child: Text(
                              order['product'],
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 80,
                            child: Text(
                              order['userId'],
                              style: TextStyle(
                                color: Colors.blue.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 100,
                            child: Text(
                              order['orderedPlace'],
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 80,
                            child: Text(
                              order['amount'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF059669),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: order['paymentStatus'] == 'Paid'
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  order['paymentStatus'] == 'Paid'
                                      ? Icons.check
                                      : Icons.close,
                                  size: 16,
                                  color: order['paymentStatus'] == 'Paid'
                                      ? Colors.green
                                      : Colors.red,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  order['paymentStatus'],
                                  style: TextStyle(
                                    color: order['paymentStatus'] == 'Paid'
                                        ? Colors.green
                                        : Colors.red,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        DataCell(
                          ElevatedButton(
                            onPressed: () {
                              // Handle delivered action
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Order for ${order['customer']} marked as delivered',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Delivered',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
