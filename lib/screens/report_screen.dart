import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../models/report_model.dart';
import '../services/report_service.dart';
import '../theme/app_theme.dart';

/// ============================================================
/// ARCHIVO: lib/screens/report_screen.dart
/// QUÉ HACE: Formulario de "Reporte Ciudadano" donde el usuario:
///  1) Elige una categoría de problema ambiental.
///  2) Escribe una descripción.
///  3) Adjunta una foto (galería o cámara) con `image_picker`.
///     La foto se guarda como bytes en memoria (Uint8List) y se
///     muestra con Image.memory, tanto en el formulario como en
///     el historial de reportes ya enviados.
///  4) Captura su ubicación GPS actual con `geolocator`.
///  5) Envía el reporte, que se guarda en `ReportService` y se
///     muestra en un historial debajo del formulario, incluyendo
///     la miniatura de la foto y las coordenadas GPS.
/// CÓMO SE CONECTA: Se navega aquí desde la tarjeta "Reporte
/// Ciudadano" en HomeScreen. Usa `models/report_model.dart` para
/// estructurar los datos y `services/report_service.dart` como
/// almacenamiento en memoria (reemplazable por Firebase/API real).
/// ============================================================
class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  final _reportService = ReportService();
  final _picker = ImagePicker();

  String _selectedCategory = 'Contaminación';
  final List<String> _categories = [
    'Contaminación',
    'Deforestación',
    'Fauna en riesgo',
    'Manejo de residuos',
    'Otro',
  ];

  Uint8List? _photoBytes;
  Position? _position;
  bool _isFetchingLocation = false;

  /// Abre el selector de imágenes (galería) para adjuntar evidencia.
  /// Lee la imagen como bytes (Uint8List) para que funcione igual en
  /// Web, Android e iOS.
  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      setState(() => _photoBytes = bytes);
    }
  }

  /// Solicita permisos y obtiene las coordenadas GPS actuales del usuario.
  Future<void> _getCurrentLocation() async {
    setState(() => _isFetchingLocation = true);
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('El servicio de ubicación está desactivado.');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Permiso de ubicación denegado.');
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Permiso de ubicación denegado permanentemente.');
      }

      final position = await Geolocator.getCurrentPosition();
      setState(() => _position = position);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo obtener la ubicación: $e')),
        );
      }
    } finally {
      setState(() => _isFetchingLocation = false);
    }
  }

  void _submitReport() {
    if (!_formKey.currentState!.validate()) return;

    final report = ReportModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      category: _selectedCategory,
      description: _descriptionController.text.trim(),
      photoBytes: _photoBytes,
      latitude: _position?.latitude,
      longitude: _position?.longitude,
      createdAt: DateTime.now(),
    );

    _reportService.addReport(report);

    setState(() {
      _descriptionController.clear();
      _photoBytes = null;
      _position = null;
      _selectedCategory = 'Contaminación';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text('✅ Reporte enviado. ¡Gracias por cuidar el medio ambiente!'),
        backgroundColor: AppTheme.primaryGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reporte Ciudadano')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nuevo reporte',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),

                // ---- Categoría del problema ----
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: const InputDecoration(
                      labelText: 'Categoría del problema'),
                  items: _categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedCategory = v!),
                ),
                const SizedBox(height: 14),

                // ---- Descripción ----
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Describe lo que observaste',
                    alignLabelWithHint: true,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Por favor describe el problema'
                      : null,
                ),
                const SizedBox(height: 14),

                // ---- Adjuntar foto ----
                OutlinedButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: Text(
                      _photoBytes == null ? 'Adjuntar foto' : 'Cambiar foto'),
                ),
                if (_photoBytes != null) ...[
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(_photoBytes!,
                        height: 160, fit: BoxFit.cover),
                  ),
                ],
                const SizedBox(height: 14),

                // ---- Ubicación GPS ----
                OutlinedButton.icon(
                  onPressed: _isFetchingLocation ? null : _getCurrentLocation,
                  icon: _isFetchingLocation
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.my_location),
                  label: Text(_position == null
                      ? 'Adjuntar ubicación GPS'
                      : 'Ubicación: ${_position!.latitude.toStringAsFixed(4)}, '
                          '${_position!.longitude.toStringAsFixed(4)}'),
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitReport,
                    icon: const Icon(Icons.send),
                    label: const Text('Enviar reporte'),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 40),

          // ---- Historial de reportes enviados en esta sesión ----
          Text('Mis reportes recientes',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          if (_reportService.reports.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text('Aún no has enviado reportes.',
                  style: TextStyle(color: Colors.grey)),
            )
          else
            ..._reportService.reports.map((r) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.report, color: AppTheme.alertRed),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(r.category,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(r.description),
                        const SizedBox(height: 6),
                        Text(
                          DateFormat('dd/MM/yyyy HH:mm').format(r.createdAt),
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey.shade600),
                        ),

                        // ---- Miniatura de la foto (si existe) ----
                        if (r.photoBytes != null) ...[
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.memory(r.photoBytes!,
                                height: 140, fit: BoxFit.cover),
                          ),
                        ],

                        // ---- Ubicación GPS (si existe) ----
                        if (r.latitude != null && r.longitude != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 16, color: AppTheme.skyBlue),
                              const SizedBox(width: 4),
                              Text(
                                '${r.latitude!.toStringAsFixed(4)}, ${r.longitude!.toStringAsFixed(4)}',
                                style: const TextStyle(
                                    fontSize: 12, color: AppTheme.skyBlue),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                )),
        ],
      ),
    );
  }
}
