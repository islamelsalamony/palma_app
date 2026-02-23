// part of 'cart_cubit.dart';

// @immutable
// abstract class CartState {}

// class CartInitial extends CartState {}

// class CartLoading extends CartState {}

// class CartSuccess extends CartState {
//   final List<CartItemModel> item;
//   final double totalPrice;
//   CartSuccess({required this.item, required this.totalPrice});
// }

// class CartError extends CartState {
//   final String message;
//   CartError({required this.message});
// }
// import 'package:palma_store/feature/cart/data/model/cart_model';

// class CartState {
//   final CartModel? cart;
//   final bool isLoading;
//   final String? error;

//   CartState({this.cart, this.isLoading = false, this.error});
// }

// class CartInitial extends CartState {}

// class CartLoading extends CartState {}

// class CartLoaded extends CartState {
//   final List<dynamic> cartItems;
//   final double totalPrice;

//   CartLoaded({required this.cartItems, required this.totalPrice});
// }

// class CartActionSuccess extends CartState {
//   final String message;
//   CartActionSuccess(this.message);
// }

// class CartError extends CartState {
//   final String message;
//   CartError(this.message);
// }
// feature/cart/cubit/cart_state.dart

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  // بنستخدم List<dynamic> لأن دي نتيجة الـ select اللي في الـ Cubit عندك
  final List<dynamic> cartItems;
  final double totalPrice;

  CartLoaded({required this.cartItems, required this.totalPrice});
}

class CartActionSuccess extends CartState {
  final String message;
  CartActionSuccess(this.message);
}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}
