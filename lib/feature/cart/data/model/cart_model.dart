// import 'cart_item_model.dart';
// class CartModel {
//   final String id;
//   final String userId;
//   final String status;
//   final List<CartItemModel> items;

//   CartModel({
//     required this.id,
//     required this.userId,
//     required this.status,
//     required this.items,
//   });

//   // حساب إجمالي السلة برمجياً
//   double get totalPrice {
//     return items.fold(0, (sum, item) {
//     return sum + ((item.product?.price ?? 0) * item.quantity);
//   });

//   factory CartModel.fromJson(Map<String, dynamic> json) {
//     return CartModel(
//       id: json['id'],
//       userId: json['user_id'],
//       status: json['status'] ?? 'active',
//       items: (json['cart_items'] as List? ?? [])
//           .map((i) => CartItemModel.fromJson(i as Map<String,dynamic>))
//           .toList(),
//     );
//   }
// }
import 'cart_item_model.dart'; 

class CartModel {
  final String id;
  final String userId;
  final String status;
  final List<CartItemModel> items;

  CartModel({
    required this.id,
    required this.userId,
    required this.status,
    required this.items,
  });

  // حساب الإجمالي - تأكد إن القوس مقفول هنا
  double get totalPrice {
    return items.fold(0, (sum, item) {
      return sum + ((item.product?.price ?? 0) * item.quantity);
    });
  } // <--- القوس ده كان ناقص أو في مكان غلط

  // الـ Factory لازم يكون بره الـ totalPrice وجوه الكلاس
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      status: json['status'] ?? 'active',
      items: (json['cart_items'] as List? ?? [])
          .map((i) => CartItemModel.fromJson(i as Map<String, dynamic>))
          .toList(),
    );
  }
} // <--- نهاية الكلاس