// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';
// import 'package:palma_store/feature/cart/data/model/cart_item_model.dart';

// import 'package:supabase_flutter/supabase_flutter.dart';

// part 'cart_state.dart';

// class CartCubit extends Cubit<CartState> {
//   CartCubit() : super(CartInitial());
//   final supabase = Supabase.instance.client;

//   Future<Map<String, dynamic>> getOrCreateCart(String userId) async {
//     final existingCart = await supabase
//         .from("carts")
//         .select()
//         .eq("user_id", userId)
//         .maybeSingle();

//     if (existingCart != null) return existingCart;
//     final newCart = await supabase
//         .from("carts")
//         .insert({"user_id": userId})
//         .select()
//         .maybeSingle();
//     return newCart!;
//   }

//   double calcTotalPrice(List<CartItemModel> items) {
//     return items.fold(
//       0,
//       (sum, items) => sum + (items.price * items.cartQuantity),
//     );
//   }

//   Future<void> getCartItem() async {
//     emit(CartLoading());
//     try {
//       final userId = supabase.auth.currentUser!.id;
//       final cart = await getOrCreateCart(userId);
//       final response = await supabase
//           .from("carts_items")
//           .select("""
// id,
// quantity,
// products(
// id,
// Name,
// Price,
// Quantity,
// Image
// )
// """)
//           .eq("cart_id", cart["id"]);
//       final List<dynamic> data = response as List<dynamic>;
//       final items = data.map((e) => CartItemModel.fromJson(e)).toList();
//       emit(CartSuccess(item: items, totalPrice: calcTotalPrice(items)));
//     } catch (e) {
//       emit(CartError(message: e.toString()));
//     }
//   }

//   Future<void> addToCart(int productId) async {
//     try {
//       final userId = supabase.auth.currentUser!.id;
//       final cart = await getOrCreateCart(userId);

//       // 1. نبحث في السلة: هل المنتج ده موجود فيها قبل كدة؟
//       final exisitingItem = await supabase
//           .from("carts_items")
//           .select()
//           .eq("cart_id", cart["id"])
//           .eq("product_id", productId)
//           .maybeSingle();

//       // 2. نجيب معلومات المنتج من جدول المنتجات الأصلي (عشان نشوف الكمية المتاحة)
//       final productData = await supabase
//           .from("products")
//           .select("Quantity") // تأكد إن الحرف Q كبير زي ما هو عندك في الداتابيز
//           .eq("id", productId)
//           .maybeSingle();

//       // نستخدم ?? 0 عشان لو الداتا null يحولها لصفر وميضربش أيرور
//       int stock = (productData != null && productData["Quantity"] != null)
//           ? productData["Quantity"] as int
//           : 0;

//       if (exisitingItem != null) {
//         // لو المنتج موجود في السلة، نزود الكمية بشرط متعديش المخزن
//         int currentQty = exisitingItem["quantity"] ?? 0;

//         if (currentQty < stock) {
//           await supabase
//               .from("carts_items")
//               .update({"quantity": currentQty + 1})
//               .eq("id", exisitingItem["id"]);
//         }
//       } else {
//         // لو مش موجود في السلة والمخزن فيه كمية، ضيفه لأول مرة
//         if (stock > 0) {
//           await supabase.from("carts_items").insert({
//             "cart_id": cart["id"],
//             "product_id": productId,
//             "quantity": 1,
//           });
//         }
//       }

//       // أهم خطوة: تحديث الشاشة بعد الإضافة
//       getCartItem();
//     } catch (e) {
//       // عشان تشوف الغلط في الـ Console
//       emit(CartError(message: e.toString()));
//     }
//   }

//   // Future<void> addToCart(int productId) async {
//   //   try {
//   //     final userId = supabase.auth.currentUser!.id;
//   //     final cart = await getOrCreateCart(userId);
//   //     final exsitingItem = await supabase
//   //         .from("carts_items")
//   //         .select(" id , quantity")
//   //         .eq("cart_id", cart["id"])
//   //         .eq("product_id", productId)
//   //         .maybeSingle();
//   //     final productInfo = await supabase
//   //         .from("products")
//   //         .select("Quantity")
//   //         .eq("id", productId)
//   //         .maybeSingle();
//   //     int stock = productInfo?["Quantity"] ?? 0;
//   //     if (exsitingItem != null) {
//   //       int currentQty = exsitingItem["quantity"] ?? 0;
//   //       if (currentQty >= stock) return;
//   //       await supabase
//   //           .from("carts_items")
//   //           .update({"quantity": currentQty + 1})
//   //           .eq("id", exsitingItem["id"]);
//   //     } else {
//   //       if (stock <= 0) return;
//   //       await supabase.from("carts_items").insert({
//   //         "cart_id": cart["id"],
//   //         "product_id": productId,
//   //         "quantity": 1,
//   //       });
//   //     }
//   //     // final product = await supabase
//   //     //     .from("carts_items")
//   //     //     .select("quantity")
//   //     //     .eq("product_id", productId)
//   //     //     .single();
//   //     // final availableItem = product["quantity"] as int;
//   //     // if (exsitingItem != null) {
//   //     //   if (exsitingItem["quantity"] >= availableItem) return;
//   //     //   await supabase
//   //     //       .from("carts_items")
//   //     //       .update({"quantity": exsitingItem["quantity"] + 1})
//   //     //       .eq("id", exsitingItem["id"]);
//   //     // } else {
//   //     //   if (availableItem <= 0) return;
//   //     //   await supabase.from("carts_items").insert({
//   //     //     "cart_id": cart["id"],
//   //     //     "product_id": productId,
//   //     //     "quantity": 1,
//   //     //   });
//   //     // }
//   //     getCartItem();
//   //   } catch (e) {
//   //     emit(CartError(message: e.toString()));
//   //   }
//   // }

//   Future<void> updateQuantity({
//     required String cartItemId,
//     required int quantity,
//   }) async {
//     if (state is! CartSuccess) return;

//     final currentState = state as CartSuccess;
//     final item = currentState.item.firstWhere((e) => e.id == cartItemId);

//     if (quantity > item.availableQuantity) return;

//     if (quantity <= 0) {
//       await removeItem(cartItemId);
//       return;
//     }

//     final updatedItems = currentState.item.map((e) {
//       if (e.id == cartItemId) {
//         return e.copyWith(cartQuantity: quantity);
//       }
//       return e;
//     }).toList();

//     emit(
//       CartSuccess(item: updatedItems, totalPrice: calcTotalPrice(updatedItems)),
//     );

//     await supabase
//         .from("carts_items")
//         .update({"quantity": quantity})
//         .eq("id", cartItemId);
//   }

//   Future<void> removeItem(String cartItemId) async {
//     if (state is! CartSuccess) return;

//     final currentState = state as CartSuccess;

//     final updatedItems = currentState.item
//         .where((e) => e.id != cartItemId)
//         .toList();
//     emit(
//       CartSuccess(item: updatedItems, totalPrice: calcTotalPrice(updatedItems)),
//     );
//     await supabase.from("carts_items").delete().eq("id", cartItemId);
//   }

//   Future<void> clearCart() async {
//     if (state is! CartSuccess) return;

//     emit(CartSuccess(item: [], totalPrice: 0));

//     final userId = supabase.auth.currentUser!.id;
//     final cart = await getOrCreateCart(userId);

//     await supabase.from("carts_items").delete().eq("cart_id", cart["id"]);
//   }
// }
// import 'package:bloc/bloc.dart';
// import 'package:palma_store/feature/cart/data/model/cart_model';
// import 'package:supabase_flutter/supabase_flutter.dart';
// // تأكد من مسارات الـ imports عندك

// import 'package:palma_store/feature/cart/cubit/cart/cart_state.dart';

// class CartCubit extends Cubit<CartState> {
//   final SupabaseClient supabase = Supabase.instance.client;

//   // حل مشكلة السطر 7
//   CartCubit() : super(CartState());

//   Future<void> addToCart(
//     int id, int selectedQuantity, {
//     required String variantId,
//     required int quantity, required int productId,
//   }) async {
//     try {
//       final userId = supabase.auth.currentUser!.id;

//       // 1. التأكد من وجود سلة نشطة
//       var cartRes = await supabase
//           .from('carts')
//           .select()
//           .eq('user_id', userId)
//           .eq('status', 'active')
//           .maybeSingle();

//       String cartId;
//       if (cartRes == null) {
//         final newCart = await supabase
//             .from('carts')
//             .insert({'user_id': userId})
//             .select()
//             .single();
//         cartId = newCart['id'];
//       } else {
//         cartId = cartRes['id'];
//       }

//       // 2. إضافة المنتج (حل مشكلة سطر 39)
//       await supabase.from('cart_items').insert({
//         'cart_id': cartId,
//         'variant_id': variantId,
//         'quantity': quantity,
//       });

//       getCartItem();
//     } catch (e) {
//       // هنا state ستعمل لأننا داخل الكلاس
//       emit(CartState(cart: state.cart, error: e.toString()));
//     }
//   }

//   Future<void> getCartItem() async {
//     // حل مشكلة سطر 44
//     emit(CartState(cart: state.cart, isLoading: true));
//     try {
//       final res = await supabase
//           .from('carts')
//           .select('''
//         *,
//         cart_items (
//           *,
//           product_variants (
//             *,
//             products (*)
//           )
//         )
//       ''')
//           .eq('status', 'active')
//           .single();

//       emit(CartState(cart: CartModel.fromJson(res), isLoading: false));
//     } catch (e) {
//       emit(CartState(cart: state.cart, error: e.toString(), isLoading: false));
//     }
//   }

// ignore_for_file: avoid_print

// }
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final SupabaseClient supabase = Supabase.instance.client;

  CartCubit() : super(CartInitial());

  // دالة الإضافة للسلة (اللي ناقصة عندك في الصورة)
  Future<void> addToCart({
    required int productId,
    required int quantity,
    String? variantId,
  }) async {
    try {
      emit(CartLoading());

      final userId = supabase.auth.currentUser?.id;
      if (userId == null) {
        emit(CartError("Please login first"));
        return;
      }

      // إضافة أو تحديث المنتج في السلة بالسوبابيز
      await supabase.from('carts').upsert({
        'user_id': userId,
        'product_id': productId,
        'quantity': quantity,
        'variant_id': variantId != null && variantId.isNotEmpty
            ? variantId
            : null,
      });

      emit(CartActionSuccess("Added to Palma Cart successfully!"));

      // تحديث بيانات السلة بالكامل بعد الإضافة
      getCartItems();
    } catch (e) {
      emit(CartError("Failed to add: ${e.toString()}"));
    }
  }

  // دالة جلب منتجات السلة وحساب الإجمالي
  Future<void> getCartItems() async {
    try {
      emit(CartLoading());

      // جلب البيانات مع التأكد من الـ Join
      final data = await supabase
          .from('carts') // تأكد إن اسم الجدول carts بالجمع زي الـ Policy
          .select('*, products(name, price, image_url)');

      double total = 0;

      // تحويل البيانات وحساب الإجمالي بدقة
      for (var item in data) {
        // الوصول للسعر جوه الماب بتاعة products
        final productData = item['products'] as Map<String, dynamic>;
        double price = (productData['price'] as num).toDouble();
        int qty = item['quantity'] as int;

        total += price * qty;
      }

      // إرسال البيانات للـ UI
      // ملاحظة: تأكد إن الـ CartLoaded بيستقبل (data) اللي هي List<Map>
      emit(CartLoaded(cartItems: data, totalPrice: total));
    } catch (e) {
      print("Cart Fetch Error: $e");
      emit(CartError(e.toString()));
    }
  }
}
