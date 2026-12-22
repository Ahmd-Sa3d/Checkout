import 'package:credit_card/features/checkout_feature/peresntation/views/my_cart_view.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/payment_details_view.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/successful_payment_view.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static const String myCartView = '/';
  static const String paymentDetailsView = '/payment_details';
  static const String successfulPaymentView = '/successful_payment';
  static final GoRouter routers = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: AppRouter.myCartView,
        builder: (context, state) => const MyCartView(),
      ),
      GoRoute(
        path: AppRouter.paymentDetailsView,
        builder: (context, state) => const PaymentDetailsView(),
      ),
      GoRoute(
        path: AppRouter.successfulPaymentView,
        builder: (context, state) => const SuccessfulPaymentView(),
      ),
    ],
  );
}
