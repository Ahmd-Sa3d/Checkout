import 'package:credit_card/core/services/stripe_services.dart';
import 'package:credit_card/features/checkout_feature/data/model/payment_input_model.dart';
import 'package:credit_card/features/checkout_feature/domain/repos/checkout_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'stripe_state.dart';

class StripeCubit extends Cubit<StripeState> {
  StripeCubit({required this.checkoutRepo}) : super(StripeInitial());
  final CheckoutRepo checkoutRepo;
  Future makePayment({required PaymentInputModel paymentInputModel}) async {
    emit(StripeLoading());
    var data = await checkoutRepo.makeUpPayment(
      paymentInputModel: paymentInputModel,
      stripeServices: StripeServices(),
    );
    return data.fold(
      (error) => emit(StripeError(errMessage: error.message)),
      (success) => emit(StripeSuccess()),
    );
  }
}
