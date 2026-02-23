import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';

class SizeSelector extends StatefulWidget {
  final List<String> sizes;
  const SizeSelector({super.key, required this.sizes});

  @override
  State<SizeSelector> createState() => _SizeSelectorState();
}

class _SizeSelectorState extends State<SizeSelector> {
  String selectedSize = "";

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Choose Size",
          style: AppStyles.headlineStyle.copyWith(fontSize: 12),
        ),
        const SizedBox(height: 5),
        SizedBox(
          height: 35,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.sizes.length,
            itemBuilder: (context, index) {
              bool isSelected = selectedSize == widget.sizes[index];
              return GestureDetector(
                onTap: () => setState(() => selectedSize = widget.sizes[index]),
                child: Container(
                  margin: const EdgeInsets.only(right: 5),
                  width: 35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryGreen
                        : AppColors.primaryoffwhite,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    widget.sizes[index],
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.primaryoffwhite
                          : AppColors.primaryGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
