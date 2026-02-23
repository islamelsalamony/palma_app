import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_colors.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String? icon;
  final bool isSelected;

  const CategoryItem({
    super.key,
    required this.title,
    this.icon,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primaryoffwhite
            : AppColors.primaryGreen, // تغيير اللون عند التحديد
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          if (icon != null) // عرض الأيقونة لو موجودة في سوبابيز
            Image.network(
              icon!,
              width: 20,
              height: 20,
              errorBuilder: (c, e, s) => const Icon(Icons.category, size: 20),
            ),
          if (icon != null) const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              color: isSelected
                  ? AppColors.primaryGreen
                  : AppColors.primaryoffwhite,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
