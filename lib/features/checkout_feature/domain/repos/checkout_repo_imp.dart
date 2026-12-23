import 'package:credit_card/core/services/stripe_services.dart';
import 'package:credit_card/core/utils/failure/failure.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:credit_card/features/checkout_feature/domain/repos/checkout_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class CheckoutRepoImp extends CheckoutRepo {
  @override
  Future<Either<Failures, void>> makeUpPayment({
    required PaymentInputModel paymentInputModel,
    required StripeServices stripeServices,
  }) async {
    try {
      await stripeServices.makePayment(
        paymentIntentInputModel: paymentInputModel,
      );
      return right(null);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(message: e.toString()));
    }
  }
}
