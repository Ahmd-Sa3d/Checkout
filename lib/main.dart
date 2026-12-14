import 'package:credit_card/core/services/go_router.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(CreditCard());
}

class CreditCard extends StatelessWidget {
  const CreditCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.routers,
      debugShowCheckedModeBanner: false,
    );
  }
}
