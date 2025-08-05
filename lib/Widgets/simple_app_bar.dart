import 'package:gou/constants/color.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

AppBar simpleAppBar({
  Color? bgColor,
  String? title,
  FontWeight? titleWeight,
  double? titleSize,
  bool? isDark = false,
}) {
  return AppBar(
    backgroundColor: kPrimaryColor,
    centerTitle: true,
    leading:  IconButton(
      icon: Icon(Icons.arrow_back, color: kBlackColor2),
      onPressed: () => Get.back(),
    ),
    title: MyText(
      text: title ?? '',
      size: titleSize ?? 21,
      color: kBlackColor2,
      weight: titleWeight ?? FontWeight.w500,
    ),
  );
}
