import 'package:get/get.dart';
import 'package:gou/Widgets/trip_request_modal.dart';
import 'package:flutter/material.dart';

class HomeController extends GetxController {
  var isConnected = false.obs;
  var hasTripRequest = false.obs;
  var isTripSelected = false.obs;
  var isInitTrip = false.obs;
  
  String get statusText => isConnected.value ? 'Está conectado' : 'Está desconectado';
  
  void toggleConnection() {
    isConnected.value = !isConnected.value;
  }

  void selectTrip() {
    isTripSelected.value = true;
  }

  void initTrip() {
    isTripSelected.value = false;
    isInitTrip.value = true;
  }
  
  // Simular una nueva solicitud de viaje
  void simulateTripRequest() {
    hasTripRequest.value = true;
    Get.bottomSheet(
      const TripRequestModal(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      enableDrag: true,
      isDismissible: true,
      enterBottomSheetDuration: const Duration(milliseconds: 500),
      exitBottomSheetDuration: const Duration(milliseconds: 300),
    );
  }
  
  // Para propósitos de demostración, simular solicitudes periódicas
  void startSimulatingRequests() {
    if (isConnected.value) {
      // Simular una solicitud cada 30 segundos
      Future.delayed(const Duration(seconds: 30), () {
        if (isConnected.value && !hasTripRequest.value) {
          simulateTripRequest();
          startSimulatingRequests(); // Continuar simulando
        }
      });
    }
  }
}