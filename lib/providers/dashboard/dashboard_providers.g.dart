// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dashboardDataProviderHash() =>
    r'437b71dd273b976a71aea399ad229fd3a481c6ae';

/// See also [DashboardDataProvider].
@ProviderFor(DashboardDataProvider)
final dashboardDataProviderProvider = AutoDisposeAsyncNotifierProvider<
    DashboardDataProvider, domain.DashboardData>.internal(
  DashboardDataProvider.new,
  name: r'dashboardDataProviderProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dashboardDataProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DashboardDataProvider
    = AutoDisposeAsyncNotifier<domain.DashboardData>;
String _$recentOrdersHash() => r'e87a853f45ca9d94f7356384d6e387f622b15ef0';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$RecentOrders
    extends BuildlessAutoDisposeAsyncNotifier<List<domain.Order>> {
  late final int limit;

  FutureOr<List<domain.Order>> build({
    int limit = 10,
  });
}

/// See also [RecentOrders].
@ProviderFor(RecentOrders)
const recentOrdersProvider = RecentOrdersFamily();

/// See also [RecentOrders].
class RecentOrdersFamily extends Family<AsyncValue<List<domain.Order>>> {
  /// See also [RecentOrders].
  const RecentOrdersFamily();

  /// See also [RecentOrders].
  RecentOrdersProvider call({
    int limit = 10,
  }) {
    return RecentOrdersProvider(
      limit: limit,
    );
  }

  @override
  RecentOrdersProvider getProviderOverride(
    covariant RecentOrdersProvider provider,
  ) {
    return call(
      limit: provider.limit,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recentOrdersProvider';
}

/// See also [RecentOrders].
class RecentOrdersProvider extends AutoDisposeAsyncNotifierProviderImpl<
    RecentOrders, List<domain.Order>> {
  /// See also [RecentOrders].
  RecentOrdersProvider({
    int limit = 10,
  }) : this._internal(
          () => RecentOrders()..limit = limit,
          from: recentOrdersProvider,
          name: r'recentOrdersProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$recentOrdersHash,
          dependencies: RecentOrdersFamily._dependencies,
          allTransitiveDependencies:
              RecentOrdersFamily._allTransitiveDependencies,
          limit: limit,
        );

  RecentOrdersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.limit,
  }) : super.internal();

  final int limit;

  @override
  FutureOr<List<domain.Order>> runNotifierBuild(
    covariant RecentOrders notifier,
  ) {
    return notifier.build(
      limit: limit,
    );
  }

  @override
  Override overrideWith(RecentOrders Function() create) {
    return ProviderOverride(
      origin: this,
      override: RecentOrdersProvider._internal(
        () => create()..limit = limit,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        limit: limit,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<RecentOrders, List<domain.Order>>
      createElement() {
    return _RecentOrdersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecentOrdersProvider && other.limit == limit;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, limit.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecentOrdersRef
    on AutoDisposeAsyncNotifierProviderRef<List<domain.Order>> {
  /// The parameter `limit` of this provider.
  int get limit;
}

class _RecentOrdersProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<RecentOrders,
        List<domain.Order>> with RecentOrdersRef {
  _RecentOrdersProviderElement(super.provider);

  @override
  int get limit => (origin as RecentOrdersProvider).limit;
}

String _$dashboardMetricsHash() => r'fd1edac4fab64b41844a79e28ff5b882970ece9f';

/// See also [DashboardMetrics].
@ProviderFor(DashboardMetrics)
final dashboardMetricsProvider = AutoDisposeAsyncNotifierProvider<
    DashboardMetrics, List<domain.Metric>>.internal(
  DashboardMetrics.new,
  name: r'dashboardMetricsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dashboardMetricsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DashboardMetrics = AutoDisposeAsyncNotifier<List<domain.Metric>>;
String _$salesChartDataProviderHash() =>
    r'8d4b6ad79aeaddf709550bcc987a2661db60a9c0';

abstract class _$SalesChartDataProvider
    extends BuildlessAutoDisposeAsyncNotifier<sales_uc.SalesChartData> {
  late final ChartPeriodFilter period;

  FutureOr<sales_uc.SalesChartData> build({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
  });
}

/// See also [SalesChartDataProvider].
@ProviderFor(SalesChartDataProvider)
const salesChartDataProviderProvider = SalesChartDataProviderFamily();

/// See also [SalesChartDataProvider].
class SalesChartDataProviderFamily
    extends Family<AsyncValue<sales_uc.SalesChartData>> {
  /// See also [SalesChartDataProvider].
  const SalesChartDataProviderFamily();

  /// See also [SalesChartDataProvider].
  SalesChartDataProviderProvider call({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
  }) {
    return SalesChartDataProviderProvider(
      period: period,
    );
  }

  @override
  SalesChartDataProviderProvider getProviderOverride(
    covariant SalesChartDataProviderProvider provider,
  ) {
    return call(
      period: provider.period,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'salesChartDataProviderProvider';
}

/// See also [SalesChartDataProvider].
class SalesChartDataProviderProvider
    extends AutoDisposeAsyncNotifierProviderImpl<SalesChartDataProvider,
        sales_uc.SalesChartData> {
  /// See also [SalesChartDataProvider].
  SalesChartDataProviderProvider({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
  }) : this._internal(
          () => SalesChartDataProvider()..period = period,
          from: salesChartDataProviderProvider,
          name: r'salesChartDataProviderProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$salesChartDataProviderHash,
          dependencies: SalesChartDataProviderFamily._dependencies,
          allTransitiveDependencies:
              SalesChartDataProviderFamily._allTransitiveDependencies,
          period: period,
        );

  SalesChartDataProviderProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.period,
  }) : super.internal();

  final ChartPeriodFilter period;

  @override
  FutureOr<sales_uc.SalesChartData> runNotifierBuild(
    covariant SalesChartDataProvider notifier,
  ) {
    return notifier.build(
      period: period,
    );
  }

  @override
  Override overrideWith(SalesChartDataProvider Function() create) {
    return ProviderOverride(
      origin: this,
      override: SalesChartDataProviderProvider._internal(
        () => create()..period = period,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        period: period,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<SalesChartDataProvider,
      sales_uc.SalesChartData> createElement() {
    return _SalesChartDataProviderProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SalesChartDataProviderProvider && other.period == period;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, period.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SalesChartDataProviderRef
    on AutoDisposeAsyncNotifierProviderRef<sales_uc.SalesChartData> {
  /// The parameter `period` of this provider.
  ChartPeriodFilter get period;
}

class _SalesChartDataProviderProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<SalesChartDataProvider,
        sales_uc.SalesChartData> with SalesChartDataProviderRef {
  _SalesChartDataProviderProviderElement(super.provider);

  @override
  ChartPeriodFilter get period =>
      (origin as SalesChartDataProviderProvider).period;
}

String _$countrySalesChartDataProviderHash() =>
    r'692b83d69759e4578a5104d7a366f1cb028694d4';

abstract class _$CountrySalesChartDataProvider
    extends BuildlessAutoDisposeAsyncNotifier<
        country_uc.CountrySalesChartData> {
  late final ChartPeriodFilter period;
  late final int? limit;

  FutureOr<country_uc.CountrySalesChartData> build({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
    int? limit = 10,
  });
}

/// See also [CountrySalesChartDataProvider].
@ProviderFor(CountrySalesChartDataProvider)
const countrySalesChartDataProviderProvider =
    CountrySalesChartDataProviderFamily();

/// See also [CountrySalesChartDataProvider].
class CountrySalesChartDataProviderFamily
    extends Family<AsyncValue<country_uc.CountrySalesChartData>> {
  /// See also [CountrySalesChartDataProvider].
  const CountrySalesChartDataProviderFamily();

  /// See also [CountrySalesChartDataProvider].
  CountrySalesChartDataProviderProvider call({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
    int? limit = 10,
  }) {
    return CountrySalesChartDataProviderProvider(
      period: period,
      limit: limit,
    );
  }

  @override
  CountrySalesChartDataProviderProvider getProviderOverride(
    covariant CountrySalesChartDataProviderProvider provider,
  ) {
    return call(
      period: provider.period,
      limit: provider.limit,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'countrySalesChartDataProviderProvider';
}

/// See also [CountrySalesChartDataProvider].
class CountrySalesChartDataProviderProvider
    extends AutoDisposeAsyncNotifierProviderImpl<CountrySalesChartDataProvider,
        country_uc.CountrySalesChartData> {
  /// See also [CountrySalesChartDataProvider].
  CountrySalesChartDataProviderProvider({
    ChartPeriodFilter period = ChartPeriodFilter.last30Days,
    int? limit = 10,
  }) : this._internal(
          () => CountrySalesChartDataProvider()
            ..period = period
            ..limit = limit,
          from: countrySalesChartDataProviderProvider,
          name: r'countrySalesChartDataProviderProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$countrySalesChartDataProviderHash,
          dependencies: CountrySalesChartDataProviderFamily._dependencies,
          allTransitiveDependencies:
              CountrySalesChartDataProviderFamily._allTransitiveDependencies,
          period: period,
          limit: limit,
        );

  CountrySalesChartDataProviderProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.period,
    required this.limit,
  }) : super.internal();

  final ChartPeriodFilter period;
  final int? limit;

  @override
  FutureOr<country_uc.CountrySalesChartData> runNotifierBuild(
    covariant CountrySalesChartDataProvider notifier,
  ) {
    return notifier.build(
      period: period,
      limit: limit,
    );
  }

  @override
  Override overrideWith(CountrySalesChartDataProvider Function() create) {
    return ProviderOverride(
      origin: this,
      override: CountrySalesChartDataProviderProvider._internal(
        () => create()
          ..period = period
          ..limit = limit,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        period: period,
        limit: limit,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<CountrySalesChartDataProvider,
      country_uc.CountrySalesChartData> createElement() {
    return _CountrySalesChartDataProviderProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CountrySalesChartDataProviderProvider &&
        other.period == period &&
        other.limit == limit;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, period.hashCode);
    hash = _SystemHash.combine(hash, limit.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CountrySalesChartDataProviderRef
    on AutoDisposeAsyncNotifierProviderRef<country_uc.CountrySalesChartData> {
  /// The parameter `period` of this provider.
  ChartPeriodFilter get period;

  /// The parameter `limit` of this provider.
  int? get limit;
}

class _CountrySalesChartDataProviderProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<
        CountrySalesChartDataProvider, country_uc.CountrySalesChartData>
    with CountrySalesChartDataProviderRef {
  _CountrySalesChartDataProviderProviderElement(super.provider);

  @override
  ChartPeriodFilter get period =>
      (origin as CountrySalesChartDataProviderProvider).period;
  @override
  int? get limit => (origin as CountrySalesChartDataProviderProvider).limit;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
