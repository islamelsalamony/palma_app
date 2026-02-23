// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';
import 'package:palma_store/core/widgets/custom_buttom.dart';
import 'package:palma_store/favorite/cubit/favorite_cubit.dart';
import 'package:palma_store/feature/cart/cubit/cart/cart_cubit.dart';
import 'package:palma_store/feature/home/data/models/product_model.dart';
import 'package:palma_store/feature/home/presentation/widgets/color_selector.dart';
import 'package:palma_store/feature/home/presentation/widgets/quantity_selector.dart';
import 'package:palma_store/feature/home/presentation/widgets/size_selector.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int selectedQuantity = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryoffwhite,
      appBar: AppBar(backgroundColor: AppColors.primaryoffwhite),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: AppColors.primaryoffwhite,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 6,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),

                    child: Image.network(
                      widget.product.imageUrl,
                      width: 370,
                      height: 500,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                          color: AppColors.primaryoffwhite,
                          size: 20,
                        ),
                        onPressed: () {
                          // دي اللي بتبعت البيانات لسوبابيز فعلياً
                          context.read<FavoriteCubit>().toggleFavorite(
                            widget.product.id,
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${widget.product.price}",
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.green,
                        ),
                      ),
                      QuantitySelector(
                        onQuantityChanged: (newQuantity) {
                          // السطر ده هو "الخلاصة" اللي هيحدث السعر تحت
                          setState(() {
                            selectedQuantity = newQuantity;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Description:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(widget.product.description),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      SizedBox(width: 5),
                      Text(
                        "${widget.product.rating} (${widget.product.reviewsCount} reviews)",
                        style: AppStyles.description.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7.0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: SizeSelector(sizes: ["S", "M", "L", "XL"]),
                        ),

                        const Expanded(flex: 1, child: ColorSelector()),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  CustomButton(
                    onPressed: () {
                      context.read<CartCubit>().addToCart(
                        productId: widget.product.id,
                        quantity: selectedQuantity,
                      ); // هنا هتمرر الـ productId والكمية اللي اختارها المستخدم
                    },
                    text:
                        "Add to Cart | \$${(widget.product.price * selectedQuantity).toStringAsFixed(2)}",
                    radius: 90,
                    color: AppColors.primaryGreen,
                    style: AppStyles.headlineStyle.copyWith(
                      fontSize: 16,
                      color: AppColors.primaryoffwhite,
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
