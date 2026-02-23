// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:palma_store/core/theme/app_colors.dart';
// import 'package:palma_store/core/theme/app_styles.dart';
// import 'package:palma_store/feature/home/data/models/product_model.dart';
// import 'package:palma_store/feature/cart/cubit/cart/cart_cubit.dart';

// class CustomProductCard extends StatelessWidget {
//   final ProductModel product;
//   const CustomProductCard({super.key, required this.product});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 160,
//       height: 190, // زودت الطول شوية عشان الداتا تاخد راحتها
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           // ignore: deprecated_member_use
//           color: AppColors.secondaryText.withOpacity(0.3),
//         ), // خليت الحواف ألطف
//       ),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: SizedBox(
//                 width: 80,
//                 height: 80,
//                 // تأمين الصورة: لو الرابط فاضي يعرض لوجو التطبيق أو صورة افتراضية
//                 child: product.imageUrl.isNotEmpty
//                     ? Image.network(
//                         product.imageUrl,
//                         errorBuilder: (context, error, stackTrace) =>
//                             Icon(Icons.image_not_supported),
//                       )
//                     : Icon(Icons.image_not_supported),
//               ),
//             ),
//             SizedBox(height: 10),
//             // تأمين الاسم: لو null يعرض نص افتراضي
//             Text(
//               product.name.isEmpty ? "No Name" : product.name,
//               style: AppStyles.iconStyleHead,
//               maxLines: 1,
//               overflow:
//                   TextOverflow.ellipsis, // عشان لو الاسم طويل ميبوظش الكارت
//             ),
//             Spacer(), // بيزق السعر والزرار لتحت عشان يكونوا في سوا واحد
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("${product.price} EGP", style: AppStyles.iconStyleHead),
//                 Container(
//                   width: 35,
//                   height: 35,
//                   decoration: BoxDecoration(
//                     color: AppColors.primaryGreen,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: IconButton(
//                     padding: EdgeInsets.zero,
//                     onPressed: () {
//                       BlocProvider.of<CartCubit>(context).addToCart(
//                         productId: product.id,
//                         quantity: 1,
//                       );
//                     },
//                     icon: Icon(
//                       Icons.add,
//                       color: AppColors
//                           .primaryoffwhite, // غيرت اللون للأبيض عشان يظهر فوق الأخضر
//                       size: 20,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_colors.dart';

class CustomProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String? imageUrl;
  final VoidCallback onTap;

  const CustomProductCard({
    super.key,
    required this.name,
    required this.price,
    this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // عرض الصورة
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
                child: imageUrl != null
                    ? Image.network(
                        imageUrl!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, size: 50),
                      )
                    : const Center(child: Icon(Icons.image, size: 50)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$$price",
                    style: TextStyle(
                      color:
                          AppColors.primaryGreen, // لون السعر من الثيم الخاص بك
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
