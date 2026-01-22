import '../../domain/entity/product.dart';

class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final double cost;
  final int stockQuantity;
  final int soldQuantity;
  final String description;
  final String imageUrl;
  final String createdAt;
  final String updatedAt;
  final bool isActive;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.cost,
    required this.stockQuantity,
    required this.soldQuantity,
    required this.description,
    required this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      cost: (json['cost'] as num).toDouble(),
      stockQuantity: json['stockQuantity'] as int,
      soldQuantity: json['soldQuantity'] as int,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      isActive: json['isActive'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'cost': cost,
      'stockQuantity': stockQuantity,
      'soldQuantity': soldQuantity,
      'description': description,
      'imageUrl': imageUrl,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'isActive': isActive,
    };
  }

  Product toDomain() {
    return Product(
      id: id,
      name: name,
      description: description,
      price: price,
      category: category,
      status: isActive ? ProductStatus.active : ProductStatus.inactive,
      stockQuantity: stockQuantity,
      createdAt: DateTime.parse(createdAt),
      updatedAt: DateTime.parse(updatedAt),
      imageUrl: imageUrl.isNotEmpty ? imageUrl : null,
      tags: [],
    );
  }

  static ProductModel fromDomain(Product product) {
    return ProductModel(
      id: product.id,
      name: product.name,
      category: product.category,
      price: product.price,
      cost: 0.0, // Not available in domain
      stockQuantity: product.stockQuantity,
      soldQuantity: 0, // Not available in domain
      description: product.description,
      imageUrl: product.imageUrl ?? '',
      createdAt: product.createdAt.toIso8601String(),
      updatedAt: product.updatedAt.toIso8601String(),
      isActive: product.status == ProductStatus.active,
    );
  }
}
