import 'package:credit_card/core/utils/app_color.dart';
import 'package:credit_card/core/utils/app_styles.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/cart_view_widget/custom_cart_details.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/successful_view_widget/custom_success_details_item.dart';
import 'package:flutter/material.dart';

class SuccessViewDetails extends StatelessWidget {
  const SuccessViewDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 70.0),
          child: Text('Thank You!', style: AppStyles.inter25Medium),
        ),
        Text(
          'Your transaction was successful',
          style: AppStyles.inter20Medium.copyWith(
            fontWeight: FontWeight.normal,
          ),
        ),
        SizedBox(height: 48),
        CustomSuccessDetailsItem(title1: 'Date', title2: '01/24/2023'),
        SizedBox(height: 20),
        CustomSuccessDetailsItem(title1: 'time', title2: '10:15AM'),
        SizedBox(height: 20),
        CustomSuccessDetailsItem(title1: 'To', title2: 'Ahmed saad'),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30.0),
          child: Divider(indent: 15, endIndent: 15, color: AppColor.gray),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: CustomCartDetails(
            title: 'total',
            cost: r'50.97',
            defaultStyle: AppStyles.inter24SemiBold,
          ),
        ),
      ],
    );
  }
}
