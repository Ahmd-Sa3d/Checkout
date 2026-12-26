class PaymentInputModel {
  final String amount;
  final String currency;
  final String customerId;

  PaymentInputModel({required this.amount, required this.currency, required this.customerId});
  Map<String, String> toJson() {
    return {'amount': amount, 'currency': currency ,'customer': customerId};
  }
}
