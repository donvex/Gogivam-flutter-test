import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/shared/chart_types.dart';

part 'chart_filter_provider.g.dart';

@riverpod
class ChartFilter extends _$ChartFilter {
  @override
  ChartPeriodFilter build() {
    return ChartPeriodFilter.today;
  }

  void setPeriod(ChartPeriodFilter period) {
    state = period;
  }
}
