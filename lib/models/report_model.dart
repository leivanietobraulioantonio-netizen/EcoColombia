import 'dart:typed_data';

/// ============================================================
/// ARCHIVO: lib/models/report_model.dart
/// QUÉ HACE: Define la estructura de un "Reporte Ciudadano" que
/// el usuario crea desde la pantalla de reportes (tipo de
/// problema, descripción, foto y coordenadas GPS).
/// CÓMO SE CONECTA: `screens/report_screen.dart` crea instancias
/// de esta clase y las guarda en una lista dentro de
/// `services/report_service.dart`, que luego alimenta el
/// historial visible en la misma pantalla.
/// ============================================================
class ReportModel {
  final String id;
  final String category; // Contaminación, Deforestación, Fauna, Residuos, Otro
  final String description;
  final Uint8List? photoBytes; // bytes de la imagen adjunta (puede ser null)
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;

  ReportModel({
    required this.id,
    required this.category,
    required this.description,
    this.photoBytes,
    this.latitude,
    this.longitude,
    required this.createdAt,
  });
}
