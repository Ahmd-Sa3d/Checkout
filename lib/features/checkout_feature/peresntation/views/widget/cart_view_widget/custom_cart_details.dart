import 'package:flutter/material.dart';

class CustomCartDetails extends StatelessWidget {
  const CustomCartDetails({
    super.key,
    required this.title,
    required this.cost,
     this.defaultStyle,
    this.style2,
    this.style1,
  });
  final String title, cost;
  final TextStyle? defaultStyle;
  final TextStyle? style2, style1;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: style1 ?? defaultStyle),
        Spacer(),
        Text('\$ $cost', style: style2 ?? defaultStyle),
      ],
    );
  }
}
