import 'package:credit_card/core/utils/app_color.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';

class PaymentMethodItem extends StatelessWidget {
  const PaymentMethodItem({
    super.key,
    required this.isActive,
    required this.image,
    required this.onTap,
  });

  final bool isActive;
  final String image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        curve: Curves.bounceIn,
        duration: const Duration(milliseconds: 150),
        height: 70,
        width: 110,
        decoration: BoxDecoration(
          boxShadow: isActive
              ? [
                   BoxShadow(
                    blurStyle: BlurStyle.outer,
                    color: AppColor.green,
                    blurRadius: 1.2,
                    offset: Offset.zero,
                  ),
                ]
              : [],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? AppColor.green : AppColor.gray,
            width: 2.5,
          ),
        ),
        child: Center(child: SvgPicture.asset(image, fit: BoxFit.scaleDown)),
      ),
    );
  }
}
