import 'package:credit_card/features/checkout_feature/domain/repos/checkout_repo_imp.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/cart_view_widget/cart_modal_bottom_payment_method.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/payment_view_widget/custom_payment_button.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views_model/stripe_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

CustomPaymentButton cubitCustomPaymentButton(BuildContext context) {
  return CustomPaymentButton(
    title: "Complete Payment",
    onTap: () {
      showModalBottomSheet(
        context: context,
        builder: (context) => BlocProvider(
          create: (context) => StripeCubit(checkoutRepo: CheckoutRepoImp()),
          child: const CartViewModalPaymentMethod(),
        ),
      );
    },
  );
}
