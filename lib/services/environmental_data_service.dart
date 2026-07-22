import 'package:latlong2/latlong.dart';
import '../models/map_point_model.dart';

/// ============================================================
/// ARCHIVO: lib/services/environmental_data_service.dart
/// QUÉ HACE: Simula una fuente de datos ambientales (en un proyecto
/// real, aquí se reemplazaría por una llamada HTTP a una API del
/// IDEAM, SIAC o una base de datos propia mediante `http` package).
/// Entrega listas de puntos de contaminación, áreas protegidas y
/// estaciones de calidad del aire distribuidas en ciudades reales
/// de Colombia.
/// CÓMO SE CONECTA: `screens/map_screen.dart` llama a
/// `EnvironmentalDataService.getAllPoints()` para pintar los
/// marcadores según la capa activa.
/// ============================================================
class EnvironmentalDataService {
  static List<MapPointModel> getAllPoints() {
    return [
      // ---- Puntos de contaminación ----
      MapPointModel(
        id: 'cont_1',
        title: 'Río Bogotá - Sector Fontibón',
        description:
            'Alta concentración de vertimientos industriales. Nivel de oxígeno disuelto crítico.',
        position: const LatLng(4.6684, -74.1469),
        layerType: MapLayerType.contamination,
        severity: 'Alta',
      ),
      MapPointModel(
        id: 'cont_2',
        title: 'Bahía de Cartagena',
        description:
            'Presencia de residuos plásticos y derrames ocasionales de hidrocarburos.',
        position: const LatLng(10.3910, -75.4794),
        layerType: MapLayerType.contamination,
        severity: 'Media',
      ),
      MapPointModel(
        id: 'cont_3',
        title: 'Río Medellín (Aburrá)',
        description:
            'Contaminación por aguas residuales domésticas e industriales.',
        position: const LatLng(6.2518, -75.5636),
        layerType: MapLayerType.contamination,
        severity: 'Alta',
      ),
      MapPointModel(
        id: 'cont_4',
        title: 'Zona Industrial de Yumbo',
        description:
            'Emisiones atmosféricas elevadas provenientes de plantas industriales.',
        position: const LatLng(3.5833, -76.4936),
        layerType: MapLayerType.contamination,
        severity: 'Media',
      ),

      // ---- Áreas protegidas ----
      MapPointModel(
        id: 'area_1',
        title: 'Parque Nacional Natural Los Nevados',
        description:
            'Ecosistema de páramo, fuente hídrica vital para el Eje Cafetero.',
        position: const LatLng(4.8894, -75.3269),
        layerType: MapLayerType.protectedArea,
      ),
      MapPointModel(
        id: 'area_2',
        title: 'PNN Amacayacu',
        description: 'Selva amazónica con altísima biodiversidad en Amazonas.',
        position: const LatLng(-3.6667, -70.2833),
        layerType: MapLayerType.protectedArea,
      ),
      MapPointModel(
        id: 'area_3',
        title: 'Santuario de Fauna y Flora Los Flamencos',
        description:
            'Humedal costero en La Guajira, hábitat de flamencos rosados.',
        position: const LatLng(11.3667, -73.2333),
        layerType: MapLayerType.protectedArea,
      ),
      MapPointModel(
        id: 'area_4',
        title: 'PNN Chingaza',
        description: 'Páramo que abastece de agua a Bogotá y la Sabana.',
        position: const LatLng(4.5167, -73.75),
        layerType: MapLayerType.protectedArea,
      ),

      // ---- Estaciones de calidad del aire ----
      MapPointModel(
        id: 'air_1',
        title: 'Estación Kennedy - Bogotá',
        description: 'Índice de calidad del aire: Moderado (PM2.5: 42 µg/m³).',
        position: const LatLng(4.6285, -74.1536),
        layerType: MapLayerType.airQuality,
        severity: 'Media',
      ),
      MapPointModel(
        id: 'air_2',
        title: 'Estación Centro - Bucaramanga',
        description: 'Índice de calidad del aire: Bueno (PM2.5: 18 µg/m³).',
        position: const LatLng(7.1193, -73.1227),
        layerType: MapLayerType.airQuality,
        severity: 'Baja',
      ),
      MapPointModel(
        id: 'air_3',
        title: 'Estación Sur - Medellín',
        description:
            'Índice de calidad del aire: Dañino para sensibles (PM2.5: 58 µg/m³).',
        position: const LatLng(6.2076, -75.5734),
        layerType: MapLayerType.airQuality,
        severity: 'Alta',
      ),
    ];
  }
}
