// class ProductModel {
//   final int id;
//   final String name;
//   final String size;
//   final String details;
//   final num price;
//   final String category;
//   final String image;
//   final int reviews;
//   final DateTime createdAt;
//   final int quantity;
//   ProductModel({
//     required this.id,
//     required this.name,
//     required this.size,
//     required this.details,
//     required this.price,
//     required this.category,
//     required this.image,
//     required this.reviews,
//     required this.createdAt,
//     required this.quantity,
//   });
//   factory ProductModel.fromJson(Map<String, dynamic> json) {
//     return ProductModel(
//       id: json['id'] ?? 0,
//       name: json['Name'] ?? "unKnown",
//       size: json['Size'] ?? '',
//       details: json['Details'] ?? '',
//       price: (json['Price'] ?? 0).toDouble(),
//       category: json['Category'] ?? '',
//       image: json['Image'] ?? 'NOT-FOUND',
//       reviews: json['Review'] ?? 0,
//       createdAt: json['created_at'] != null
//           ? DateTime.parse(json['created_at'])
//           : DateTime.now(),
//       quantity: json['Quantity'] ?? 0,
//     );
//   }
// }

// class ProductModel {
//   final int id;
//   final String name;
//   final String description;
//   final double price;
//   final double? discountPrice;
//   final String imageUrl;
//   final int categoryId;
//   final List<ProductVariantModel> variants;

//   ProductModel({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.price,
//     this.discountPrice,
//     required this.imageUrl,
//     required this.categoryId,
//     required this.variants,
//   });

//   factory ProductModel.fromJson(Map<String, dynamic> json) {
//     return ProductModel(
//       id: json['id'] ?? 0,
//       // بنجرب كل الاحتمالات عشان لو الاسم متسيف غلط في السوبابيز
//       name: (json['name'] ?? json['product_name'] ?? 'No Name').toString(),
//       description: (json['description'] ?? json['details'] ?? '').toString(),
//       price: (json['price'] ?? 0).toDouble(),
//       discountPrice: json['discount_price'] != null
//           ? (json['discount_price'] as num).toDouble()
//           : null,
//       // تأكد إن اسم العمود في السوبابيز image_url
//       imageUrl: (json['image_url'] ?? 'https://via.placeholder.com/150')
//           .toString(),
//       categoryId: json['category_id'] ?? 0,
//       variants: (json['product_variants'] as List? ?? [])
//           .map((v) => ProductVariantModel.fromJson(v))
//           .toList(),
//     );
//   }
// }
class ProductModel {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final int categoryId;
  final double rating;
  final int reviewsCount;
  final bool isExclusive;
  final bool bestSelling;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
    required this.rating,
    required this.reviewsCount,
    this.isExclusive = false,
    this.bestSelling = false,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'No Name',
      description: json['description'] ?? 'No Description',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['image_url'] ?? '',
      categoryId: json['category_id'] ?? 1,
      isExclusive: json['is_exclusive'] ?? false,
      bestSelling: json['best_selling'] ?? false,
      rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
      reviewsCount: (json['reviews_count'] as num?)?.toInt() ?? 0,
    );
  }
}
