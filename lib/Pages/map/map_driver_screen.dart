import 'package:gou/Services/mapbox_service.dart';
import 'package:gou/Widgets/address_map_search_widget.dart';
import 'package:gou/Widgets/address_to_search_widget.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/Widgets/ride_option_widget.dart';
import 'package:gou/Widgets/simple_app_bar.dart';
import 'package:gou/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gou/Widgets/my_button.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mapbox;
import 'package:shimmer/shimmer.dart';
import 'package:flutter/material.dart' show ModalBottomSheetRoute;

class MapDriverScreen extends StatefulWidget {
  const MapDriverScreen({super.key});

  @override
  State<MapDriverScreen> createState() => _MapDriverScreenState();
}

class _MapDriverScreenState extends State<MapDriverScreen> {
  mapbox.MapboxMap? mapboxMapController;
  late mapbox.PointAnnotationManager annotationManager;
  String direccionTexto =
      'Mueva el mapa para fijar la ubicación que desea marcar.';
  bool existeDireccion = false;
  bool cargandoDireccion = false;
  final Map<String, String> _cacheDirecciones = {};

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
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

  // MapboxMapController? _mapController;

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
              // final center = data.cameraState.center;
              // final lat = center.coordinates.lat;
              // final lng = center.coordinates.lng;
              // debugPrint('Cámara moviéndose: $lat, $lng');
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
                    icon: Icon(Icons.arrow_back, color: kSecondaryColor),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Sheet fijo
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.65,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(8.0)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: MyButton(
                            buttonText: 'Escoger Estandar',
                            onTap: () {},
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          decoration: BoxDecoration(
                            color: kSecondaryColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.calendar_month_outlined),
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // child: Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     // Barra de arrastre superior
              //     Center(
              //       child: Container(
              //         margin: const EdgeInsets.only(top: 8, bottom: 16),
              //         width: 40,
              //         height: 4,
              //         decoration: BoxDecoration(
              //           color: Colors.grey[300],
              //           borderRadius: BorderRadius.circular(2),
              //         ),
              //       ),
              //     ),

              //     // Título
              //     const Padding(
              //       padding: EdgeInsets.symmetric(horizontal: 16),
              //       child: Text(
              //         "9:41 REMBERTON LIGHTS",
              //         style: TextStyle(
              //           fontSize: 18,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //     ),
              //     const SizedBox(height: 4),
              //     const Padding(
              //       padding: EdgeInsets.symmetric(horizontal: 16),
              //       child: Text(
              //         "Rd\nWEST CAMPUS\nW. TH ST\nSt",
              //         style: TextStyle(fontSize: 16, color: Colors.grey),
              //       ),
              //     ),
              //     const SizedBox(height: 16),

              //     // Divider
              //     const Divider(height: 1, thickness: 1),
              //     const SizedBox(height: 8),

              //     // Título de sección
              //     const Padding(
              //       padding: EdgeInsets.symmetric(horizontal: 16),
              //       child: Text(
              //         "Choose a ride",
              //         style: TextStyle(
              //           fontSize: 20,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //     ),
              //     const SizedBox(height: 16),

              //     // Lista de opciones
              //     Expanded(
              //       child: ListView(
              //         padding: EdgeInsets.zero,
              //         children: [
              //           RideOption(
              //             icon: Icons.local_taxi,
              //             title: "UberX 24",
              //             time: "7:41 PM · 2 min away",
              //             price: "\$7.81",
              //             badge: "Faster",
              //           ),
              //           RideOption(
              //             icon: Icons.airport_shuttle,
              //             title: "UberXL",
              //             time: "7:40 PM · 2 min away",
              //             price: "\$12.68",
              //             badge: "Faster",
              //           ),
              //           RideOption(
              //             icon: Icons.airline_seat_recline_extra,
              //             title: "Comfort",
              //             time: "7:40 PM · 2 min away",
              //             price: "\$11.31",
              //             badge: "Faster",
              //           ),
              //           RideOption(
              //             icon: Icons.people,
              //             title: "Share",
              //             time: "7:49 - 7:49 PM · 2 min away",
              //             price: "\$5-7.47",
              //             badge: "Faster",
              //           ),
              //           RideOption(
              //             icon: Icons.explore,
              //             title: "Discover ...",
              //             time: "Explore more options",
              //             price: "",
              //             badge: "Faster",
              //           ),
              //         ],
              //       ),
              //     ),

              //     // Botón de selección
              //     MyButton(
              //       buttonText: 'Seleccione Estandar',
              //       onTap: () {},
              //     ),
              //   ],
              // ),
            ),
          ),
        ],
      ),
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
