class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final ProductStatus status;
  final int stockQuantity;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? imageUrl;
  final List<String> tags;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.status,
    required this.stockQuantity,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
    this.tags = const [],
  });

  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    ProductStatus? status,
    int? stockQuantity,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    List<String>? tags,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      status: status ?? this.status,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      tags: tags ?? this.tags,
    );
  }

  bool get isInStock => stockQuantity > 0;
  bool get isLowStock => stockQuantity > 0 && stockQuantity <= 10;
  bool get isOutOfStock => stockQuantity == 0;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.price == price &&
        other.category == category &&
        other.status == status &&
        other.stockQuantity == stockQuantity &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.imageUrl == imageUrl &&
        other.tags.toString() == tags.toString();
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      description,
      price,
      category,
      status,
      stockQuantity,
      createdAt,
      updatedAt,
      imageUrl,
      tags,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, description: $description, price: $price, category: $category, status: $status, stockQuantity: $stockQuantity, createdAt: $createdAt, updatedAt: $updatedAt, imageUrl: $imageUrl, tags: $tags)';
  }
}

enum ProductStatus {
  active,
  inactive,
  discontinued,
  draft;

  String get displayName {
    switch (this) {
      case ProductStatus.active:
        return 'Active';
      case ProductStatus.inactive:
        return 'Inactive';
      case ProductStatus.discontinued:
        return 'Discontinued';
      case ProductStatus.draft:
        return 'Draft';
    }
  }
}
