import 'package:material_ui/material_ui.dart';

class CustomCartDetails extends StatelessWidget {
  const CustomCartDetails({super.key, required this.title, required this.cost, required this.style});
  final String title,cost;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: style),
        Spacer(),
        Text('\$ $cost', style: style),
      ],
    );
  }
}
