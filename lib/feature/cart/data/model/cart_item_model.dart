// class CartItemModel {
//   final String id;
//   final int productId;
//   final String name;
//   final num price;
//   final String image;
//   final int availableQuantity;
//   final int cartQuantity;

//   CartItemModel({
//     required this.id,
//     required this.productId,
//     required this.name,
//     required this.price,
//     required this.image,
//     required this.availableQuantity,
//     required this.cartQuantity,
//   });
//   factory CartItemModel.fromJson(Map<String, dynamic> json) {
//     // 1. فك لغز المنتج (سواء جاي Map أو List)
//     dynamic productData = json["products"];
//     Map<String, dynamic> p = {};

//     if (productData is List && productData.isNotEmpty) {
//       p = productData.first;
//     } else if (productData is Map<String, dynamic>) {
//       p = productData;
//     }

//     // 2. القراءة بذكاء (بيجرب الكبير والصغير)
//     return CartItemModel(
//       id: json["id"] ?? 0,
//       productId: p["id"] ?? 0,
//       // بيجرب الاسم بكل حالاته
//       name: p["Name"] ?? p["name"] ?? 'Unknown Product',
//       // بيجرب السعر بكل حالاته ويحوله لـ double
//       price: (p["Price"] ?? p["price"] ?? 0).toDouble(),
//       // بيجرب الصورة بكل حالاتها
//       image: p["Image"] ?? p["image"] ?? '',
//       availableQuantity: p["Quantity"] ?? p["quantity"] ?? 0,
//       cartQuantity: json["quantity"] ?? 0,
//     );
//   }
//   // factory CartItemModel.fromJson(Map<String, dynamic> json) {
//   //   // 1. التعامل مع بيانات المنتج بمرونة
//   //   dynamic productData = json["products"];
//   //   Map<String, dynamic> product = {};

//   //   if (productData is List && productData.isNotEmpty) {
//   //     product = productData.first; // لو جاية لستة خد أول عنصر
//   //   } else if (productData is Map<String, dynamic>) {
//   //     product = productData; // لو جاية ماب استخدمها علطول
//   //   }
//   //   return CartItemModel(
//   //     id: json["id"] ?? 0,
//   //     productId: product["id"] ?? 0,
//   //     name: json['Name'] ?? 'No Name',
//   //     price: (json['Price'] ?? 0).toDouble(),
//   //     image: json['Image'] ?? '',
//   //     availableQuantity: json["Quantity"] ?? 0,
//   //     cartQuantity: product["Quantity"] ?? 0,
//   //   );
//   // }
//   CartItemModel copyWith({int? cartQuantity}) {
//     return CartItemModel(
//       id: id,
//       productId: productId,
//       name: name,
//       price: price,
//       image: image,
//       availableQuantity: availableQuantity,
//       cartQuantity: cartQuantity ?? this.cartQuantity,
//     );
//   }
// }
import 'package:palma_store/feature/home/data/models/product_model.dart';
import 'package:palma_store/feature/home/data/models/product_variant_model.dart';

class CartItemModel {
  final String id;
  final String cartId;
  final String variantId;
  final int quantity;
  final ProductVariantModel? variant; // تفاصيل المقاس واللون
  final ProductModel? product; // تفاصيل المنتج نفسه (الاسم والصورة)

  CartItemModel({
    required this.id,
    required this.cartId,
    required this.variantId,
    required this.quantity,
    this.variant,
    this.product,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      cartId: json['cart_id'],
      variantId: json['variant_id'],
      quantity: json['quantity'],
      // لو عامل Join مع الـ variants والـ products في الـ query
      variant: json['product_variants'] != null
          ? ProductVariantModel.fromJson(json['product_variants'])
          : null,
      product: json['product_variants']?['products'] != null
          ? ProductModel.fromJson(json['product_variants']['products'])
          : null,
    );
  }

  get price => null;

  get cartQuantity => null;

  num? get availableQuantity => null;

  copyWith({required int cartQuantity}) {}
}
