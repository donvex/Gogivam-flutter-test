import '../entity/product.dart';

abstract class ProductRepository {
  /// Fetches all products with optional filtering
  Future<List<Product>> getAllProducts({
    ProductStatus? status,
    String? category,
    int? limit,
    int? offset,
  });

  /// Fetches a product by ID
  Future<Product?> getProductById(String productId);

  /// Fetches products by category
  Future<List<Product>> getProductsByCategory(String category);

  /// Fetches products by status
  Future<List<Product>> getProductsByStatus(ProductStatus status);

  /// Fetches low stock products
  Future<List<Product>> getLowStockProducts();

  /// Fetches out of stock products
  Future<List<Product>> getOutOfStockProducts();

  /// Fetches top selling products
  Future<List<Product>> getTopSellingProducts({int limit = 10});

  /// Gets total products count
  Future<int> getTotalProductsCount();

  /// Gets products count by status
  Future<Map<ProductStatus, int>> getProductsCountByStatus();

  /// Gets products count by category
  Future<Map<String, int>> getProductsCountByCategory();

  /// Gets total inventory value
  Future<double> getTotalInventoryValue();

  /// Gets low stock alerts count
  Future<int> getLowStockAlertsCount();

  /// Gets product categories list
  Future<List<String>> getProductCategories();
}
