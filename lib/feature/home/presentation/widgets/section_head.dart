import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_styles.dart';

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppStyles.headlineStyle.copyWith(fontSize: 20)),

          TextButton(
            onPressed: () {},
            child: Text(
              "See All",
              style: AppStyles.textButtonGreen.copyWith(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
