import 'package:flutter/material.dart';
import 'package:palma_store/core/theme/app_colors.dart';

class CustomRowData extends StatelessWidget {
  const CustomRowData({
    super.key,
    required this.text,
    required this.textButtom,
    required this.screenName,
  });

  final String text;

  final String textButtom;
  final Widget screenName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: TextStyle(fontSize: 19, color: AppColors.primaryText),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => screenName),
            );
          },
          child: Text(
            textButtom,
            style: TextStyle(
              fontSize: 20,
              color: AppColors.primaryGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
