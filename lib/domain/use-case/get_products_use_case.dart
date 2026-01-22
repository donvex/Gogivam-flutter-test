import '../entity/product.dart';
import '../repository/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository _productRepository;

  const GetProductsUseCase(this._productRepository);

  /// Gets all products with optional filtering
  Future<List<Product>> getAllProducts({
    ProductStatus? status,
    String? category,
    int? limit,
    int? offset,
  }) async {
    try {
      return await _productRepository.getAllProducts(
        status: status,
        category: category,
        limit: limit,
        offset: offset,
      );
    } catch (e) {
      throw ProductException('Failed to load products: ${e.toString()}');
    }
  }

  /// Gets product by ID
  Future<Product?> getProductById(String productId) async {
    try {
      return await _productRepository.getProductById(productId);
    } catch (e) {
      throw ProductException('Failed to load product: ${e.toString()}');
    }
  }

  /// Gets products by category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      return await _productRepository.getProductsByCategory(category);
    } catch (e) {
      throw ProductException(
          'Failed to load products by category: ${e.toString()}');
    }
  }

  /// Gets inventory alerts (low stock and out of stock products)
  Future<InventoryAlerts> getInventoryAlerts() async {
    try {
      final lowStockProducts = await _productRepository.getLowStockProducts();
      final outOfStockProducts =
          await _productRepository.getOutOfStockProducts();

      return InventoryAlerts(
        lowStockProducts: lowStockProducts,
        outOfStockProducts: outOfStockProducts,
      );
    } catch (e) {
      throw ProductException(
          'Failed to load inventory alerts: ${e.toString()}');
    }
  }

  /// Gets top selling products
  Future<List<Product>> getTopSellingProducts({int limit = 10}) async {
    try {
      return await _productRepository.getTopSellingProducts(limit: limit);
    } catch (e) {
      throw ProductException(
          'Failed to load top selling products: ${e.toString()}');
    }
  }

  /// Gets product analytics
  Future<ProductAnalytics> getProductAnalytics() async {
    try {
      final totalCount = await _productRepository.getTotalProductsCount();
      final statusCounts = await _productRepository.getProductsCountByStatus();
      final categoryCounts =
          await _productRepository.getProductsCountByCategory();
      final totalInventoryValue =
          await _productRepository.getTotalInventoryValue();
      final lowStockAlertsCount =
          await _productRepository.getLowStockAlertsCount();

      return ProductAnalytics(
        totalProducts: totalCount,
        statusCounts: statusCounts,
        categoryCounts: categoryCounts,
        totalInventoryValue: totalInventoryValue,
        lowStockAlertsCount: lowStockAlertsCount,
      );
    } catch (e) {
      throw ProductException(
          'Failed to load product analytics: ${e.toString()}');
    }
  }

  /// Gets product categories
  Future<List<String>> getProductCategories() async {
    try {
      return await _productRepository.getProductCategories();
    } catch (e) {
      throw ProductException(
          'Failed to load product categories: ${e.toString()}');
    }
  }

  /// Gets product inventory summary
  Future<InventorySummary> getInventorySummary() async {
    try {
      final allProducts = await _productRepository.getAllProducts();
      final activeProducts =
          allProducts.where((p) => p.status == ProductStatus.active).toList();
      final inStockProducts = activeProducts.where((p) => p.isInStock).toList();
      final lowStockProducts =
          activeProducts.where((p) => p.isLowStock).toList();
      final outOfStockProducts =
          activeProducts.where((p) => p.isOutOfStock).toList();

      final totalStockValue = inStockProducts.fold(
          0.0, (sum, product) => sum + (product.price * product.stockQuantity));

      return InventorySummary(
        totalProducts: allProducts.length,
        activeProducts: activeProducts.length,
        inStockProducts: inStockProducts.length,
        lowStockProducts: lowStockProducts.length,
        outOfStockProducts: outOfStockProducts.length,
        totalStockValue: totalStockValue,
      );
    } catch (e) {
      throw ProductException(
          'Failed to load inventory summary: ${e.toString()}');
    }
  }
}

class InventoryAlerts {
  final List<Product> lowStockProducts;
  final List<Product> outOfStockProducts;

  const InventoryAlerts({
    required this.lowStockProducts,
    required this.outOfStockProducts,
  });

  bool get hasAlerts =>
      lowStockProducts.isNotEmpty || outOfStockProducts.isNotEmpty;
  int get totalAlerts => lowStockProducts.length + outOfStockProducts.length;

  List<Product> get allAlerts => [...lowStockProducts, ...outOfStockProducts];
}

class ProductAnalytics {
  final int totalProducts;
  final Map<ProductStatus, int> statusCounts;
  final Map<String, int> categoryCounts;
  final double totalInventoryValue;
  final int lowStockAlertsCount;

  const ProductAnalytics({
    required this.totalProducts,
    required this.statusCounts,
    required this.categoryCounts,
    required this.totalInventoryValue,
    required this.lowStockAlertsCount,
  });

  int get activeProductsCount => statusCounts[ProductStatus.active] ?? 0;
  int get inactiveProductsCount => statusCounts[ProductStatus.inactive] ?? 0;
  int get discontinuedProductsCount =>
      statusCounts[ProductStatus.discontinued] ?? 0;
  int get draftProductsCount => statusCounts[ProductStatus.draft] ?? 0;

  double get activeProductsPercentage =>
      totalProducts > 0 ? (activeProductsCount / totalProducts) * 100 : 0;

  bool get hasLowStockIssues => lowStockAlertsCount > 0;

  String get mostPopularCategory {
    if (categoryCounts.isEmpty) return 'None';
    return categoryCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }
}

class InventorySummary {
  final int totalProducts;
  final int activeProducts;
  final int inStockProducts;
  final int lowStockProducts;
  final int outOfStockProducts;
  final double totalStockValue;

  const InventorySummary({
    required this.totalProducts,
    required this.activeProducts,
    required this.inStockProducts,
    required this.lowStockProducts,
    required this.outOfStockProducts,
    required this.totalStockValue,
  });

  double get stockAvailabilityPercentage =>
      activeProducts > 0 ? (inStockProducts / activeProducts) * 100 : 0;

  double get lowStockPercentage =>
      activeProducts > 0 ? (lowStockProducts / activeProducts) * 100 : 0;

  double get outOfStockPercentage =>
      activeProducts > 0 ? (outOfStockProducts / activeProducts) * 100 : 0;

  bool get hasStockIssues => lowStockProducts > 0 || outOfStockProducts > 0;
}

class ProductException implements Exception {
  final String message;
  const ProductException(this.message);

  @override
  String toString() => 'ProductException: $message';
}
