import 'package:flutter/material.dart';
import 'package:palma_store/feature/cart/presentation/widgets/summary_row.dart';

class OrderSummaryWidget extends StatelessWidget {
  final int itemCount; // تعريف المستقبل
  final double subTotal;

  const OrderSummaryWidget({
    super.key,
    required this.itemCount, // إلزامي عند المناداة
    required this.subTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          SummaryRow(
            label: "Total ($itemCount items)",
            value: "\$${subTotal.toStringAsFixed(2)}",
          ),
          const SummaryRow(label: "Shipping Fee", value: "\$0.00"),
          const Divider(height: 30),
          SummaryRow(
            label: "Sub Total",
            value: "\$${subTotal.toStringAsFixed(2)}",
            isTotal: true,
          ),
        ],
      ),
    );
  }
}
