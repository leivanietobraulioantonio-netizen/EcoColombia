import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';

/// ============================================================
/// ARCHIVO: lib/screens/calculator_screen.dart
/// QUÉ HACE: Calculadora interactiva de huella ecológica. El
/// usuario mueve 4 sliders (energía, agua, transporte, residuos)
/// que representan hábitos de consumo. Con cada cambio se
/// recalcula en tiempo real:
///   - Un puntaje total de huella (0-100, menor es mejor).
///   - Un gráfico de pastel (fl_chart) con el aporte de cada
///     categoría.
///   - Una lista de recomendaciones personalizadas según qué
///     categoría tiene el consumo más alto.
/// CÓMO SE CONECTA: Se navega aquí desde la tarjeta "Huella
/// Ecológica" en HomeScreen. Es independiente de los demás
/// módulos (no requiere servicios externos).
/// ============================================================
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Cada valor va de 0 (mínimo consumo/impacto) a 100 (máximo).
  double _energy = 50;
  double _water = 50;
  double _transport = 50;
  double _waste = 50;

  double get _totalScore => (_energy + _water + _transport + _waste) / 4;

  String get _resultLabel {
    if (_totalScore < 34) return 'Huella BAJA 🌱';
    if (_totalScore < 67) return 'Huella MODERADA 🌤️';
    return 'Huella ALTA 🔥';
  }

  Color get _resultColor {
    if (_totalScore < 34) return AppTheme.primaryGreen;
    if (_totalScore < 67) return AppTheme.earthYellow;
    return AppTheme.alertRed;
  }

  /// Genera recomendaciones dinámicas según la categoría con
  /// mayor impacto declarado por el usuario.
  List<String> get _recommendations {
    final Map<String, double> values = {
      'energía': _energy,
      'agua': _water,
      'transporte': _transport,
      'residuos': _waste,
    };
    final sorted = values.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final List<String> tips = [];

    for (final entry in sorted.take(2)) {
      if (entry.value < 40) continue; // solo sugiere si el consumo es relevante
      switch (entry.key) {
        case 'energía':
          tips.add(
              '💡 Cambia bombillas por LED y desconecta aparatos en stand-by.');
          break;
        case 'agua':
          tips.add(
              '💧 Cierra la llave mientras te enjabonas y revisa fugas en casa.');
          break;
        case 'transporte':
          tips.add(
              '🚲 Usa bicicleta, transporte público o comparte vehículo cuando puedas.');
          break;
        case 'residuos':
          tips.add(
              '♻️ Separa tus residuos en reciclables, orgánicos y no aprovechables.');
          break;
      }
    }

    if (tips.isEmpty) {
      tips.add(
          '🎉 ¡Excelente! Tus hábitos actuales generan un bajo impacto ambiental.');
    }
    return tips;
  }

  Widget _buildSlider({
    required String label,
    required IconData icon,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppTheme.primaryGreen),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            const Spacer(),
            Text('${value.round()}%'),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: 100,
          divisions: 20,
          activeColor: AppTheme.primaryGreen,
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Huella Ecológica')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Ajusta los sliders según tus hábitos habituales de consumo:',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),

          _buildSlider(
            label: 'Consumo de energía',
            icon: Icons.bolt,
            value: _energy,
            onChanged: (v) => setState(() => _energy = v),
          ),
          _buildSlider(
            label: 'Consumo de agua',
            icon: Icons.water_drop,
            value: _water,
            onChanged: (v) => setState(() => _water = v),
          ),
          _buildSlider(
            label: 'Uso de transporte privado',
            icon: Icons.directions_car,
            value: _transport,
            onChanged: (v) => setState(() => _transport = v),
          ),
          _buildSlider(
            label: 'Generación de residuos',
            icon: Icons.delete_outline,
            value: _waste,
            onChanged: (v) => setState(() => _waste = v),
          ),

          const SizedBox(height: 20),

          // ---- Resultado y gráfico ----
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    _resultLabel,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: _resultColor),
                  ),
                  Text('Puntaje total: ${_totalScore.round()} / 100'),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 180,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 35,
                        sections: [
                          PieChartSectionData(
                            value: _energy,
                            color: AppTheme.earthYellow,
                            title: 'Energía',
                            radius: 55,
                            titleStyle: const TextStyle(
                                fontSize: 10, color: Colors.white),
                          ),
                          PieChartSectionData(
                            value: _water,
                            color: AppTheme.skyBlue,
                            title: 'Agua',
                            radius: 55,
                            titleStyle: const TextStyle(
                                fontSize: 10, color: Colors.white),
                          ),
                          PieChartSectionData(
                            value: _transport,
                            color: AppTheme.alertRed,
                            title: 'Transporte',
                            radius: 55,
                            titleStyle: const TextStyle(
                                fontSize: 10, color: Colors.white),
                          ),
                          PieChartSectionData(
                            value: _waste,
                            color: AppTheme.primaryGreen,
                            title: 'Residuos',
                            radius: 55,
                            titleStyle: const TextStyle(
                                fontSize: 10, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          Text('Recomendaciones para ti',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          ..._recommendations.map((tip) => Card(
                child: ListTile(
                  leading: const Icon(Icons.lightbulb_outline,
                      color: AppTheme.earthYellow),
                  title: Text(tip),
                ),
              )),
        ],
      ),
    );
  }
}
