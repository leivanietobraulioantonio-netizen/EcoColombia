import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/feature_card.dart';
import '../widgets/stat_chip.dart';
import 'map_screen.dart';
import 'assistant_screen.dart';
import 'report_screen.dart';
import 'calculator_screen.dart';

/// ============================================================
/// ARCHIVO: lib/screens/home_screen.dart
/// QUÉ HACE: Es la pantalla de bienvenida / dashboard. Muestra
/// un encabezado, un carrusel de indicadores ambientales rápidos
/// y 4 tarjetas (FeatureCard) que navegan a cada módulo principal
/// de la aplicación.
/// CÓMO SE CONECTA: Es la primera pestaña dentro del
/// `IndexedStack` controlado por `main.dart` (MainNavigation).
/// Al tocar cada tarjeta, se navega con `Navigator.push` hacia
/// la pantalla correspondiente (MapScreen, AssistantScreen,
/// ReportScreen o CalculatorScreen).
/// ============================================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EcoColombia 360°')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // ---- Encabezado de bienvenida ----
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryGreen, AppTheme.darkGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.eco, color: Colors.white, size: 42),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cuidemos juntos a Colombia',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Información, monitoreo y acción ambiental en un solo lugar.',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ---- Carrusel de indicadores rápidos ----
            Text('Indicadores de hoy',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  StatChip(
                    value: '11',
                    label: 'Puntos críticos activos',
                    icon: Icons.warning_amber_rounded,
                    color: AppTheme.alertRed,
                  ),
                  StatChip(
                    value: '4',
                    label: 'Áreas protegidas cercanas',
                    icon: Icons.park,
                    color: AppTheme.primaryGreen,
                  ),
                  StatChip(
                    value: 'Moderado',
                    label: 'Calidad del aire',
                    icon: Icons.air,
                    color: AppTheme.earthYellow,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ---- Accesos a los 4 módulos principales ----
            Text('Explora la app',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            FeatureCard(
              icon: Icons.map_rounded,
              title: 'Mapa Interactivo',
              subtitle:
                  'Contaminación, áreas protegidas e indicadores en tiempo real',
              color: AppTheme.skyBlue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MapScreen()),
              ),
            ),
            FeatureCard(
              icon: Icons.support_agent_rounded,
              title: 'Asistente Ambiental',
              subtitle: 'Resuelve tus dudas sobre sostenibilidad y ecosistemas',
              color: AppTheme.primaryGreen,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AssistantScreen()),
              ),
            ),
            FeatureCard(
              icon: Icons.report_problem_rounded,
              title: 'Reporte Ciudadano',
              subtitle: 'Denuncia contaminación o deforestación con foto y GPS',
              color: AppTheme.alertRed,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportScreen()),
              ),
            ),
            FeatureCard(
              icon: Icons.calculate_rounded,
              title: 'Huella Ecológica',
              subtitle:
                  'Calcula tu impacto y recibe recomendaciones personalizadas',
              color: AppTheme.earthYellow,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CalculatorScreen()),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
