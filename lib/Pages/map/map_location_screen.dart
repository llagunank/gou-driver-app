import 'package:gou/Pages/map/map_driver_screen.dart';
import 'package:gou/Services/mapbox_service.dart';
import 'package:gou/Widgets/address_map_search_widget.dart';
import 'package:gou/Widgets/address_to_search_widget.dart';
import 'package:gou/Widgets/my_text.dart';
import 'package:gou/Widgets/simple_app_bar.dart';
import 'package:gou/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gou/Widgets/my_button.dart';
import 'package:get/route_manager.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mapbox;
import 'package:shimmer/shimmer.dart';

class MapLocationScreen extends StatefulWidget {
  const MapLocationScreen({super.key});

  @override
  State<MapLocationScreen> createState() => _MapLocationScreenState();
}

class _MapLocationScreenState extends State<MapLocationScreen> {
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
            onTapListener: (data) async {
              // final center = await mapboxMapController?.getCameraState();
              // final lat = center?.center.coordinates.lat as double;
              // final lng = center?.center.coordinates.lng as double;

              // final cacheKey =
              //     '${lat.toStringAsFixed(5)}_${lng.toStringAsFixed(5)}';

              // if (_cacheDirecciones.containsKey(cacheKey)) {
              //   setState(() {
              //     direccionTexto = _cacheDirecciones[cacheKey]!;
              //     cargandoDireccion = false;
              //   });
              // } else {
              //   // Reverse Geocoding aquí
              //   setState(() => cargandoDireccion = true);
              //   try {
              //     final direccion = await geocoding.reverseGeocode(lng, lat);

              //     // Actualiza el texto
              //     setState(() {
              //       direccionTexto = direccion;
              //       cargandoDireccion = false;
              //     });
              //   } catch (e) {
              //     debugPrint('Error: ${e.toString()}');
              //   }
              // }
            },
          ),

          Center(
            child: IgnorePointer(
              child: Image.asset('assets/images/pin1.png', height: 60),
            ),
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
                const SizedBox(width: 12), // espacio entre botón y TextField
                Expanded(child: AddressMapField()),
              ],
            ),
          ),

          // Bottom Sheet fijo
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              decoration: BoxDecoration(
                color: kPrimaryColor.withValues(alpha: .9),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: MyText(
                      size: 16,
                      text: 'Seleccione Ubicación de recogida',
                      letterSpacing: 0.4,
                      weight: FontWeight.w600,
                      color: kBlackColor2,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.black54),
                      SizedBox(width: 8),

                      Expanded(
                        child:
                            cargandoDireccion
                                ? Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: double.infinity,
                                        height: 19,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Container(
                                        width: 200,
                                        height: 19,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                                : MyText(
                                  size: 16,
                                  text: direccionTexto,
                                  letterSpacing: 0.4,
                                  weight: FontWeight.w400,
                                  color: kBlackColor2,
                                  maxLines: 2,
                                ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  MyButton(
                    buttonText: existeDireccion ? 'Continuar' : 'Confirmar recogida',
                    onTap: () async {
                      if(existeDireccion) {
                        setState(() {
                          cargandoDireccion = false;
                          existeDireccion = false;
                        });
                        Get.to(() => MapDriverScreen());
                      }
                      final center =
                          await mapboxMapController?.getCameraState();
                      final lat = center?.center.coordinates.lat as double;
                      final lng = center?.center.coordinates.lng as double;

                      final cacheKey =
                          '${lat.toStringAsFixed(5)}_${lng.toStringAsFixed(5)}';

                      if (_cacheDirecciones.containsKey(cacheKey)) {
                        setState(() {
                          direccionTexto = _cacheDirecciones[cacheKey]!;
                          cargandoDireccion = false;
                          existeDireccion = true;
                        });
                      } else {
                        // Reverse Geocoding aquí
                        setState(() => cargandoDireccion = true);
                        try {
                          final direccion = await geocoding.reverseGeocode(
                            lng,
                            lat,
                          );

                          // Actualiza el texto
                          setState(() {
                            direccionTexto = direccion;
                            cargandoDireccion = false;
                            existeDireccion = true;
                          });
                        } catch (e) {
                          debugPrint('Error: ${e.toString()}');
                        }
                      }
                    },
                  ),
                ],
              ),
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
