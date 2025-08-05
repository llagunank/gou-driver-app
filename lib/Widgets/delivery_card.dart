import 'package:gou/constants/assets.dart';
import 'package:gou/constants/color.dart';
// import '../../../generated/assets.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/models/orders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeliveryCard extends StatelessWidget {
  const DeliveryCard({
    Key? key,
    required this.order,
    this.distance = '',
    required this.onTap,
  }) : super(key: key);

  final Order order; 
  final String distance;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // return Obx(() {
      return Container(
        height: 101,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: kSecondaryColor,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            splashColor: kPrimaryColor.withValues(alpha: .1),
            highlightColor: kPrimaryColor.withValues(alpha: .1),
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: 'Datos de Entrega',
                        size: 16,
                        weight: FontWeight.w700,
                        color: kPrimaryColor,
                        paddingBottom: 2,
                      ),
                      RotatedBox(
                        quarterTurns: 0,
                        child: Image.asset(
                          Assets.imagesArrowRight,
                          height: 24,
                          color: kPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                  MyText(
                    text: order.address,
                    size: 14,
                    weight: FontWeight.w400,
                    color: kPrimaryColor,
                    paddingBottom: 7,
                  ),
                  // Container(
                  //   height: 24,
                  //   width: 70,
                  //   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  //   decoration: BoxDecoration(
                  //     color: kPrimaryColor,
                  //     borderRadius: BorderRadius.circular(8.0),
                  //   ),
                  //   child: Center(
                  //     child: MyText(
                  //       text: '$distance ${'kilo_meter'.tr}',
                  //       size: 12,
                  //       weight: FontWeight.w700,
                  //       color: kSecondaryColor,
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      );
    // });
  }
}
