import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../providers/dashboard/dashboard_providers.dart';
import '../../../domain/shared/shared.dart';

class RiverpodSalesRevenueLineChart extends ConsumerStatefulWidget {
  const RiverpodSalesRevenueLineChart({super.key});

  @override
  ConsumerState<RiverpodSalesRevenueLineChart> createState() =>
      _RiverpodSalesRevenueLineChartState();
}

class _RiverpodSalesRevenueLineChartState
    extends ConsumerState<RiverpodSalesRevenueLineChart> {
  ChartPeriodFilter selectedPeriod = ChartPeriodFilter.last30Days;

  @override
  Widget build(BuildContext context) {
    final chartDataAsync = ref.watch(salesChartDataProvider(
      period: selectedPeriod,
    ));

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
                  'Sales & Revenue',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                _buildPeriodDropdown(),
              ],
            ),
            const SizedBox(height: 24),
            chartDataAsync.when(
              data: (chartData) => _buildChart(chartData),
              loading: () => const SizedBox(
                height: 300,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stack) => SizedBox(
                height: 300,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, color: Colors.red, size: 48),
                      const SizedBox(height: 16),
                      Text('Error loading chart: $error'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => ref.refresh(
                          salesChartDataProvider(period: selectedPeriod),
                        ),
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

  Widget _buildPeriodDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<ChartPeriodFilter>(
          value: selectedPeriod,
          onChanged: (period) {
            if (period != null) {
              setState(() {
                selectedPeriod = period;
              });
            }
          },
          items: ChartPeriodFilter.values
              .where((period) => period != ChartPeriodFilter.custom)
              .map((period) {
            return DropdownMenuItem(
              value: period,
              child: Text(period.displayName),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildChart(dynamic chartData) {
    if (chartData?.salesData == null || chartData.salesData.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(
          child: Text(
            'No data available',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
            ),
          ),
        ),
      );
    }

    final salesData = chartData.salesData as List<dynamic>;
    final maxValue = salesData
        .map<double>((data) => [
              data.salesAmount as double,
              data.revenueAmount as double
            ].reduce((a, b) => a > b ? a : b))
        .reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 300,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: true,
            horizontalInterval: maxValue / 5,
            verticalInterval: 1,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: const Color(0xFFE5E7EB),
                strokeWidth: 1,
              );
            },
            getDrawingVerticalLine: (value) {
              return FlLine(
                color: const Color(0xFFE5E7EB),
                strokeWidth: 1,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: (double value, TitleMeta meta) {
                  if (value.toInt() >= 0 && value.toInt() < salesData.length) {
                    return Text(
                      _formatDate(salesData[value.toInt()].date),
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: maxValue / 5,
                getTitlesWidget: (double value, TitleMeta meta) {
                  return Text(
                    _formatCurrency(value),
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  );
                },
                reservedSize: 60,
              ),
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          minX: 0,
          maxX: salesData.length - 1.0,
          minY: 0,
          maxY: maxValue * 1.2,
          lineBarsData: [
            // Sales line
            LineChartBarData(
              spots: salesData.asMap().entries.map((entry) {
                return FlSpot(entry.key.toDouble(), entry.value.salesAmount);
              }).toList(),
              isCurved: true,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF3B82F6).withOpacity(0.8),
                  const Color(0xFF1E40AF),
                ],
              ),
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF3B82F6).withOpacity(0.3),
                    const Color(0xFF3B82F6).withOpacity(0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            // Revenue line
            LineChartBarData(
              spots: salesData.asMap().entries.map((entry) {
                return FlSpot(entry.key.toDouble(), entry.value.revenueAmount);
              }).toList(),
              isCurved: true,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF10B981).withOpacity(0.8),
                  const Color(0xFF047857),
                ],
              ),
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF10B981).withOpacity(0.3),
                    const Color(0xFF10B981).withOpacity(0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (List<LineBarSpot> touchedSpots) {
                return touchedSpots.map((LineBarSpot touchedSpot) {
                  final textStyle = TextStyle(
                    color:
                        touchedSpot.barIndex == 0 ? Colors.blue : Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  );
                  return LineTooltipItem(
                    '${touchedSpot.barIndex == 0 ? 'Sales' : 'Revenue'}: ${_formatCurrency(touchedSpot.y)}',
                    textStyle,
                  );
                }).toList();
              },
            ),
          ),
        ),
      ),
    );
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
    return '${months[date.month - 1]} ${date.day}';
  }

  String _formatCurrency(double value) {
    if (value >= 1000000) {
      return '\$${(value / 1000000).toStringAsFixed(1)}M';
    } else if (value >= 1000) {
      return '\$${(value / 1000).toStringAsFixed(1)}K';
    }
    return '\$${value.toStringAsFixed(0)}';
  }
}
