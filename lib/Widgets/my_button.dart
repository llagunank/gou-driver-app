import 'package:flutter/material.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/constants/color.dart';

// ignore: must_be_immutable
class MyButton extends StatelessWidget {
  MyButton({
    super.key,
    required this.buttonText,
    required this.onTap,
    this.height = 48,
    // this.textSize,
    // this.radius,
    // this.fontWeight,
    this.isActive = true,
    // this.bgColor,
    // this.textColor,
  });

  final String buttonText;
  final VoidCallback onTap;
  double height;
  // double? height, textSize, radius;
  bool? isActive;
  // FontWeight? fontWeight;
  // Color? bgColor,textColor;

  @override
  Widget build(BuildContext context) {
    // return Obx(() {
      return Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          // color: isActive!
          //     ? bgColor ?? kSecondaryColor
          //     : isDark
          //         ? kPrimaryColor.withOpacity(0.10)
          //         : kDisableColor,
          color: kSecondaryColor,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isActive! ? onTap : null,
            splashColor: kPrimaryColor.withValues(alpha: .1),
            highlightColor: kPrimaryColor.withValues(alpha: .1),
            borderRadius: BorderRadius.circular(16),
            child: Center(
              child: MyText(
                text: buttonText,
                size: 16,
                weight: FontWeight.w700,
                // color: isActive!
                //     ? textColor ?? kPrimaryColor
                //     : isDark
                //         ? kPrimaryColor.withOpacity(0.26)
                //         : kDisableTextColor,
                color: kPrimaryColor,
              ),
            ),
          ),
        ),
      );
    // });
  }
}