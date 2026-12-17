import 'package:credit_card/core/utils/app_color.dart';
import 'package:credit_card/core/utils/app_icons.dart';
import 'package:credit_card/core/utils/app_styles.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/successful_view_widget/success_view_decoration.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/success_view_details.dart';
import 'package:credit_card/features/checkout_feature/peresntation/views/widget/successful_view_widget/type_of_success_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SuccessfulPaymentViewBody extends StatelessWidget {
  const SuccessfulPaymentViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SuccessViewDecoration(
      widget: SuccessViewDetails(),
      widget2: TypeOfSuccessCard(),
      widget3: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 64),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(AppIcons.qrIcon),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColor.green,width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 30),
                child: Text(
                  'PAID',
                  style: AppStyles.inter24SemiBold.copyWith(color: AppColor.green,),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
