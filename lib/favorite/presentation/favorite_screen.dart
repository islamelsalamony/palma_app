import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/favorite/cubit/favorite_cubit.dart';
import 'package:palma_store/favorite/cubit/favorite_state.dart';
// تأكد من المسار صح

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // بنطلب البيانات أول ما الصفحة تفتح
    context.read<FavoriteCubit>().getFavorites();

    return Scaffold(
      backgroundColor: AppColors.primaryoffwhite,
      appBar: AppBar(
        title: const Text(
          "My Favorites",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primaryoffwhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FavoriteLoaded) {
            if (state.favoriteItems.isEmpty) {
              return const Center(child: Text("No favorite items yet!"));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.favoriteItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // اتنين جنب بعض زي طلبك
                crossAxisSpacing: 15,
                mainAxisSpacing: 20,
                childAspectRatio: 0.65, // النسبة عشان التفاصيل تظهر
              ),
              itemBuilder: (context, index) {
                // بنطلع بيانات المنتج الواحد
                final product = state.favoriteItems[index]['products'];

                // بننادي على الـ Widget الفردية اللي عملناها تحت
                return IndividualProductCard(
                  product: product,
                  onRemove: () {
                    context.read<FavoriteCubit>().toggleFavorite(product['id']);
                  },
                );
              },
            );
          }
          return const Center(child: Text("Something went wrong"));
        },
      ),
    );
  }
}

// --- دي الـ Widget الفردية اللي مكانتش عندك ---
class IndividualProductCard extends StatelessWidget {
  final dynamic product;
  final VoidCallback onRemove;

  const IndividualProductCard({
    super.key,
    required this.product,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              // صورة المنتج
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  product['image_url'] ?? '',
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
              // زرار القلب عشان يمسح من المفضلات
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: AppColors.primaryoffwhite,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: AppColors.primaryGreen,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product['name'] ?? 'Product',
          style: const TextStyle(fontWeight: FontWeight.bold),
          maxLines: 1,
        ),
        Text(
          "\$${product['price']}",
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
