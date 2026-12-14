import 'package:credit_card/features/checkout_feature/peresntation/views/widget/custom_credit_card_widget.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/custom_payment_button.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_method_list_view.dart';
import 'package:flutter/material.dart';

class PaymentDetailsViewBody extends StatelessWidget {
  const PaymentDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: PaymentMethodListView()),
          SliverToBoxAdapter(child: SizedBox(height: 32.0)),
          SliverToBoxAdapter(child: CustomCreditCardWidget(),),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 18.0),
                child: CustomPaymentButton(title: 'Pay', onTap: () {}),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
