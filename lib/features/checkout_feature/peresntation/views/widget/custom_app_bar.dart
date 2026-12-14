import 'package:credit_card/core/utils/app_styles.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.title});
final String title;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: AppStyles.inter25Medium),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
