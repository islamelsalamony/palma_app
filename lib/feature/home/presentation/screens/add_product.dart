// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:palma_store/core/theme/app_colors.dart';
// import 'package:palma_store/core/theme/app_styles.dart';
// import 'package:palma_store/core/widgets/custom_buttom.dart';
// import 'package:palma_store/core/widgets/custom_text_field.dart';
// import 'package:palma_store/feature/home/cubit/product_cubit.dart';
// import 'package:palma_store/feature/home/cubit/product_state.dart';

// class AddProduct extends StatelessWidget {
//   final productNameController = TextEditingController();
//   final productPriceController = TextEditingController();
//   final productSizeController = TextEditingController();
//   final productQuantityController = TextEditingController();
//   // final productCategoryController = TextEditingController();
//   final productImageController = TextEditingController();
//   final productReviewsController = TextEditingController();
//   final productDetailsController = TextEditingController();
//   final productCategoryIdController = TextEditingController();
//   final productIsExclusiveController = TextEditingController();
//   final formKey = GlobalKey<FormState>();

//   AddProduct({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Add Product")),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(15.0),
//           child: BlocConsumer<ProductCubit, ProductState>(
//             listener: (context, state) {
//               if (state is AddProduct) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("Product added succefully")),
//                 );
//                 Navigator.of(context).pop();
//               }
//               if (state is ProductError) {
//                 ScaffoldMessenger.of(
//                   context,
//                 ).showSnackBar(SnackBar(content: Text(state.message)));
//               }
//             },
//             builder: (context, state) {
//               return Form(
//                 key: formKey,
//                 child: Column(
//                   spacing: 15,
//                   children: [
//                     CustomTextField(
//                       controller: productNameController,
//                       hintText: " Text Enter Your Product",
//                       labelText: "Product Name",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     CustomTextField(
//                       controller: productPriceController,
//                       hintText: " Number Enter Your Price",
//                       labelText: "Product Price",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     CustomTextField(
//                       controller: productSizeController,
//                       hintText: " Text Enter Your Product Size",
//                       labelText: "Product Size",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     CustomTextField(
//                       controller: productQuantityController,
//                       hintText: " Number Enter Your Product Quantity",
//                       labelText: "Product Quantity",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     // CustomTextField(
//                     //   controller: productCategoryController,
//                     //   hintText: " Text Enter Your Product Category",
//                     //   labelText: "Product Category",
//                     //   labelStyle: AppStyles.description.copyWith(
//                     //     fontSize: 16,
//                     //     color: AppColors.secondaryText,
//                     //   ),
//                     // ),
//                     CustomTextField(
//                       controller: productImageController,
//                       hintText: " Text Enter Your Product Image ",
//                       labelText: "Product Image",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     CustomTextField(
//                       controller: productReviewsController,
//                       hintText: " Number Enter Your Product Reviews",
//                       labelText: "Product Reviews",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     CustomTextField(
//                       controller: productDetailsController,
//                       hintText: " Text Enter Your Product Details",
//                       labelText: "Product Details",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     CustomTextField(
//                       controller: productCategoryIdController,
//                       hintText: " Number Enter Your Product Category ID",
//                       labelText: "Product Category ID",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     CustomTextField(
//                       controller: productIsExclusiveController,
//                       hintText: " Boolean Enter Your Product Is Exclusive",
//                       labelText: "Product Is Exclusive",
//                       labelStyle: AppStyles.description.copyWith(
//                         fontSize: 16,
//                         color: AppColors.secondaryText,
//                       ),
//                     ),
//                     SizedBox(height: 50),
//                     state is ProductLoading
//                         ? CircularProgressIndicator()
//                         : CustomButton(
//                             onPressed: () {
//                               if (formKey.currentState!.validate()) {
//                                 BlocProvider.of<ProductCubit>(
//                                   context,
//                                 ).addProduct(
//                                   name: productNameController.text,
//                                   price: productPriceController.text,

//                                   size: productSizeController.text,
//                                   image: productImageController.text,
//                                   quantity: int.parse(
//                                     productQuantityController.text,
//                                   ),
//                                   details: productDetailsController.text,
//                                   categoryId: productCategoryIdController.text,

//                                   isExclusive: true, // ممكن تعدلها حسب الحاجة
//                                   // categoryId: 1, // ضيف رقم القسم لو متاح عندك
//                                 );
//                               }
//                             },
//                             text: "Add Product",
//                             radius: 30,
//                             color: AppColors.primaryGreen,
//                             style: AppStyles.textButtonOffWhite.copyWith(
//                               fontSize: 20,
//                             ),
//                           ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';
import 'package:palma_store/core/widgets/custom_buttom.dart';
import 'package:palma_store/core/widgets/custom_text_field.dart';
import 'package:palma_store/feature/home/cubit/product_cubit.dart';
import 'package:palma_store/feature/home/cubit/product_state.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  // وضعنا الـ Controllers داخل State عشان نضمن استقرارهم
  final productNameController = TextEditingController();
  final productPriceController = TextEditingController();
  final productSizeController = TextEditingController();
  final productQuantityController = TextEditingController();
  final productImageController = TextEditingController();
  final productDetailsController = TextEditingController();
  final productCategoryIdController = TextEditingController();
  final productIsExclusiveController = TextEditingController();
  final productIsBestSellingController = TextEditingController();
  final productRatingController = TextEditingController();
  final productReviewsCountController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // تنظيف الـ memory
    productNameController.dispose();
    productPriceController.dispose();
    productSizeController.dispose();
    productQuantityController.dispose();
    productImageController.dispose();
    productDetailsController.dispose();
    productCategoryIdController.dispose();
    productIsExclusiveController.dispose();
    productIsBestSellingController.dispose();
    productRatingController.dispose();
    productReviewsCountController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryoffwhite,
      appBar: AppBar(
        title: const Text("Add New Product"),
        backgroundColor: AppColors.primaryoffwhite,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: BlocConsumer<ProductCubit, ProductState>(
            listener: (context, state) {
              // التصحيح: بنسمع لحالة الـ Loaded اللي معناها إن الإضافة تمت وحدثنا الداتا
              if (state is ProductLoaded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Success! Product added to Pocket Journal"),
                  ),
                );
                Navigator.of(context).pop(); // نرجع للـ Home
              }
              if (state is ProductError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Error: ${state.message}"),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) {
              return Form(
                key: formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      controller: productNameController,
                      hintText: "Enter Product Name",
                      labelText: "Product Name",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productPriceController,
                      hintText: "Enter Price",
                      labelText: "Price",
                      // كود إضافي لو الـ TextField بيدعم الـ KeyboardType
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productSizeController,
                      hintText: "e.g. Small, Medium, Large",
                      labelText: "Product Size",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productQuantityController,
                      hintText: "Enter Stock Quantity",
                      labelText: "Quantity",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productImageController,
                      hintText: "Paste Image URL here",
                      labelText: "Image URL",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productDetailsController,
                      hintText: "Enter Product Description",
                      labelText: "Details",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productCategoryIdController,
                      hintText: "Enter Category ID (e.g. 1)",
                      labelText: "Category ID",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productRatingController,
                      hintText: "Enter Rating (e.g. 4.5)",
                      labelText: "Product Rating",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productReviewsCountController,
                      hintText: "Enter Reviews Count (e.g. 150)",
                      labelText: "Reviews Count",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productIsExclusiveController,
                      hintText: "true or false",
                      labelText: "Is Exclusive",
                    ),
                    const SizedBox(height: 15),
                    CustomTextField(
                      controller: productIsBestSellingController,
                      hintText: "true or false",
                      labelText: "Is Best Selling",
                    ),

                    const SizedBox(height: 40),

                    state is ProductLoading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                // إرسال البيانات للـ Cubit مع تأمين الـ Null
                                context.read<ProductCubit>().addProduct(
                                  name: productNameController.text,
                                  price: productPriceController.text,
                                  image: productImageController.text,
                                  details: productDetailsController.text,
                                  categoryId: productCategoryIdController.text,
                                  size: productSizeController.text,
                                  quantity:
                                      int.tryParse(
                                        productQuantityController.text,
                                      ) ??
                                      0,
                                  isExclusive:
                                      productIsExclusiveController.text ==
                                      "true",
                                  isBestSelling:
                                      productIsBestSellingController.text ==
                                      "true",
                                  rating:
                                      double.tryParse(
                                        productRatingController.text,
                                      ) ??
                                      5.0,
                                  reviewsCount:
                                      int.tryParse(
                                        productReviewsCountController.text,
                                      ) ??
                                      0,
                                );
                              }
                            },
                            text: "Save Product",
                            radius: 12,
                            color: AppColors.primaryGreen,
                            style: AppStyles.textButtonOffWhite.copyWith(
                              fontSize: 18,
                            ),
                          ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
