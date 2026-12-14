import 'package:credit_card/core/utils/app_icons.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/active_payment_method_list_item.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/inactive_payment_method_list_item.dart';
import 'package:flutter/widgets.dart';

class PaymentMethodListView extends StatefulWidget {
  const PaymentMethodListView({super.key});

  @override
  State<PaymentMethodListView> createState() => _PaymentMethodListViewState();
}

class _PaymentMethodListViewState extends State<PaymentMethodListView> {
  final List<String> paymentMethodsItems = const [
    AppIcons.creditCardIcon,
    AppIcons.paypalIcon,
    AppIcons.applePayIcon,
  ];

  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: paymentMethodsItems.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  activeIndex = index;
                });
              },
              child: activeIndex == index
                  ? ActivePaymentMethodListItem(
                      image: paymentMethodsItems[index],

                    )
                  : InactivePaymentMethodListItem(
                      image: paymentMethodsItems[index],
                    ),
            ),
          );
        },
      ),
    );
  }
}
