import 'package:credit_card/core/utils/app_color.dart';
import 'package:credit_card/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CustomPaymentButton extends StatelessWidget {
  const CustomPaymentButton({
    super.key,
    required this.title,
   required  this.onTap,
    this.isLoading = false,
  });
  final String title;
  final VoidCallback onTap;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 73,
      width: 350,
      decoration: BoxDecoration(
        color: AppColor.green,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextButton(
        onPressed: onTap,
        child: isLoading
            ? const CircularProgressIndicator()
            : Text(
                title,
                style: AppStyles.inter22Medium.copyWith(color: AppColor.black),
              ),
      ),
    );
  }
}
