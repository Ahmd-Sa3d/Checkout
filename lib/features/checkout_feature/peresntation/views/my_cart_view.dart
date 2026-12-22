import 'package:credit_card/features/checkout_feature/peresntation/views/widget/cart_view_widget/my_cart_view_body.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';

class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'My Cart'),

      body: MyCartViewBody(),
    );
  }
}
