/// ============================================================
/// ARCHIVO: lib/models/faq_model.dart
/// QUÉ HACE: Define la estructura de cada pregunta frecuente
/// (y sus palabras clave) usada por el Asistente Ambiental.
/// CÓMO SE CONECTA: `services/faq_data_service.dart` expone una
/// lista de FaqModel; `screens/assistant_screen.dart` la recorre
/// para responder al usuario según palabras clave detectadas.
/// ============================================================
class FaqModel {
  final String question;
  final String answer;
  final List<String> keywords;
  final String
      category; // Sostenibilidad, Ecosistemas, Reciclaje, Agua, Energía

  FaqModel({
    required this.question,
    required this.answer,
    required this.keywords,
    required this.category,
  });
}

/// Modelo simple para cada burbuja del chat del asistente.
class ChatMessageModel {
  final String text;
  final bool isUser; // true = mensaje del usuario, false = respuesta del bot

  ChatMessageModel({required this.text, required this.isUser});
}
