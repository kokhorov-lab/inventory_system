class Product {
  final String id;
  final String sku;
  final String name;
  final double costPrice;
  final double sellingPrice;
  final int stockQuantity;
  final int minStockLevel;

  const Product({
    required this.id,
    required this.sku,
    required this.name,
    required this.costPrice,
    required this.sellingPrice,
    required this.stockQuantity,
    this.minStockLevel = 5,
  });

  bool get isLowStock => stockQuantity <= minStockLevel;

  Product copyWith({
    String? name,
    double? costPrice,
    double? sellingPrice,
    int? stockQuantity,
    int? minStockLevel,
  }) {
    return Product(
      id: id,
      sku: sku,
      name: name ?? this.name,
      costPrice: costPrice ?? this.costPrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      minStockLevel: minStockLevel ?? this.minStockLevel,
    );
  }
}