import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_styles.dart';

class CustomCategory extends StatelessWidget {
  final String categoryName;
  final Image image;
  final int height;
  final int width;
  final Color color;

  const CustomCategory({
    super.key,
    required this.categoryName,
    required this.image,
    required this.height,
    required this.width,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20.0),
      child: Container(
        height: height.toDouble(),
        width: width.toDouble(),
        padding: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: height.toDouble() - 20,
              width: height.toDouble() - 20,
              child: image,
            ),
            SizedBox(width: 10),
            Text(categoryName, style: AppStyles.cardStyleHead),
          ],
        ),
      ),
    );
  }
}
