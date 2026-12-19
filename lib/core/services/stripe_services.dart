import 'package:credit_card/core/services/api_services.dart';
import 'package:credit_card/core/utils/api_keys.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_model.dart';

class StripeServices {
  final ApiServices apiServices = ApiServices();
  final String url = 'https://api.stripe.com/v1/payment_intents';
  Future<PaymentModel> paymentIntentModel(PaymentInputModel paymentInputModel) async {
    var response = await apiServices.post(
      url: url,
      token: ApiKeys.stripePublishableKey,
      body: paymentInputModel.toJson(),
    );
    var paymentIntentModel = PaymentModel.fromJson(response.data);
    return paymentIntentModel;
  }
}