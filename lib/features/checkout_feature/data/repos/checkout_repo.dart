import 'package:credit_card/core/services/stripe_services.dart';
import 'package:credit_card/core/utils/failure/failure.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:dartz/dartz.dart';

abstract class CheckoutRepo {
  Future<Either<Failures, void>> makeUpPayment({
    required PaymentInputModel paymentInputModel,required StripeServices stripeServices
  });
}
