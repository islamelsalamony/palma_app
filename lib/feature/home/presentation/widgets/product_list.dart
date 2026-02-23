import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';
import 'package:palma_store/favorite/cubit/favorite_cubit.dart';
import 'package:palma_store/favorite/cubit/favorite_state.dart';
import 'package:palma_store/feature/home/data/models/product_model.dart';
import 'package:palma_store/feature/home/presentation/screens/product_details.dart';

class NewProductList extends StatelessWidget {
  final List<ProductModel> products;

  const NewProductList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(child: Text("No products available")); //
    }

    return SizedBox(
      height: 300,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemBuilder: (context, index) {
          final product = products[index]; //

          return BlocBuilder<FavoriteCubit, FavoriteState>(
            builder: (context, state) {
              // تحديد حالة المفضلات
              bool isFavorite = false;
              if (state is FavoriteLoaded) {
                isFavorite = state.favoriteItems.any(
                  (item) => item['product_id'] == product.id,
                );
              }

              return GestureDetector(
                onTap: () {
                  // الانتقال لصفحة التفاصيل عند الضغط على أي مكان في الكارت
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ProductDetailsScreen(product: product),
                    ),
                  );
                },
                child: Container(
                  width: 160,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryoffwhite,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          // صورة المنتج
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(15),
                            ),
                            child: Image.network(
                              product.imageUrl,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.broken_image, size: 30),
                            ),
                          ),
                          // زرار المفضلات (IconButton)
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Container(
                              width: 35,
                              height: 35,
                              decoration: BoxDecoration(
                                color: isFavorite
                                    ? AppColors.primaryoffwhite
                                    : AppColors.primaryGreen,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: Icon(
                                  Icons.favorite,
                                  color: isFavorite
                                      ? AppColors.primaryGreen
                                      : AppColors.primaryoffwhite,
                                  size: 20,
                                ),
                                onPressed: () {
                                  // تنفيذ التبديل في المفضلات فقط دون فتح التفاصيل
                                  context.read<FavoriteCubit>().toggleFavorite(
                                    product.id,
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "\$${product.price}",
                                  style: TextStyle(
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      "${product.rating}",
                                      style: AppStyles.description.copyWith(
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
