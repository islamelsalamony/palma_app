// // import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:palma_store/core/theme/app_colors.dart';
// import 'package:palma_store/core/theme/app_styles.dart'; // تأكد من استيراد الستايلات
// import 'package:palma_store/core/widgets/custom_buttom.dart';
// import 'package:palma_store/feature/cart/cubit/cart/cart_cubit.dart';
// import 'package:palma_store/feature/cart/cubit/cart/cart_state.dart';

// class CartScreen extends StatelessWidget {
//   const CartScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Cart"),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             onPressed: () {
//               // تأكد إن عندك Function اسمها clearCart في الـ Cubit
//               // BlocProvider.of<CartCubit>(context).clearCart();
//             },
//             icon: const Icon(Icons.cleaning_services_outlined),
//           ),
//         ],
//       ),
//       body: BlocBuilder<CartCubit, CartState>(
//         builder: (context, state) {
//           // 1. حالة التحميل
//           if (state.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           // 2. حالة الخطأ
//           if (state.error != null) {
//             return Center(child: Text(state.error!));
//           }

//           // 3. حالة السلة الفاضية
//           final cart = state.cart;
//           if (cart == null || cart.items.isEmpty) {
//             return const Center(child: Text("Cart is empty"));
//           }

//           // 4. عرض محتويات السلة (Success)
//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: cart.items.length,
//                     itemBuilder: (context, index) {
//                       final item = cart.items[index];
//                       // لاحظ هنا الوصول للبيانات عن طريق الروابط اللي عملناها في الموديل
//                       final product = item.product;
//                       final variant = item.variant;

//                       return ListTile(
//                         leading: Image.network(
//                           product?.imageUrl ?? '',
//                           height: 50,
//                           width: 50,
//                           errorBuilder: (context, error, stackTrace) =>
//                               const Icon(Icons.image_not_supported),
//                         ),
//                         title: Text(
//                           product?.name ?? "Unknown Product",
//                           style: AppStyles.iconStyleHead,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         subtitle: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "${product?.price} EGP",
//                               style: AppStyles.iconStyleMid,
//                             ),
//                             // إضافة المقاس واللون لأنه براند ملابس
//                             Text(
//                               "Size: ${variant?.size} | Color: ${variant?.color}",
//                               style: AppStyles.iconStyleMid,
//                             ),
//                           ],
//                         ),
//                         trailing: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             IconButton(
//                               onPressed: () {
//                                 // تعديل الكمية
//                               },
//                               icon: const Icon(Icons.remove),
//                             ),
//                             Text(item.quantity.toString()),
//                             IconButton(
//                               onPressed: () {
//                                 // زيادة الكمية
//                               },
//                               icon: const Icon(Icons.add),
//                             ),
//                             IconButton(
//                               onPressed: () {
//                                 // حذف العنصر
//                               },
//                               icon: const Icon(
//                                 Icons.delete,
//                                 color: AppColors.primaryGreen,
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 CustomButton(
//                   onPressed: () {},
//                   radius: 20,
//                   // استخدام الـ Getter اللي عملناه في الـ CartModel لحساب السعر
//                   text:
//                       "Total Price = ${cart.totalPrice.toStringAsFixed(2)} EGP",
//                   color: AppColors.primaryGreen,
//                   style: AppStyles.textButtonOffWhite,
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
