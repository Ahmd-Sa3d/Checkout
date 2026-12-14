import 'package:credit_card/features/checkout_feature/peresntation/views/widget/custom_app_bar.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/my_cart_view_body.dart';
import 'package:material_ui/material_ui.dart';

class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:CustomAppBar(title: 'My Cart'),

      body: MyCartViewBody(),
    );
  }
}
