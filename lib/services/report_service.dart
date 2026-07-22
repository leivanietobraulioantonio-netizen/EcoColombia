import '../models/report_model.dart';

/// ============================================================
/// ARCHIVO: lib/services/report_service.dart
/// QUÉ HACE: Actúa como un almacenamiento simple en memoria
/// (patrón Singleton) para los reportes ciudadanos creados por
/// el usuario durante la sesión. En una versión de producción,
/// este archivo se reemplazaría por llamadas a Firebase Firestore
/// o a una API REST propia (usando el package `http`).
/// CÓMO SE CONECTA: `screens/report_screen.dart` llama a
/// `ReportService().addReport(...)` al enviar el formulario, y a
/// `ReportService().reports` para mostrar el historial de reportes
/// enviados en la misma pantalla.
/// ============================================================
class ReportService {
  // Patrón Singleton: una sola instancia compartida en toda la app.
  static final ReportService _instance = ReportService._internal();
  factory ReportService() => _instance;
  ReportService._internal();

  final List<ReportModel> _reports = [];

  List<ReportModel> get reports => List.unmodifiable(_reports.reversed);

  void addReport(ReportModel report) {
    _reports.add(report);
  }
}
