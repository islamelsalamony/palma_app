class ProductVariantModel {
  final String id; // UUID
  final int productId;
  final String size;
  final String color;
  final int stock;

  ProductVariantModel({
    required this.id,
    required this.productId,
    required this.size,
    required this.color,
    required this.stock,
  });

  factory ProductVariantModel.fromJson(Map<String, dynamic> json) {
    return ProductVariantModel(
      id: json['id'],
      productId: json['product_id'],
      size: json['size'] ?? '',
      color: json['color'] ?? '',
      stock: json['stock_quantity'] ?? 0,
    );
  }
}
