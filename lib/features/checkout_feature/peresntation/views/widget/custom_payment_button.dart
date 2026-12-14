import 'package:credit_card/core/utils/app_color.dart';
import 'package:credit_card/core/utils/app_styles.dart';
import 'package:material_ui/material_ui.dart';

class CustomPaymentButton extends StatelessWidget {
  const CustomPaymentButton({super.key, required this.title, required this.onTap});
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 73,
      width: 350,
      decoration: BoxDecoration(
        color: AppColor.green,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextButton(
        onPressed: onTap,
        child: Text(
          title,
          style: AppStyles.inter22Medium.copyWith(color: AppColor.black),
        ),
      ),
    );
  }
}
