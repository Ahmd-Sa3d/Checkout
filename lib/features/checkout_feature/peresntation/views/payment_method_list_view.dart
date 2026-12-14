import 'package:credit_card/core/utils/app_icons.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/active_payment_method_list_item.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/inactive_payment_method_list_item.dart';
import 'package:material_ui/material_ui.dart';

class PaymentMethodListView extends StatefulWidget {
  const PaymentMethodListView({super.key});

  @override
  State<PaymentMethodListView> createState() => _PaymentMethodListViewState();
}

class _PaymentMethodListViewState extends State<PaymentMethodListView> {
  final List<String> paymentMethodList = [
    AppIcons.creditCardIcon,
    AppIcons.paypalIcon,
    AppIcons.applePayIcon,
  ];
  int isActive = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: paymentMethodList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 1.0,
            ),
            child: PaymentMethodItem(
              isActive: isActive == index,
              image: paymentMethodList[index],
              onTap: () {
                setState(() {
                  isActive = index;
                });
              },
            ),
          );
        },
      ),
    );
  }
}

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
