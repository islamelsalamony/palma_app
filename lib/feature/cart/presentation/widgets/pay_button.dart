import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_colors.dart';

class PayButtonWidget extends StatelessWidget {
  final double subTotal; // إضافة المتغير هنا

  const PayButtonWidget({super.key, required this.subTotal});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryoffwhite,
          minimumSize: const Size(double.infinity, 60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(90),
          ),
        ),
        onPressed: () {
          /* تنفيذ الدفع في سوبابيز */
        },
        child: Text(
          "Total :  \$${subTotal.toStringAsFixed(2)}", // تم استخدام المتغير بنجاح
          style: const TextStyle(color: AppColors.primaryGreen, fontSize: 18),
        ),
      ),
    );
  }
}
