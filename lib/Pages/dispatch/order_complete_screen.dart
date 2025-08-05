import 'package:gou/Widgets/delivery_card.dart';
// import 'package:gou/Widgets/incident_type_widget.dart';
import 'package:gou/Widgets/order_details_description_widget.dart';
import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/Widgets/my_button.dart';
import 'package:gou/Widgets/camera_button_widget.dart';
import 'package:gou/Widgets/simple_app_bar.dart';
import 'package:gou/models/orders.dart';
import 'package:gou/models/incident_type.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'package:gou/constants/assets.dart';

class OrderCompleteScreen extends StatefulWidget {
  final Order order;

  const OrderCompleteScreen({super.key, required this.order});

  @override
  State<OrderCompleteScreen> createState() => _OrderCompleteScreenState();
}

class _OrderCompleteScreenState extends State<OrderCompleteScreen> {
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

  bool hasIncident = false;

  @override
  Widget build(BuildContext context) {
    // final order = Order.fromJson(jsonDecode(widget.order));
    final List<IncidentType> incidentTypes = [
      IncidentType(id: '1', name: 'Paquete dañado'),
      IncidentType(id: '2', name: 'No se encontró al cliente'),
      IncidentType(id: '3', name: 'Dirección incorrecta'),
      IncidentType(id: '4', name: 'Cliente rechazó el pedido'),
    ];

    // return Obx(() {
    return Scaffold(
      appBar: simpleAppBar(
        title: 'Completar orden',
        titleWeight: FontWeight.w700,
        isDark: false,
      ),
      backgroundColor: kSeoulColor3,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              physics: BouncingScrollPhysics(),
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: kLightGreenColor2,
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
                                      text: 'Importante!',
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
                                      text:
                                          'Ajustese al procedimiento de distribucion, si tiene dudas consulte aqui.',
                                      size: 14,
                                      weight: FontWeight.w500,
                                      color: kBlackColor2,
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
                SizedBox(height: 20),
                SwitchListTile(
                  title: MyText(
                    text: '¿Tiene incidencias?',
                    size: 16,
                    weight: FontWeight.w700,
                    color: kBlackColor2,
                  ),
                  value: hasIncident,
                  onChanged: (bool value) {
                    setState(() {
                      hasIncident = value;
                    });
                  },
                ),
                SizedBox(height: 20),
                Container(
                  decoration: ContainerDec.border3R14,
                  child: TextFormField(
                    maxLines: 5,
                    style: TextStyle(fontSize: 14, color: kBlackColor2),
                    decoration: InputDecoration(
                      fillColor: kSeoulColor1,
                      filled: true,
                      counterText: '',
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 21,
                        vertical: 16.5,
                      ),
                      hintText: 'Observaciones',
                      hintStyle: TextStyle(fontSize: 13.5, color: kGreyColor8),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14.0),
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14.0),
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        height: 150, // 🔥 Altura deseada
                        decoration: ContainerDec.border3R14,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        child: const CameraButton(),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 150, // 🔥 Altura deseada
                        decoration: ContainerDec.border3R14,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        child: const CameraButton(),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 150, // 🔥 Altura deseada
                        decoration: ContainerDec.border3R14,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        child: const CameraButton(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: MyButton(onTap: () {}, buttonText: "Completar Orden"),
          ),
        ],
      ),
    );
    // });
  }
}
