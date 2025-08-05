// lib/Widgets/trip_request_modal.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gou/constants/color.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:get/get.dart';
import 'package:gou/controllers/home_controller.dart';

class TripRequestModal extends StatefulWidget {
  const TripRequestModal({super.key});

  @override
  State<TripRequestModal> createState() => _TripRequestModalState();
}

class _TripRequestModalState extends State<TripRequestModal> {
  Timer? _timer;
  double _progressValue = 1.0; // Valor inicial (100%)
  int _secondsRemaining = 10; // Segundos restantes
  final HomeController homeController = Get.put(HomeController());

  @override
  void initState() {
    super.initState();
    // Iniciar temporizador para la animación de progreso
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!mounted) return;
      
      setState(() {
        _secondsRemaining = 10 - (timer.tick / 10).floor();
        _progressValue = 1.0 - (timer.tick / 100.0);
        
        // Cerrar cuando el tiempo se agote
        if (timer.tick >= 100) {
          timer.cancel();
          Get.back(); // Cerrar modal al terminar
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: kSecondaryColor,
            width: 2.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.person, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      MyText(
                        text: 'Taxi',
                        size: 14,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
                
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _timer?.cancel();
                    Get.back();
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  color: kSecondaryColor,
                  iconSize: 22,
                ),
              ],
            ),
            
            const SizedBox(height: 4),
            _buildModalContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildModalContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [ 
            MyText(
              text: '1056.25 CUP',
              size: 32,
              weight: FontWeight.w600,
              color: kBlackColor2,
            ),
          ]
        ),
        const SizedBox(height: 5),
        Row(
          children: [ 
            MyText(
              text: 'A 7 min (6.9 km)',
              size: 14,
              color: kBlackColor2,
            ),
          ]
        ),
        const SizedBox(height: 20),
        Row(
          children: [ 
            Icon(Icons.star, color: kSecondaryColor, size: 20),
            const SizedBox(width: 5),
            MyText(
              text: '4.8 (120 viajes)',
              size: 14,
              color: kBlackColor2,
            ),
          ]
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Icon(Icons.circle, color: kSecondaryColor, size: 12),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: MyText(
                          text: '162 e/ AVENIDA 7MA y 7 A, Alturas De Alamar',
                          size: 16,
                          color: kBlackColor2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Icon(Icons.square, color: kSecondaryColor, size: 12),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: MyText(
                          text: 'Zequeira e/ Cruz del Padre y Consejero Arango, Latinoamericano, Cerro, La Habana',
                          size: 16,
                          color: kBlackColor2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [ 
            MyText(
              text: 'Viaje: 14 min (4.7 km)',
              size: 16,
              color: kBlackColor2,
              weight: FontWeight.w600,
            ),
          ]
        ),
        
        const SizedBox(height: 20),
        
        // Botón con efecto de barra de progreso
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  _timer?.cancel();
                  homeController.selectTrip();
                  Get.back();
                },
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: kSecondaryColor.withValues(alpha: .40),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Stack(
                    children: [
                      // Barra de progreso
                      Align(
                        alignment: Alignment.centerLeft,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 100),
                          width: MediaQuery.of(context).size.width * _progressValue,
                          decoration: BoxDecoration(
                            color: kSecondaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      
                      // Texto del botón (centrado)
                      Center(
                        child: MyText(
                          text: 'Aceptar',
                          size: 16,
                          weight: FontWeight.w600,
                          color: Colors.white,
                          uppercase: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}