import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/widgets/custom_text_field.dart';
import 'package:palma_store/feature/home/cubit/product_cubit.dart';
import 'package:palma_store/feature/home/cubit/product_state.dart';
import 'package:palma_store/feature/home/presentation/widgets/custom_product_card.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryoffwhite, //
      body: SafeArea(
        child: Column(
          // لازم نستخدم Column عشان الـ Expanded يشتغل صح
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 20,
              ),
              child: CustomTextField(
                puffIcon: Icons.search,
                hintText: "Search Product",
                onChanged: (value) {
                  // نداء دالة البحث
                  context.read<ProductCubit>().searchProducts(value);
                },
                controller: TextEditingController(),
              ),
            ),

            Expanded(
              child: BlocBuilder<ProductCubit, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is ProductLoaded) {
                    final searchResults =
                        state.data; // تأكد إن state.data هي لستة المنتجات
                    if (searchResults == null || searchResults.isEmpty) {
                      return const Center(child: Text("No products found")); //
                    }

                    return GridView.builder(
                      padding: const EdgeInsets.all(20),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio:
                            0.7, // عرض منتجين في كل صف عشان يبان زي التصميم الأصلي childAspectRatio: 0.7,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                      ),
                      itemCount: searchResults.length,
                      itemBuilder: (context, index) {
                        final productData = searchResults[index];

                        return CustomProductCard(
                          name: productData['name'],
                          price: productData['price'].toString(),
                          imageUrl: productData['image_url'],
                          onTap: () {
                            // الانتقال لصفحة التفاصيل
                          },
                        );
                      },
                    );
                  }
                  return const Center(
                    child: Text("Type something to search..."),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
