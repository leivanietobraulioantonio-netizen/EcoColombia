import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/map_screen.dart';
import 'screens/assistant_screen.dart';
import 'screens/report_screen.dart';
import 'screens/calculator_screen.dart';

/// ============================================================
/// ARCHIVO: lib/main.dart
/// QUÉ HACE: Es el PUNTO DE ENTRADA de toda la aplicación Flutter.
/// 1) `main()` ejecuta `runApp()`.
/// 2) `EcoColombiaApp` configura el MaterialApp: título, tema
///    (importado de theme/app_theme.dart) y la pantalla inicial
///    (`MainNavigation`).
/// 3) `MainNavigation` es un Scaffold con `BottomNavigationBar`
///    que permite moverse entre las 5 pestañas principales:
///    Inicio, Mapa, Asistente, Reportar y Calculadora, usando un
///    `IndexedStack` para mantener el estado de cada pantalla
///    aunque el usuario cambie de pestaña.
/// CÓMO SE CONECTA: Importa TODAS las pantallas (`screens/*.dart`)
/// y el tema (`theme/app_theme.dart`). Es el único archivo que
/// Flutter ejecuta directamente al iniciar la app.
/// ============================================================
void main() {
  runApp(const EcoColombiaApp());
}

class EcoColombiaApp extends StatelessWidget {
  const EcoColombiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoColombia 360°',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // Cada pantalla se instancia una sola vez y se mantiene viva
  // gracias al IndexedStack (evita recargar el mapa o el chat
  // cada vez que el usuario cambia de pestaña).
  final List<Widget> _screens = const [
    HomeScreen(),
    MapScreen(),
    AssistantScreen(),
    ReportScreen(),
    CalculatorScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.map_rounded), label: 'Mapa'),
          BottomNavigationBarItem(
              icon: Icon(Icons.support_agent_rounded), label: 'Asistente'),
          BottomNavigationBarItem(
              icon: Icon(Icons.report_problem_rounded), label: 'Reportar'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calculate_rounded), label: 'Huella'),
        ],
      ),
    );
  }
}
