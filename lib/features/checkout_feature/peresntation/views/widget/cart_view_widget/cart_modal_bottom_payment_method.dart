import 'package:credit_card/core/services/go_router.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/custom_payment_button.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/payment_method_list_view.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class CartViewModalPaymentMethod extends StatelessWidget {
  const CartViewModalPaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PaymentMethodListView(),
          SizedBox(height: 30),
          CustomPaymentButton(
            title: 'Pay',
            onTap: () {
              context.push(AppRouter.successfulPaymentView);
            },
          ),
        ],
      ),
    );
  }
}

