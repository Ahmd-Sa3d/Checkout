import 'package:credit_card/core/utils/app_color.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class InactivePaymentMethodListItem extends StatelessWidget {
  const InactivePaymentMethodListItem({super.key, required this.image});
  final String image;
  
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      height: 70,
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.gray, width: 2.5),
      ),
      child: Center(
        child: SvgPicture.asset(image, fit: BoxFit.scaleDown),
      ),
    );
  }
}
