import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../providers/dashboard/dashboard_providers.dart';
import '../../../domain/shared/shared.dart';

class RiverpodSalesBarChart extends ConsumerStatefulWidget {
  const RiverpodSalesBarChart({super.key});

  @override
  ConsumerState<RiverpodSalesBarChart> createState() =>
      _RiverpodSalesBarChartState();
}

class _RiverpodSalesBarChartState extends ConsumerState<RiverpodSalesBarChart> {
  ChartPeriodFilter selectedPeriod = ChartPeriodFilter.last30Days;

  @override
  Widget build(BuildContext context) {
    final chartDataAsync = ref.watch(countrySalesChartDataProvider(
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
                  'Sales by Country',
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
                          countrySalesChartDataProvider(
                            period: selectedPeriod,
                          ),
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
    if (chartData?.countrySales == null || chartData.countrySales.isEmpty) {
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

    final countrySalesData = chartData.countrySales as List<dynamic>;
    final maxValue = countrySalesData
        .map<double>((data) => data.salesAmount as double)
        .reduce((a, b) => a > b ? a : b);

    // Take top 6 countries for better display
    final topCountries = countrySalesData.take(6).toList();

    return SizedBox(
      height: 300,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxValue * 1.2,
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                String country;
                try {
                  country = topCountries[group.x.toInt()].countryName;
                } catch (e) {
                  country = 'Country ${group.x.toInt() + 1}';
                }
                return BarTooltipItem(
                  '$country\\n',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: _formatCurrency(rod.toY),
                      style: TextStyle(
                        color: rod.color ?? Colors.yellow,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                );
              },
            ),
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
                getTitlesWidget: (double value, TitleMeta meta) {
                  if (value.toInt() >= 0 &&
                      value.toInt() < topCountries.length) {
                    final countryName = topCountries[value.toInt()].countryName;
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        _getCountryAbbreviation(countryName),
                        style: const TextStyle(
                          color: Color(0xFF6B7280),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 30,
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
          barGroups: topCountries.asMap().entries.map((entry) {
            return BarChartGroupData(
              x: entry.key,
              barRods: [
                BarChartRodData(
                  toY: entry.value.salesAmount,
                  gradient: LinearGradient(
                    colors: [
                      _getCountryColor(entry.key).withOpacity(0.8),
                      _getCountryColor(entry.key),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  width: 20,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(6),
                  ),
                ),
              ],
            );
          }).toList(),
          gridData: FlGridData(
            show: true,
            drawHorizontalLine: true,
            horizontalInterval: maxValue / 5,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: const Color(0xFFE5E7EB),
                strokeWidth: 1,
              );
            },
            drawVerticalLine: false,
          ),
        ),
      ),
    );
  }

  String _getCountryAbbreviation(String countryName) {
    final abbreviations = {
      'United States': 'US',
      'United Kingdom': 'UK',
      'Germany': 'DE',
      'France': 'FR',
      'Canada': 'CA',
      'Australia': 'AU',
      'Japan': 'JP',
      'Brazil': 'BR',
      'Italy': 'IT',
      'Spain': 'ES',
      'Netherlands': 'NL',
      'Sweden': 'SE',
    };
    return abbreviations[countryName] ??
        countryName.substring(0, 2).toUpperCase();
  }

  Color _getCountryColor(int index) {
    final colors = [
      const Color(0xFF3B82F6), // Blue
      const Color(0xFF10B981), // Green
      const Color(0xFFF59E0B), // Amber
      const Color(0xFFEF4444), // Red
      const Color(0xFF8B5CF6), // Purple
      const Color(0xFFF97316), // Orange
    ];
    return colors[index % colors.length];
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
