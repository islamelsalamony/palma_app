// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/app_images.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';
import 'package:palma_store/feature/home/cubit/categories_cubit.dart';
import 'package:palma_store/feature/home/cubit/categories_state.dart';
import 'package:palma_store/feature/home/cubit/product_cubit.dart';
import 'package:palma_store/feature/home/cubit/product_state.dart';
import 'package:palma_store/feature/home/presentation/screens/category_product_screen.dart';
import 'package:palma_store/feature/home/presentation/widgets/banner_slider.dart';
import 'package:palma_store/feature/home/presentation/widgets/category_item.dart';
import 'package:palma_store/feature/home/presentation/widgets/product_list.dart';
import 'package:palma_store/feature/home/presentation/widgets/section_head.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.patternBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 120,
                        height: 80,
                        child: Image(image: AssetImage(AppImages.logoGreen)),
                      ),
                      SizedBox(width: 110),
                      Icon(
                        Icons.location_pin,
                        size: 30,
                        color: AppColors.primaryGreen,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Egypt , Cairo",
                        style: AppStyles.onBoardTitle.copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 400, height: 180, child: BannerSlider()),
                SizedBox(height: 10),
                SectionHeader(title: "Categories"),
                SizedBox(
                  height: 50,
                  child: //
                  BlocBuilder<CategoryCubit, CategoryState>(
                    builder: (context, state) {
                      if (state is CategoryLoaded) {
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.categories.length,
                          itemBuilder: (context, index) {
                            final category = state.categories[index];
                            return GestureDetector(
                              // التأكد إن الـ Navigator جوه الـ onTap
                              //
                              onTap: () {
                                final int selectedId = category['id'];
                                // بننادي الفلترة هنا بس، والناتج هيروح لصفحة الـ CategoryProductsScreen
                                context
                                    .read<ProductCubit>()
                                    .getProductsByCategory(selectedId);

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CategoryProductsScreen(
                                          categoryName: category['name']
                                              .toString(),
                                          categoryId: selectedId,
                                        ),
                                  ),
                                ).then((_) {
                                  context.read<ProductCubit>().getAllProducts();
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: CategoryItem(
                                  title: category['name'].toString(),
                                  icon: category['image_url'],
                                  isSelected:
                                      false, // سيبها false دلوقتي لحد ما نظبط الـ Select
                                ),
                              ),
                            );
                          },
                        );
                      }
                      return const Center(child: CircularProgressIndicator());
                    },
                  ),
                ),

                SizedBox(height: 10),
                BlocBuilder<ProductCubit, ProductState>(
                  builder: (context, state) {
                    if (state is ProductLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is ProductLoaded) {
                      // 1. فلترة المنتجات بناءً على الـ Boolean اللي ضفناه
                      final exclusiveProducts = state.products
                          .where((p) => p.isExclusive)
                          .toList();
                      final bestSellingProducts = state.products
                          .where((p) => p.bestSelling)
                          .toList();

                      return Column(
                        children: [
                          if (exclusiveProducts.isNotEmpty) ...[
                            const SectionHeader(
                              title: "Exclusive Offer",
                            ), // الـ Title اللي فيه See All
                            NewProductList(products: exclusiveProducts),
                          ],
                          SizedBox(height: 20),
                          if (bestSellingProducts.isNotEmpty) ...[
                            const SectionHeader(title: "Best Selling"),
                            NewProductList(products: bestSellingProducts),
                          ],
                        ],
                      );
                    }

                    if (state is ProductError) {
                      return Center(child: Text("Error: ${state.message}"));
                    }
                    return const SizedBox();
                  },
                ),

                // const ProductListSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
