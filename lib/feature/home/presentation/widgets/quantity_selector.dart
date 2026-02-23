import 'package:flutter/material.dart';

class QuantitySelector extends StatefulWidget {
  final Function(int) onQuantityChanged;
  const QuantitySelector({super.key, required this.onQuantityChanged});

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100, // لون خلفية هادي زي الـ reference
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // زرار الناقص
          GestureDetector(
            onTap: () {
              if (quantity > 1) {
                quantity--;
                widget.onQuantityChanged(quantity); // وبناديها هنا كمان
              }
            },
            child: const Icon(Icons.remove, size: 20, color: Colors.black),
          ),

          // الرقم
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "$quantity",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),

          // زرار الزائد
          GestureDetector(
            onTap: () {
              setState(() {
                quantity++;
                widget.onQuantityChanged(quantity); // بنادي الدالة هنا
              });
            },
            child: const Icon(Icons.add, size: 20, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
