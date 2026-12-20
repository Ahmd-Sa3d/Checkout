import 'package:credit_card/core/services/api_services.dart';
import 'package:credit_card/core/utils/api_keys.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_model.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class StripeServices {
  final ApiServices apiServices = ApiServices();
  final String url = 'https://api.stripe.com/v1/payment_intents';



  Future<PaymentModel> createPaymentIntent(
    PaymentInputModel paymentInputModel,
  ) async {
    var response = await apiServices.post(
      url: url,
      token: ApiKeys.stripePublishableKey,
      body: paymentInputModel.toJson(),
    );
    var paymentIntentModel = PaymentModel.fromJson(response.data);
    return paymentIntentModel;
  }


  Future initPaymentSheet({required String setupIntentClientSecret}) async {
    var response = await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        merchantDisplayName: 'Ahmed',
        setupIntentClientSecret: setupIntentClientSecret,
      ),
    );
    return response;
  }

  Future displayPaymentSheet() async {
    Stripe.instance.presentPaymentSheet();
  }

  Future makePayment({required PaymentInputModel paymentIntentInputModel})async{
  var paymentIntentModel = await createPaymentIntent(paymentIntentInputModel);
  await initPaymentSheet(setupIntentClientSecret: paymentIntentModel.clientSecret!);
  await displayPaymentSheet();
  }
}
