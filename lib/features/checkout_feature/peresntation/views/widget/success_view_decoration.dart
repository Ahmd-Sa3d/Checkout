import 'package:credit_card/core/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SuccessViewDecoration extends StatelessWidget {
  const SuccessViewDecoration({super.key, required this.widget, required this.widget2, required this.widget3});
final Widget widget,widget2,widget3;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 48),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColor.whiteLightGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(children: [widget,widget2,Spacer(),widget3]),
          ),
          Align(
            widthFactor: 50,
            heightFactor: .1,
            child: CircleAvatar(
              radius: 50,
              backgroundColor: AppColor.whiteLightGrey,
              child: CircleAvatar(
                radius: 40,
                backgroundColor: AppColor.green,
                child: FaIcon(
                  FontAwesomeIcons.check,
                  color: AppColor.white,
                  size: 50,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 210,
            child: Row(
              children: List.generate(
                50,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3.0),
                  child: Container(
                    color: AppColor.lightGrey,
                    height: 3,
                    width: 7,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 190,
            left: -20,
            child: CircleAvatar(backgroundColor: AppColor.white),
          ),

          Positioned(
            bottom: 190,
            right: -20,
            child: CircleAvatar(backgroundColor: AppColor.white),
          ),
        ],
      ),
    );
  }
}
