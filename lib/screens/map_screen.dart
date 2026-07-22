import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/map_point_model.dart';
import '../services/environmental_data_service.dart';
import '../theme/app_theme.dart';

/// ============================================================
/// ARCHIVO: lib/screens/map_screen.dart
/// QUÉ HACE: Muestra un mapa de Colombia (usando flutter_map con
/// tiles de OpenStreetMap, que NO requiere API Key de Google) con
/// 3 capas de información que el usuario puede encender/apagar:
///   1) Puntos de contaminación (rojo)
///   2) Áreas protegidas (verde)
///   3) Estaciones de calidad del aire (azul)
/// Al tocar un marcador se abre un panel inferior con el detalle.
/// CÓMO SE CONECTA: Obtiene los datos desde
/// `EnvironmentalDataService.getAllPoints()` y se navega a esta
/// pantalla desde la tarjeta "Mapa Interactivo" en HomeScreen.
/// ============================================================
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final List<MapPointModel> _allPoints =
      EnvironmentalDataService.getAllPoints();

  // Controla qué capas están visibles. Por defecto, todas activas.
  bool _showContamination = true;
  bool _showProtectedAreas = true;
  bool _showAirQuality = true;

  // Centro aproximado de Colombia (Bogotá) como vista inicial.
  static const LatLng _initialCenter = LatLng(4.6097, -74.0817);

  Color _colorForLayer(MapLayerType type) {
    switch (type) {
      case MapLayerType.contamination:
        return AppTheme.alertRed;
      case MapLayerType.protectedArea:
        return AppTheme.primaryGreen;
      case MapLayerType.airQuality:
        return AppTheme.skyBlue;
    }
  }

  IconData _iconForLayer(MapLayerType type) {
    switch (type) {
      case MapLayerType.contamination:
        return Icons.warning_rounded;
      case MapLayerType.protectedArea:
        return Icons.park_rounded;
      case MapLayerType.airQuality:
        return Icons.air_rounded;
    }
  }

  List<MapPointModel> get _visiblePoints {
    return _allPoints.where((p) {
      if (p.layerType == MapLayerType.contamination) return _showContamination;
      if (p.layerType == MapLayerType.protectedArea) return _showProtectedAreas;
      return _showAirQuality;
    }).toList();
  }

  void _showPointDetail(MapPointModel point) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_iconForLayer(point.layerType),
                    color: _colorForLayer(point.layerType)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(point.title,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(point.description, style: const TextStyle(fontSize: 14)),
            if (point.severity != 'N/A') ...[
              const SizedBox(height: 10),
              Chip(
                label: Text('Severidad: ${point.severity}'),
                backgroundColor:
                    _colorForLayer(point.layerType).withOpacity(0.15),
              ),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mapa Interactivo')),
      body: Column(
        children: [
          // ---- Panel de control de capas ----
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Contaminación'),
                  avatar: const Icon(Icons.warning_rounded, size: 18),
                  selected: _showContamination,
                  selectedColor: AppTheme.alertRed.withOpacity(0.2),
                  onSelected: (v) => setState(() => _showContamination = v),
                ),
                FilterChip(
                  label: const Text('Áreas protegidas'),
                  avatar: const Icon(Icons.park_rounded, size: 18),
                  selected: _showProtectedAreas,
                  selectedColor: AppTheme.primaryGreen.withOpacity(0.2),
                  onSelected: (v) => setState(() => _showProtectedAreas = v),
                ),
                FilterChip(
                  label: const Text('Calidad del aire'),
                  avatar: const Icon(Icons.air_rounded, size: 18),
                  selected: _showAirQuality,
                  selectedColor: AppTheme.skyBlue.withOpacity(0.2),
                  onSelected: (v) => setState(() => _showAirQuality = v),
                ),
              ],
            ),
          ),

          // ---- Mapa ----
          Expanded(
            child: FlutterMap(
              options: const MapOptions(
                initialCenter: _initialCenter,
                initialZoom: 5.2,
                minZoom: 4,
                maxZoom: 17,
              ),
              children: [
                // Capa base de mapa (OpenStreetMap, gratuita, sin API Key)
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.ecocolombia.app360',
                ),
                // Capa de marcadores según los filtros activos
                MarkerLayer(
                  markers: _visiblePoints.map((point) {
                    return Marker(
                      point: point.position,
                      width: 42,
                      height: 42,
                      child: GestureDetector(
                        onTap: () => _showPointDetail(point),
                        child: Container(
                          decoration: BoxDecoration(
                            color: _colorForLayer(point.layerType),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 4),
                            ],
                          ),
                          child: Icon(_iconForLayer(point.layerType),
                              color: Colors.white, size: 20),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
