import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/feature/home/cubit/product_cubit.dart';
import 'package:palma_store/feature/home/cubit/product_state.dart';
import 'package:palma_store/feature/home/presentation/widgets/product_list.dart'; // الـ Widget اللي عملناها Turn اللي فات

class ProductListSection extends StatelessWidget {
  const ProductListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ProductLoaded) {
          // هنا بنمرر الداتا اللي جاية من Supabase للـ ListView اللي كريتناها
          return NewProductList(products: state.products);
        } else if (state is ProductError) {
          return Center(child: Text("error: ${state.message}"));
        }
        return const Center(child: Text("no products"));
      },
    );
  }
}
