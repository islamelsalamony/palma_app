// ignore_for_file: curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/feature/cart/cubit/cart/cart_cubit.dart';
import 'package:palma_store/feature/cart/cubit/cart/cart_state.dart';
import 'package:palma_store/feature/cart/presentation/widgets/check_out_item.dart';

import '../widgets/order_summary.dart';
import '../widgets/pay_button.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryoffwhite,
      appBar: AppBar(
        title: const Text(
          "Checkout",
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
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading)
            return const Center(child: CircularProgressIndicator());

          if (state is CartLoaded) {
            if (state.cartItems.isEmpty)
              return const Center(child: Text("Cart is Empty"));

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    itemCount: state.cartItems.length,
                    itemBuilder: (context, index) =>
                        CheckoutItem(item: state.cartItems[index]),
                  ),
                ),
                Container(
                  width: 400,
                  padding: const EdgeInsets.all(30),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(50),
                    ),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 10),
                    ],
                  ),
                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min, // عشان ما ياخدش مساحة أكبر من حجمه
                    children: [
                      OrderSummaryWidget(
                        subTotal: state.totalPrice,
                        itemCount: state.cartItems.length,
                      ),
                      const SizedBox(height: 5),
                      PayButtonWidget(subTotal: state.totalPrice),
                      const SizedBox(height: 70),
                    ],
                  ),
                ),
              ],
            );
          }

          if (state is CartError) return Center(child: Text(state.message));

          return const SizedBox();
        },
      ),
    );
  }
}
