import 'package:gou/Pages/dispatch/order_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/constants.dart';
import 'package:gou/models/dispatchs.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/constants/assets.dart';

class DispatchWidget extends StatelessWidget {
  const DispatchWidget({super.key, required this.dispatch});

  final Dispatch dispatch;

  Color getStatusColor(String status) {
    switch (status) {
      case 'TRANSPORTANDO':
        return kDeliveryStatusColor;
      case 'COMPLETADO':
        return kCompleteStatusColor;
      case 'PREPARANDO':
        return kPrepareStatusColor;
      default:
        return kDeliveryStatusColor;
    }
  }

  void _navigateToDispatchScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OrderListScreen(plantId: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orderCount = dispatch.orderCount;
    final deliveryOrderCount = dispatch.deliveryOrderCount;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      width: size.width,
      decoration: BoxDecoration(
        color: dispatch.hasIncidence ? kIncidenceColor : kPrimaryColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: kBlackColor.withValues(alpha: 0.03),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(7, 7),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _navigateToDispatchScreen(context),
          borderRadius: BorderRadius.circular(15),
          splashColor: kPrimaryColor.withValues(alpha: .1),
          highlightColor: kPrimaryColor.withValues(alpha: .1),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header con nombre y flecha
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      text: dispatch.driverName,
                      size: 16,
                      weight: FontWeight.w700,
                      color: kBlackColor2,
                      paddingBottom: 2,
                    ),
                    RotatedBox(
                      quarterTurns: 0,
                      child: Image.asset(
                        Assets.imagesArrowRight,
                        height: 18,
                        color: dispatch.hasIncidence
                            ? kBlackColor2
                            : kGreyColor2,
                      ),
                    ),
                  ],
                ),

                // Vehículo
                MyText(
                  text: dispatch.vehicle,
                  size: 14,
                  weight: FontWeight.w400,
                  color: kBlackColor2,
                  paddingBottom: 7,
                ),

                // Status, incidencias y conteo de órdenes
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Estado
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: getStatusColor(dispatch.status),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: MyText(
                        text: dispatch.status,
                        size: 12,
                        weight: FontWeight.w700,
                        color: kPrimaryColor,
                        paddingBottom: 2,
                      ),
                    ),

                    // Incidencias (si hay)
                    if (dispatch.hasIncidence)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: MyText(
                          text: dispatch.incidenceCount,
                          size: 12,
                          weight: FontWeight.w700,
                          color: kPrimaryColor,
                          paddingBottom: 2,
                        ),
                      ),

                    // Conteo entregas
                    MyText(
                      text: '$deliveryOrderCount / $orderCount',
                      size: 12,
                      weight: FontWeight.w700,
                      color: dispatch.hasIncidence
                          ? kBlackColor2
                          : kGreyColor2,
                      paddingBottom: 2,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
