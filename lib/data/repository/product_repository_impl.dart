import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/entity/product.dart';
import '../../domain/repository/product_repository.dart';
import '../model/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  List<ProductModel>? _cachedProducts;

  Future<List<ProductModel>> _loadProducts() async {
    if (_cachedProducts != null) return _cachedProducts!;

    try {
      final String jsonString =
          await rootBundle.loadString('lib/data/source/mock_products.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> productsJson = jsonData['products'] as List<dynamic>;

      _cachedProducts = productsJson
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedProducts!;
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  @override
  Future<List<Product>> getAllProducts({
    ProductStatus? status,
    String? category,
    int? limit,
    int? offset,
  }) async {
    final products = await _loadProducts();
    List<Product> result = products.map((model) => model.toDomain()).toList();

    // Filter by status if provided
    if (status != null) {
      result = result.where((product) => product.status == status).toList();
    }

    // Filter by category if provided
    if (category != null) {
      result = result
          .where((product) =>
              product.category.toLowerCase() == category.toLowerCase())
          .toList();
    }

    // Apply offset and limit
    if (offset != null && offset > 0) {
      result = result.skip(offset).toList();
    }
    if (limit != null && limit > 0) {
      result = result.take(limit).toList();
    }

    return result;
  }

  @override
  Future<Product?> getProductById(String productId) async {
    final products = await _loadProducts();
    final productModel =
        products.where((model) => model.id == productId).firstOrNull;

    return productModel?.toDomain();
  }

  @override
  Future<List<Product>> getProductsByCategory(String category) async {
    final products = await _loadProducts();
    return products
        .where(
            (model) => model.category.toLowerCase() == category.toLowerCase())
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Product>> getProductsByStatus(ProductStatus status) async {
    final products = await _loadProducts();
    final isActive = status == ProductStatus.active;
    return products
        .where((model) => model.isActive == isActive)
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Product>> getLowStockProducts() async {
    const int lowStockThreshold = 20;
    final products = await _loadProducts();
    return products
        .where((model) =>
            model.stockQuantity <= lowStockThreshold && model.stockQuantity > 0)
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Product>> getOutOfStockProducts() async {
    final products = await _loadProducts();
    return products
        .where((model) => model.stockQuantity == 0)
        .map((model) => model.toDomain())
        .toList();
  }

  @override
  Future<List<Product>> getTopSellingProducts({int limit = 10}) async {
    final products = await _loadProducts();
    final sortedProducts = products.map((model) => model.toDomain()).toList()
      ..sort((a, b) => b.stockQuantity
          .compareTo(a.stockQuantity)); // Using stock as proxy for sales

    return sortedProducts.take(limit).toList();
  }

  @override
  Future<int> getTotalProductsCount() async {
    final products = await _loadProducts();
    return products.length;
  }

  @override
  Future<Map<ProductStatus, int>> getProductsCountByStatus() async {
    final products = await _loadProducts();
    final Map<ProductStatus, int> statusCount = {};

    for (final status in ProductStatus.values) {
      final isActive = status == ProductStatus.active;
      statusCount[status] =
          products.where((model) => model.isActive == isActive).length;
    }

    return statusCount;
  }

  @override
  Future<Map<String, int>> getProductsCountByCategory() async {
    final products = await _loadProducts();
    final Map<String, int> categoryCount = {};

    for (final product in products) {
      categoryCount[product.category] =
          (categoryCount[product.category] ?? 0) + 1;
    }

    return categoryCount;
  }

  @override
  Future<double> getTotalInventoryValue() async {
    final products = await _loadProducts();
    double total = 0.0;
    for (final product in products) {
      total += product.price * product.stockQuantity;
    }
    return total;
  }

  @override
  Future<int> getLowStockAlertsCount() async {
    const int lowStockThreshold = 20;
    final products = await _loadProducts();
    return products
        .where((model) =>
            model.stockQuantity <= lowStockThreshold && model.stockQuantity > 0)
        .length;
  }

  @override
  Future<List<String>> getProductCategories() async {
    final products = await _loadProducts();
    final Set<String> categories =
        products.map((product) => product.category).toSet();
    return categories.toList();
  }
}
