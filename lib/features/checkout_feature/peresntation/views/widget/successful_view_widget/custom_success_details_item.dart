import 'package:credit_card/core/utils/app_styles.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/cart_view_widget/custom_cart_details.dart';
import 'package:flutter/widgets.dart';

class CustomSuccessDetailsItem extends StatelessWidget {
  const CustomSuccessDetailsItem({super.key, required this.title1, required this.title2});
final String title1,title2;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22.0),
      child: CustomCartDetails(
        title: title1,
        cost: title2,
        style1: AppStyles.inter18Regular,
        style2: AppStyles.inter24SemiBold,
      ),
    );
  }
}
