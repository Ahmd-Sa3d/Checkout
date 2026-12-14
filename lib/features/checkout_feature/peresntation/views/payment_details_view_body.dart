import 'package:credit_card/features/checkout_feature/peresntation/views/payment_method_list_view.dart';
import 'package:material_ui/material_ui.dart';

class PaymentDetailsViewBody extends StatelessWidget {
  const PaymentDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 5),
      child: Column(
        children: [
          PaymentMethodListView()

        ],
      ),
    );
  }
}

