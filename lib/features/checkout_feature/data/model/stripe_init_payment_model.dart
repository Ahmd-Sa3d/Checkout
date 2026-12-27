class StripeInitPaymentModel {
  final String customerId;
  final String ephemeralKey;
  final String clientSecret;

  StripeInitPaymentModel({required this.customerId, required this.ephemeralKey, required this.clientSecret});
}
