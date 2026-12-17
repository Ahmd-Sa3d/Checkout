import 'package:credit_card/core/utils/app_color.dart';
import 'package:credit_card/core/utils/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class TypeOfSuccessCard extends StatelessWidget {
  const TypeOfSuccessCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30.0,horizontal: 23),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SvgPicture.asset(AppIcons.masterCardIcon),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Credit Card'),
                  Text('Mastercard **78', style: TextStyle(color: AppColor.gray)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

