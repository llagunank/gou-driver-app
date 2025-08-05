import 'package:gou/Pages/dispatch/order_complete_screen.dart';
import 'package:gou/Widgets/delivery_card.dart';
import 'package:gou/Widgets/order_details_description_widget.dart';
import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/Widgets/my_button.dart';
import 'package:gou/Widgets/simple_app_bar.dart';
import 'package:gou/models/orders.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:gou/constants/assets.dart';

class OrderScreen extends StatefulWidget {
  final String data;

  const OrderScreen({super.key, required this.data});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  Color getStatusColor(String status) {
    switch (status) {
      case 'TRANSPORTANDO':
        return kDeliveryStatusColor;
      case 'COMPLETADO':
        return kCompleteStatusColor;
      case 'PREPARANDO':
        return kPrepareStatusColor;
      default:
        return kGreyColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = Order.fromJson(jsonDecode(widget.data));

    // return Obx(() {
    return Scaffold(
      appBar: simpleAppBar(
        title: 'Detalles de la orden',
        titleWeight: FontWeight.w700,
        isDark: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              physics: BouncingScrollPhysics(),
              children: [
                DeliveryCard(
                  order: order,
                  // onTap: () => Get.to(() => DeliveryOptions()),
                  onTap: () => {},
                ),
                SizedBox(height: 20),
                Container(
                  decoration: ContainerDec.border3R14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MyText(
                        paddingRight: 0,
                        paddingTop: 20,
                        paddingLeft: 15,
                        text: order.code,
                        letterSpacing: 0.3,
                        size: 18,
                        weight: FontWeight.w700,
                        color: kBlackColor2,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MyText(
                                  text: 'Cliente:',
                                  size: 14,
                                  weight: FontWeight.w700,
                                  color: kBlackColor2,
                                ),
                                MyText(
                                  text: order.client,
                                  size: 14,
                                  weight: FontWeight.w500,
                                  color: kBlackColor2,
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MyText(
                                  text: 'Carne:',
                                  size: 14,
                                  weight: FontWeight.w700,
                                  color: kBlackColor2,
                                ),
                                MyText(
                                  text: order.ci,
                                  size: 14,
                                  weight: FontWeight.w500,
                                  color: kBlackColor2,
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MyText(
                                  text: 'Telefono:',
                                  size: 14,
                                  weight: FontWeight.w700,
                                  color: kBlackColor2,
                                ),
                                MyText(
                                  text: order.phone,
                                  size: 14,
                                  weight: FontWeight.w500,
                                  color: kBlackColor2,
                                ),
                              ],
                            ),
                            SizedBox(height: 15),
                            Container(height: 1, color: kBorderColor3),
                            SizedBox(height: 15),

                            if (order.fragil)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: MyText(
                                    text: 'PRODUCTO FRAGIL',
                                    size: 16,
                                    weight: FontWeight.w700,
                                    color: kPrimaryColor,
                                    paddingBottom: 2,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      Container(height: 1, color: kBorderColor3),
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                MyText(
                                  text: 'Estado:',
                                  size: 14,
                                  weight: FontWeight.w700,
                                  color: kBlackColor2,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: getStatusColor(order.status),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: MyText(
                                    text: order.status,
                                    size: 12,
                                    weight: FontWeight.w700,
                                    color: kPrimaryColor,
                                    paddingBottom: 2,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: kGreyColor10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    MyText(
                                      text: 'Distribuidor',
                                      size: 18,
                                      weight: FontWeight.w700,
                                      // paddingBottom: 17,
                                      color: kBlackColor2,
                                    ),
                                  ],
                                ),
                              ),
                              RotatedBox(
                                quarterTurns: 0,
                                child: Image.asset(
                                  Assets.imagesArrowRight,
                                  color: kBlackColor,
                                  height: 24,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    MyText(
                                      text: 'Juan Miguel Garcia de la Cruz',
                                      size: 14,
                                      weight: FontWeight.w500,
                                      color: kBlackColor2,
                                    ),
                                    MyText(
                                      paddingTop: 8,
                                      text: 'W801009',
                                      size: 14,
                                      color: kGreyColor5,
                                      weight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: MyButton(onTap: () {}, buttonText: "Asignar Distribuidor"),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: MyButton(
              onTap: () => Get.to(() => OrderCompleteScreen(order: order)), 
              buttonText: "Completar Orden"
            ),
          ),
        ],
      ),
      backgroundColor: kSeoulColor3,
      // appBar: AppBar(title: const Text('Detalles de la Orden')),
      // body: ScrollConfiguration(
      //   behavior: ScrollBehavior(),
      //   child: GlowingOverscrollIndicator(
      //     axisDirection: AxisDirection.down,
      //     color: kSeoulColor3.withValues(alpha: 0.05),
      //     child: CustomScrollView(
      //       physics: ClampingScrollPhysics(),
      //       slivers: [
      //         SliverPadding(
      //           padding: EdgeInsets.only(top: 26),
      //           sliver: SliverToBoxAdapter(
      //             child: ListView(
      //               shrinkWrap: true,
      //               physics: NeverScrollableScrollPhysics(),
      //               padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      //               children: [
      //                 MyText(
      //                   // paddingTop: 10,
      //                   text: order.code,
      //                   size: 24,
      //                   weight: FontWeight.w700,
      //                   color: kSecondaryColor,
      //                   // paddingBottom: 6,
      //                 ),
      //                 SizedBox(height: 15),
      //                 OrderDetailsDescription(order: order),
      //               ],
      //             ),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
    // });
  }
}
