import 'package:credit_card/core/services/stripe_services.dart';
import 'package:credit_card/core/utils/failure/failure.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:credit_card/features/checkout_feature/data/repos/checkout_repo.dart';
import 'package:dartz/dartz.dart';

class CheckoutRepoImp extends CheckoutRepo {
  @override
  Future<Either<Failures, void>> makeUpPayment({
    required PaymentInputModel paymentInputModel,
  }) async {
    try {
      final StripeServices stripeServices = StripeServices();
      await stripeServices.makePayment(
        paymentIntentInputModel: paymentInputModel,
      );
      return right(null);
    } on Exception catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
