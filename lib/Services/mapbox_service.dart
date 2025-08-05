import 'package:http/http.dart' as http;
import 'dart:convert';

class MapboxGeocoding {
  static const String _baseUrl = "https://api.mapbox.com/geocoding/v5/mapbox.places";
  final String accessToken;

  MapboxGeocoding({required this.accessToken});

  Future<String> reverseGeocode(double lng, double lat) async {
    final url = Uri.parse(
      '$_baseUrl/$lng,$lat.json?access_token=$accessToken&language=es&types=address'
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _extractAddress(data);
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error en geocoding: $e');
    }
  }

  String _extractAddress(Map<String, dynamic> data) {
    if (data['features'] != null && data['features'].isNotEmpty) {
      return data['features'][0]['place_name_es'] ?? 
             data['features'][0]['place_name'] ??
             "Dirección no encontrada";
    }
    return "Sin resultados";
  }
}