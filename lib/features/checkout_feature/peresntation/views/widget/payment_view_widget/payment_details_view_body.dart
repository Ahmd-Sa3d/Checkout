import 'package:credit_card/core/services/go_router.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/custom_credit_card_widget.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/custom_payment_button.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/payment_method_list_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentDetailsViewBody extends StatefulWidget {
  const PaymentDetailsViewBody({super.key});

  @override
  State<PaymentDetailsViewBody> createState() => _PaymentDetailsViewBodyState();
}

class _PaymentDetailsViewBodyState extends State<PaymentDetailsViewBody> {
  AutovalidateMode _autoValidateMode = AutovalidateMode.disabled;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: PaymentMethodListView()),
          SliverToBoxAdapter(child: SizedBox(height: 32.0)),
          SliverToBoxAdapter(
            child: CustomCreditCardWidget(
              autoValidateMode: _autoValidateMode,
              formKey: formKey,
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 18.0),
                child: CustomPaymentButton(
                  title: 'Payment',
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      context.go(AppRouter.successfulPaymentView);
                    } else {
                      _autoValidateMode = AutovalidateMode.always;
                      setState(() {});
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

