import 'package:credit_card/core/utils/app_styles.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/my_cart_view_body.dart';
import 'package:material_ui/material_ui.dart';

class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Cart', style: AppStyles.inter25Medium),
        centerTitle: true,
      ),
      body: MyCartViewBody(),
    );
  }
}
