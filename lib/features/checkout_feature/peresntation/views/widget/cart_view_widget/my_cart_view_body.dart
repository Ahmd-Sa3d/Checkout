import 'package:credit_card/core/services/go_router.dart';
import 'package:credit_card/core/utils/app_images.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/cart_view_widget/cart_details_widget.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/cart_view_widget/cart_modal_bottom_payment_method.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/custom_payment_button.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/payment_method_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class MyCartViewBody extends StatelessWidget {
  const MyCartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: SvgPicture.asset(AppImages.vector),
                  ),
                ),
                SizedBox(height: 25),
                CartDetailsWidget(),
                SizedBox(height: 16),
                CustomPaymentButton(
                  title: "Complete Payment",
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => CartViewModalPaymentMethod(),
                    );
                  },
                ),
                SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
