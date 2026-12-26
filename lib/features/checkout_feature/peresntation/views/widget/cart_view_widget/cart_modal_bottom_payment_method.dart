import 'package:credit_card/core/services/go_router.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/custom_payment_button.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/payment_method_list_view.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views_model/stripe_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
          BlocConsumer<StripeCubit, StripeState>(
            listener: (context, state) {
              if (state is StripeSuccess) {
                context.pop();
                context.push(AppRouter.successfulPaymentView);
              } else if (state is StripeError) {
                context.pop();
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.errMessage)));
              }
            },
            builder: (context, state) {
              final isLoading = state is StripeLoading;
              return AbsorbPointer(
                absorbing: isLoading,
                child: CustomPaymentButton(
                  onTap: () {
                    PaymentInputModel paymentInputModel = PaymentInputModel(
                      amount: '1000',
                      currency: 'usd',
                      customerId: 'cus_Vrlpt2YzJbZIqN',
                    );
                    BlocProvider.of<StripeCubit>(context)
                        .makePayment(paymentInputModel: paymentInputModel);
                  },
                  isLoading: isLoading,
                  title: 'Pay',
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
