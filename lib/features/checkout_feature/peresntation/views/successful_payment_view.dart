import 'package:credit_card/features/checkout_feature/peresntation/views/widget/successful_view_widget/successful_payment_view_body.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class SuccessfulPaymentView extends StatelessWidget {
  const SuccessfulPaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: FaIcon(FontAwesomeIcons.arrowLeft, color: Colors.black),
        ),
      ),
      body: SafeArea(
        child: Transform.translate(
          offset: Offset(0, -50),
          child: const SuccessfulPaymentViewBody(),
        ),
      ),
    );
  }
}
