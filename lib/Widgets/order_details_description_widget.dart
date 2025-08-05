import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/models/orders.dart';

// import '../../generated/assets.dart';

class OrderDetailsDescription extends StatelessWidget {
  const OrderDetailsDescription({
    super.key,
    required this.order
  });

  final Order order;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
        ),
        // height: 154,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: kBlackColor.withValues(alpha: .02),
              offset: Offset(10, 10),
              blurRadius: 30,
              spreadRadius: 14,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            MyText(
              paddingTop: 10,
              text: order.code,
              size: 28,
              weight: FontWeight.w700,
              color: kSecondaryColor,
              paddingBottom: 6,
            ),
            MyText(
              paddingBottom: 4,
              text: order.client,
              size: 15,
              weight: FontWeight.w500,
              color: kSecondaryColor.withValues(alpha: .88),
            ),
            MyText(
              paddingBottom: 4,
              text: order.ci,
              size: 15,
              color: kSecondaryColor.withValues(alpha: .77),
            ),
            MyText(
              paddingBottom: 4,
              text: order.ci,
              size: 15,
              color: kSecondaryColor.withValues(alpha: .77),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8.0,
                  children: [
                    // Image.asset(
                    //   Assets.imagesStarFill,
                    //   height: 15,
                    // ),
                    MyText(
                      text: '4.8',
                      size: 14,
                      color: kSecondaryColor,
                      weight: FontWeight.w500,
                    ),
                    MyText(
                      text: '(122 votos)',
                      size: 14,
                      color: kSecondaryColor.withValues(alpha: .77),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
  }
}
