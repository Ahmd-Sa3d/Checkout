import 'package:credit_card/core/services/api_services.dart';
import 'package:credit_card/core/utils/api_keys.dart';
import 'package:credit_card/features/checkout_feature/data/model/ephemeral_key_model.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_model.dart';
import 'package:credit_card/features/checkout_feature/data/model/stripe_init_payment_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class StripeServices {
  final ApiServices apiServices = ApiServices();
  final String url = 'https://api.stripe.com/v1/payment_intents';

  Future<PaymentModel> createPaymentIntent(
    PaymentInputModel paymentInputModel,
  ) async {
    var response = await apiServices.post(
      url: url,
      token: ApiKeys.stripSecretKey,
      contentType: Headers.formUrlEncodedContentType,
      body: paymentInputModel.toJson(),
    );
    var paymentIntentModel = PaymentModel.fromJson(response.data);
    return paymentIntentModel;
  }

  Future initPaymentSheet({
    required StripeInitPaymentModel stripeInitPaymentModel,
  }) async {
    var response = await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        customerId: stripeInitPaymentModel.customerId,
        customerEphemeralKeySecret: stripeInitPaymentModel.ephemeralKey,
        merchantDisplayName: 'Ahmed',
        paymentIntentClientSecret: stripeInitPaymentModel.clientSecret,
      ),
    );
    return response;
  }

  Future displayPaymentSheet() async {
    await Stripe.instance.presentPaymentSheet();
  }

  Future makePayment({
    required PaymentInputModel paymentIntentInputModel,
  }) async {
    var paymentIntentModel = await createPaymentIntent(paymentIntentInputModel);
    var ephemeralKeyModel = await createEphemeralKey(
      customerId: paymentIntentInputModel.customerId,
    );
    var stripeInitPaymentModel = StripeInitPaymentModel(
      customerId: paymentIntentInputModel.customerId,
      ephemeralKey: ephemeralKeyModel.secret!,
      clientSecret: paymentIntentModel.clientSecret!,
    );
    await initPaymentSheet(stripeInitPaymentModel: stripeInitPaymentModel);
    await displayPaymentSheet();
  }

  Future<EphemeralKeyModel> createEphemeralKey({
    required String customerId,
  }) async {
    var response = await apiServices.post(
      url: 'https://api.stripe.com/v1/ephemeral_keys',
      header: {
        'Authorization': 'Bearer ${ApiKeys.stripSecretKey}',
        'Stripe-Version': '2026-12-16.endive',
      },
      token: ApiKeys.stripSecretKey,
      contentType: Headers.formUrlEncodedContentType,
      body: {'customer': customerId},
    );
    var ephemeralKey = EphemeralKeyModel.fromJson(response.data);
    return ephemeralKey;
  }
}
