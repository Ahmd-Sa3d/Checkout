class PaymentInputModel {
  final String amount;
  final String currency;

  PaymentInputModel({required this.amount, required this.currency});
  Map<String, String> toJson() {
    return {'amount': amount, 'currency': currency};
  }
}
