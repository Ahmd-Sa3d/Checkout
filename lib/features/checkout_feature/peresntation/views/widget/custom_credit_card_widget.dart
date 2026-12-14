import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

class CustomCreditCardWidget extends StatefulWidget {
  const CustomCreditCardWidget({super.key});

  @override
  State<CustomCreditCardWidget> createState() => _CustomCreditCardWidgetState();
}

class _CustomCreditCardWidgetState extends State<CustomCreditCardWidget> {
  CreditCardModel creditCardModel = CreditCardModel('', '', '', '', false);

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CreditCardWidget(
          cardNumber: creditCardModel.cardNumber,
          expiryDate: creditCardModel.expiryDate,
          cardHolderName: creditCardModel.cardHolderName,
          cvvCode: creditCardModel.cvvCode,
          isHolderNameVisible: true,
          showBackView: creditCardModel.isCvvFocused,
          enableFloatingCard: true,
          onCreditCardWidgetChange: (CreditCardBrand brand) {},
        ),
        CreditCardForm(
          formKey: formKey,
          cardNumber: creditCardModel.cardNumber,
          expiryDate: creditCardModel.expiryDate,
          cardHolderName: creditCardModel.cardHolderName,
          cvvCode: creditCardModel.cvvCode,
          onCreditCardModelChange: (CreditCardModel data) {
            setState(() {
              creditCardModel = data;
            });
          },
        ),
      ],
    );
  }
}

