import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';

class ColorSelector extends StatefulWidget {
  const ColorSelector({super.key});

  @override
  State<ColorSelector> createState() => _ColorSelectorState();
}

class _ColorSelectorState extends State<ColorSelector> {
  int selectedColorIndex = 0;
  final List<Color> colors = [Colors.grey, Colors.brown, Colors.black];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Color", style: AppStyles.headlineStyle.copyWith(fontSize: 12)),
        const SizedBox(height: 5),
        Row(
          children: List.generate(colors.length, (index) {
            return GestureDetector(
              onTap: () => setState(() => selectedColorIndex = index),
              child: Container(
                margin: const EdgeInsets.only(right: 2),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selectedColorIndex == index
                        ? AppColors.primaryGreen
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: CircleAvatar(radius: 8, backgroundColor: colors[index]),
              ),
            );
          }),
        ),
      ],
    );
  }
}
