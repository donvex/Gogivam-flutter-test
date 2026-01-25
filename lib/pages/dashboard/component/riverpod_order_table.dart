import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/providers.dart';

class RiverpodOrderTable extends ConsumerWidget {
  const RiverpodOrderTable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(recentOrdersProvider(limit: 10));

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Orders',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () =>
                          ref.refresh(recentOrdersProvider(limit: 10)),
                      icon: const Icon(Icons.refresh),
                      tooltip: 'Refresh orders',
                    ),
                    TextButton.icon(
                      onPressed: () {
                        // TODO: Navigate to full orders page
                      },
                      icon: const Icon(Icons.visibility, size: 16),
                      label: const Text('View All'),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            ordersAsync.when(
              data: (orders) => _buildOrderTable(context, orders),
              loading: () => const SizedBox(
                height: 400,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stack) => SizedBox(
                height: 400,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, color: Colors.red, size: 48),
                      const SizedBox(height: 16),
                      Text('Error loading orders: $error'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () =>
                            ref.refresh(recentOrdersProvider(limit: 10)),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderTable(BuildContext context, List<dynamic> orders) {
    if (orders.isEmpty) {
      return const SizedBox(
        height: 400,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined,
                  color: Color(0xFF6B7280), size: 64),
              SizedBox(height: 16),
              Text(
                'No orders found',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF6B7280),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Take only first 10 orders for dashboard display
    final displayOrders = orders.take(10).toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        width: MediaQuery.of(context).size.width > 1200
            ? MediaQuery.of(context).size.width - 100
            : 1000,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(
            const Color(0xFFF9FAFB),
          ),
          columns: const [
            DataColumn(
              label: Text(
                'Customer',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'Product',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'User ID',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'Location',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'Amount',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
              numeric: true,
            ),
            DataColumn(
              label: Text(
                'Status',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
            ),
            DataColumn(
              label: Text(
                'Date',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
            ),
          ],
          rows: displayOrders.map((order) {
            return DataRow(
              cells: [
                DataCell(
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor:
                            _getStatusColor(order.paymentStatus.toString())
                                .withOpacity(0.1),
                        child: Text(
                          order.customer.substring(0, 1).toUpperCase(),
                          style: TextStyle(
                            color:
                                _getStatusColor(order.paymentStatus.toString()),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          order.customer,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1F2937),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                DataCell(
                  Text(
                    order.product,
                    style: const TextStyle(color: Color(0xFF6B7280)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                DataCell(
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      order.userId,
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ),
                DataCell(
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: Colors.grey.shade500,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        order.orderedPlace,
                        style: const TextStyle(color: Color(0xFF6B7280)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                DataCell(
                  Text(
                    '\$${order.amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF059669),
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(order.paymentStatus.toString())
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getStatusDisplayName(order.paymentStatus.toString()),
                      style: TextStyle(
                        color: _getStatusColor(order.paymentStatus.toString()),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                DataCell(
                  Text(
                    _formatDate(order.orderDate),
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    // Handle enum-like status format (e.g., "paymentStatus.paid")
    final statusValue = status.toLowerCase().contains('.')
        ? status.toLowerCase().split('.').last
        : status.toLowerCase();

    switch (statusValue) {
      case 'completed':
      case 'paid':
      case 'paymentcompleted':
        return const Color(0xFF059669); // Green for paid/completed
      case 'pending':
      case 'paymentpending':
        return const Color(0xFFF59E0B); // Orange for pending
      case 'failed':
      case 'cancelled':
      case 'paymentfailed':
        return const Color(0xFFDC2626); // Red for failed/cancelled
      case 'processing':
        return const Color(0xFF3B82F6); // Blue for processing
      default:
        return const Color(0xFF6B7280); // Gray for unknown status
    }
  }

  String _getStatusDisplayName(String status) {
    // Handle enum-like status format (e.g., "paymentStatus.paid")
    final statusValue = status.toLowerCase().contains('.')
        ? status.toLowerCase().split('.').last
        : status.toLowerCase();

    switch (statusValue) {
      case 'paymentcompleted':
      case 'completed':
      case 'paid':
        return 'Paid';
      case 'paymentpending':
      case 'pending':
        return 'Pending';
      case 'paymentfailed':
      case 'failed':
        return 'Failed';
      case 'cancelled':
        return 'Cancelled';
      case 'processing':
        return 'Processing';
      default:
        return statusValue.replaceAll('payment', '').isEmpty
            ? statusValue
            : statusValue.replaceAll('payment', '');
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
