import 'package:gou/Services/mapbox_service.dart';
import 'package:gou/Widgets/driver_stats_widget.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/Widgets/pin_input_modal.dart';
import 'package:gou/Widgets/slide_to_start_button.dart';
import 'package:gou/Widgets/start_button.dart';
import 'package:gou/Widgets/start_trip_button_widget.dart';
import 'package:gou/Widgets/trip_min_data_widget.dart';
import 'package:gou/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/route_manager.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mapbox;
import 'package:get/get.dart';
import 'package:gou/controllers/home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController homeController = Get.put(HomeController());
  mapbox.MapboxMap? mapboxMapController;
  late mapbox.PointAnnotationManager annotationManager;
  
  bool existeDireccion = false;
  bool cargandoDireccion = false;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
    ever(homeController.isConnected, (connected) {
      if (connected) {
        homeController.startSimulatingRequests();
      } else {
        homeController.hasTripRequest.value = false;
      }
    });
  }

  Future<bool> _checkLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, habilita los servicios de ubicación'),
        ),
      );
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Permiso de ubicación denegado')),
        );
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Permiso de ubicación denegado permanentemente. Habilítalo en ajustes.',
          ),
        ),
      );
      return false;
    }

    return true;
  }

  void _handlePinVerification(String pin) {
    print("PIN ingresado: $pin");

    if (pin.length == 4) {
      Get.back(); // Cerrar el modal actual
      Get.snackbar(
        'PIN Correcto',
        'Viaje iniciado con éxito',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Aquí iría la lógica para iniciar el viaje
      // homeController.startTripNavigation();
    } else {
      Get.snackbar(
        'PIN Incorrecto',
        'Por favor ingrese un PIN válido',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  final geocoding = MapboxGeocoding(
    accessToken:
        'pk.eyJ1IjoibGxhZ3VuYW5rIiwiYSI6ImNtYmIzM2J4eTBnajUyaXExeGZ2cGJqODUifQ.txguCHmTHoXgA6GfdVYUyw',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          mapbox.MapWidget(
            onMapCreated: _onMapCreated,
            onCameraChangeListener: (mapbox.CameraChangedEventData data) {
              setState(() {
                existeDireccion = false;
              });
            },
            onTapListener: (data) async {},
          ),

          Positioned(
            top: 40,
            left: 16,
            right: 16, // asegúrate de que tenga espacio hacia la derecha
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: kPrimaryColor.withValues(alpha: .9),
                  child: IconButton(
                    icon: Icon(Icons.dehaze_rounded, color: kSecondaryColor),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 12),
                Spacer(),
                DriverStatsWidget(tripsCount: 23, distanceKm: 36),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: Obx(() {
        if (homeController.isTripSelected.value) {
          return Container(
            padding: const EdgeInsets.only(top: 12, bottom: 24),
            decoration: BoxDecoration(
              color: kPrimaryColor.withValues(alpha: .9),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TripMinDataWidget(),
                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: SlideToStartButton(
                        onSlideComplete: () {
                          homeController.initTrip();
                          print('Viaje iniciado!');
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        if (homeController.isInitTrip.value) {
          return Container(
            padding: const EdgeInsets.only(top: 12, bottom: 24),
            decoration: BoxDecoration(
              color: kPrimaryColor.withValues(alpha: .9),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TripMinDataWidget(),
                const SizedBox(height: 20),
                StartTripButtonWidget(),
              ],
            ),
          );
        }

        // Estado normal (sin viaje seleccionado)
        return Container(
          padding: const EdgeInsets.only(top: 12, bottom: 24),
          decoration: BoxDecoration(
            color: kPrimaryColor.withValues(alpha: .9),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: MyText(
                        size: 20,
                        text: homeController.statusText,
                        letterSpacing: 0.4,
                        weight: FontWeight.w600,
                        color: kBlackColor2,
                        onPressed: homeController.simulateTripRequest,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
      floatingActionButton: Obx(() {
        if (homeController.isConnected.value) {
          return const SizedBox.shrink();
        }

        return StartButton(
          onPressed: () {
            homeController.toggleConnection();
          },
          backgroundColor: kSecondaryColor,
          size: 80,
          child: const Icon(
            Icons.power_settings_new,
            color: kPrimaryColor,
            size: 40,
          ),
        );
      }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  void _onMapCreated(mapbox.MapboxMap controller) async {
    mapboxMapController = controller;

    // Ocultar el logo de Mapbox
    await mapboxMapController?.logo.updateSettings(
      mapbox.LogoSettings(enabled: false),
    );

    // Ocultar la barra de escala
    await mapboxMapController?.scaleBar.updateSettings(
      mapbox.ScaleBarSettings(enabled: false),
    );

    // Ocultar el botón de atribución
    await mapboxMapController?.attribution.updateSettings(
      mapbox.AttributionSettings(enabled: false),
    );

    // Limitar el mapa a Cuba desde el inicio
    await mapboxMapController?.setBounds(
      mapbox.CameraBoundsOptions(
        bounds: mapbox.CoordinateBounds(
          southwest: mapbox.Point(coordinates: mapbox.Position(-85.0, 19.0)),
          northeast: mapbox.Point(coordinates: mapbox.Position(-73.0, 24.0)),
          infiniteBounds: false,
        ),
        minZoom: 6.0,
        maxZoom: 18.0,
      ),
    );

    // Centrar inicialmente en el centro aproximado de Cuba
    await mapboxMapController?.setCamera(
      mapbox.CameraOptions(
        center: mapbox.Point(coordinates: mapbox.Position(-82.3666, 23.1136)),
        zoom: 10,
      ),
    );

    // Habilitar la ubicación en el mapa
    await mapboxMapController?.location.updateSettings(
      mapbox.LocationComponentSettings(enabled: true, pulsingEnabled: true),
    );

    // Verificar permisos antes de obtener la ubicación
    final hasPermission = await _checkLocationPermission();
    if (!hasPermission) return;

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      final lat = position.latitude;
      final lng = position.longitude;

      // Mover la cámara a la ubicación real del usuario
      await mapboxMapController?.flyTo(
        mapbox.CameraOptions(
          center: mapbox.Point(coordinates: mapbox.Position(lng, lat)),
          zoom: 16.0,
        ),
        mapbox.MapAnimationOptions(duration: 1000),
      );

      // Agregar marcador en la ubicación
      annotationManager =
          await mapboxMapController!.annotations.createPointAnnotationManager();
      await annotationManager.create(
        mapbox.PointAnnotationOptions(
          geometry: mapbox.Point(coordinates: mapbox.Position(lng, lat)),
          iconImage: "assets/images/favorited.png",
          iconSize: 1.5,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al obtener la ubicación: $e')),
      );
    }
  }
}
