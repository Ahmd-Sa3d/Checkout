import 'package:credit_card/features/checkout_feature/peresntation/views/my_cart_view.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(CreditCard());
}

class CreditCard extends StatelessWidget {
  const CreditCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyCartView(),debugShowCheckedModeBanner: false,);
  }
}
