import 'package:latlong2/latlong.dart';

/// ============================================================
/// ARCHIVO: lib/models/map_point_model.dart
/// QUÉ HACE: Define la estructura de datos de cada punto que se
/// dibuja en el mapa interactivo (contaminación, área protegida
/// o estación de indicador ambiental).
/// CÓMO SE CONECTA: Es usado por `services/environmental_data_service.dart`
/// (que genera/entrega la lista de puntos) y por
/// `screens/map_screen.dart` (que los pinta como marcadores).
/// ============================================================

/// Tipos de capa que el usuario puede activar/desactivar en el mapa.
enum MapLayerType { contamination, protectedArea, airQuality }

class MapPointModel {
  final String id;
  final String title;
  final String description;
  final LatLng position;
  final MapLayerType layerType;
  final String
      severity; // 'Alta', 'Media', 'Baja' o 'N/A' para áreas protegidas

  MapPointModel({
    required this.id,
    required this.title,
    required this.description,
    required this.position,
    required this.layerType,
    this.severity = 'N/A',
  });
}
