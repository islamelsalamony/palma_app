import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/favorite/presentation/favorite_screen.dart';
import 'package:palma_store/feature/home/cubit/product_cubit.dart';
import 'package:palma_store/feature/home/cubit/product_state.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String categoryName;
  final int categoryId;

  // ignore: use_key_in_widget_constructors
  const CategoryProductsScreen({
    required this.categoryName,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    // أول ما الصفحة تفتح بنطلب المنتجات الخاصة بالفئة دي بس
    context.read<ProductCubit>().getProductsByCategory(categoryId);

    return Scaffold(
      appBar: AppBar(title: Text(categoryName)),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading)
            // ignore: curly_braces_in_flow_control_structures
            return const Center(child: CircularProgressIndicator());

          if (state is ProductLoaded) {
            final displayedProducts = state.data ?? [];
            if (displayedProducts.isEmpty) {
              return const Center(
                child: Text("No products in this category yet!"),
              );
            }
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: displayedProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                return IndividualProductCard(
                  product: displayedProducts[index],
                  onRemove: () {},
                );
              },
            );
          }
          return const Center(child: Text("لا توجد منتجات في هذه الفئة"));
        },
      ),
    );
  }
}
