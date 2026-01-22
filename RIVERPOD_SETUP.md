# Riverpod Dependency Injection Setup

This project uses Riverpod for state management and dependency injection, following clean architecture principles.

## 🏗️ Project Structure

```
lib/
├── domain/
│   ├── entity/          # Business entities
│   ├── repository/      # Repository interfaces
│   ├── use-case/       # Business logic use cases
│   └── shared/         # Shared types (ChartPeriodFilter, etc.)
├── providers/
│   ├── repository_providers.dart    # Repository DI providers
│   ├── use_case_providers.dart     # Use case DI providers
│   ├── dashboard/
│   │   └── dashboard_providers.dart # Dashboard state providers
│   └── providers.dart              # Main exports
└── widgets/
    └── dashboard/
        └── riverpod_dashboard_widgets.dart  # Example widgets
```

## 🚀 Getting Started

### 1. Install Dependencies

Dependencies are already added to `pubspec.yaml`:
- `flutter_riverpod`: State management and DI
- `riverpod_annotation`: Annotations for code generation
- `riverpod_generator`: Code generation
- `build_runner`: Build tool

### 2. Generate Code (when needed)

When you add new annotated providers, run:
```bash
flutter packages pub run build_runner build
```

## 🔧 Provider Architecture

### Repository Providers (`repository_providers.dart`)
```dart
@Riverpod(keepAlive: true)
OrderRepository orderRepository(OrderRepositoryRef ref) {
  // TODO: Replace with actual implementation
  throw UnimplementedError('OrderRepository implementation not yet created');
}
```

### Use Case Providers (`use_case_providers.dart`)
```dart
@riverpod
GetOrdersUseCase getOrdersUseCase(GetOrdersUseCaseRef ref) {
  final orderRepo = ref.watch(orderRepositoryProvider);
  return GetOrdersUseCase(orderRepo);
}
```

### State Providers (`dashboard_providers.dart`)
```dart
@riverpod
class DashboardMetrics extends _$DashboardMetrics {
  @override
  FutureOr<List<Metric>> build() async {
    final useCase = ref.read(getMetricsUseCaseProvider);
    return await useCase.getDashboardMetrics();
  }

  Future<void> refresh() async {
    // Refresh logic
  }
}
```

## 📱 Usage in Widgets

### Basic Consumer Widget
```dart
class MyDashboardWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricsAsync = ref.watch(dashboardMetricsProvider);
    
    return metricsAsync.when(
      data: (metrics) => _buildMetrics(metrics),
      loading: () => CircularProgressIndicator(),
      error: (error, stack) => Text('Error: $error'),
    );
  }
}
```

### Interacting with Providers
```dart
// Refresh data
ref.read(dashboardMetricsProvider.notifier).refresh();

// Update chart period
ref.read(salesChartDataProvider().notifier).updatePeriod(ChartPeriodFilter.last7Days);

// Listen to changes
ref.listen(dashboardMetricsProvider, (previous, next) {
  // Handle state changes
});
```

## 🎯 Chart Period Filtering

The dashboard supports filtering charts by periods:

```dart
enum ChartPeriodFilter {
  last7Days,    // 7 days
  last15Days,   // 15 days
  last30Days,   // 30 days
  custom;       // Custom date range
}

// Usage
ref.read(salesChartDataProvider().notifier).updatePeriod(ChartPeriodFilter.last7Days);
```

## 🔄 Provider Types

### 1. Repository Providers
- `keepAlive: true` - Singleton instances
- Will be replaced with actual implementations when data layer is created

### 2. Use Case Providers
- Depend on repository providers
- Automatically dispose when not used

### 3. State Providers
- Manage async data state
- Provide loading, error, and success states
- Support refresh and update operations

## 📋 Implementation Checklist

### ✅ Completed
- [x] Riverpod dependencies added
- [x] Provider structure created
- [x] Repository DI providers
- [x] Use case DI providers  
- [x] Dashboard state providers
- [x] Chart period filtering
- [x] Example widgets
- [x] ProviderScope wrapper in main.dart

### 🔄 Next Steps (when implementing data layer)
- [ ] Replace repository providers with actual implementations
- [ ] Add error handling providers
- [ ] Add caching providers
- [ ] Add network state providers
- [ ] Generate provider files (`flutter packages pub run build_runner build`)

## 💡 Benefits of This Setup

1. **Clean Architecture**: Clear separation between domain, data, and presentation
2. **Testability**: Easy to mock providers in tests
3. **Type Safety**: Full type safety with code generation
4. **Performance**: Automatic disposal and caching
5. **Maintainability**: Centralized dependency management
6. **Hot Reload**: State preserved during hot reload

## 🔍 Debugging

Use Riverpod Inspector for debugging:
```dart
// Add this to main.dart for debug builds
void main() {
  runApp(
    ProviderScope(
      observers: [
        if (kDebugMode) // Only in debug mode
          RiverpodLogger(), // Custom logger if needed
      ],
      child: MyApp(),
    ),
  );
}
```

This setup provides a robust foundation for your Flutter clean architecture project with Riverpod dependency injection.