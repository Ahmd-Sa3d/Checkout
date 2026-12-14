import 'package:credit_card/features/checkout_feature/peresntation/views/active_payment_method_list_item.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/inactive_payment_method_list_item.dart';
import 'package:material_ui/material_ui.dart';

class PaymentMethodItem extends StatelessWidget {
  const PaymentMethodItem({
    super.key,
    required this.isActive,
    required this.image,
    required this.onTap,
  });

  final bool isActive;
  final String image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: isActive
          ? ActivePaymentMethodListItem(image: image)
          : InactivePaymentMethodListItem(image: image),
    );
  }
}
