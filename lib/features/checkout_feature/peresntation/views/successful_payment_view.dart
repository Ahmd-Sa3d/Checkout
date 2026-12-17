import 'package:credit_card/features/checkout_feature/peresntation/views/widget/successful_payment_view_body.dart';
import 'package:flutter/material.dart';

class SuccessfulPaymentView extends StatelessWidget {
  const SuccessfulPaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: const SuccessfulPaymentViewBody()),
      appBar: AppBar(),
    );
  }
}
