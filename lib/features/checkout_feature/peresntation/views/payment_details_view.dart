import 'package:credit_card/features/checkout_feature/peresntation/views/payment_details_view_body.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/custom_app_bar.dart';
import 'package:material_ui/material_ui.dart';

class PaymentDetailsView extends StatelessWidget {
  const PaymentDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar:CustomAppBar(title: 'Payment Details'), body: PaymentDetailsViewBody(),);
  }
}
