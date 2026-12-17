import 'package:credit_card/core/utils/app_styles.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/cart_view_widget/custom_cart_details.dart';
import 'package:flutter/material.dart';

class CartDetailsWidget extends StatelessWidget {
  const CartDetailsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      CustomCartDetails(title: 'Order Subtotal', cost: '42.97', defaultStyle: AppStyles.inter20Medium,),
      CustomCartDetails(title: 'Discount', cost: '0', defaultStyle: AppStyles.inter20Medium,),
      CustomCartDetails(title: 'Order Subtotal', cost: '8', defaultStyle: AppStyles.inter20Medium,),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 35.0),
        child: Divider(thickness: 3,),
      ),
      CustomCartDetails(title: 'Total', cost: '50.97', defaultStyle: AppStyles.inter24SemiBold,),
    ],);
  }
}
