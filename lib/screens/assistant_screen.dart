import 'package:flutter/material.dart';
import '../models/faq_model.dart';
import '../services/faq_data_service.dart';
import '../theme/app_theme.dart';

/// ============================================================
/// ARCHIVO: lib/screens/assistant_screen.dart
/// QUÉ HACE: Implementa el "Asistente Ambiental": una interfaz de
/// chat donde el usuario puede escribir libremente o tocar una
/// pregunta sugerida. Las respuestas se generan localmente
/// buscando coincidencias de palabras clave mediante
/// `FaqDataService.findAnswer()` (simulación de chatbot sin
/// necesidad de conexión a un servicio externo de IA).
/// CÓMO SE CONECTA: Se navega aquí desde la tarjeta "Asistente
/// Ambiental" en HomeScreen. Usa `models/faq_model.dart` para la
/// estructura de mensajes y preguntas.
/// ============================================================
class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessageModel> _messages = [
    ChatMessageModel(
      isUser: false,
      text: '¡Hola! 🌿 Soy tu Asistente Ambiental de EcoColombia 360°. '
          'Pregúntame sobre agua, energía, reciclaje, huella de carbono o '
          'ecosistemas colombianos, o elige una pregunta sugerida abajo.',
    ),
  ];

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(ChatMessageModel(text: text, isUser: true));
      final answer = FaqDataService.findAnswer(text);
      _messages.add(ChatMessageModel(text: answer, isUser: false));
    });
    _controller.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Asistente Ambiental')),
      body: Column(
        children: [
          // ---- Historial de conversación ----
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(14),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment:
                      msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.75),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: msg.isUser ? AppTheme.primaryGreen : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4),
                      ],
                    ),
                    child: Text(
                      msg.text,
                      style: TextStyle(
                          color: msg.isUser ? Colors.white : AppTheme.textDark),
                    ),
                  ),
                );
              },
            ),
          ),

          // ---- Preguntas sugeridas (scroll horizontal) ----
          SizedBox(
            height: 46,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: FaqDataService.faqList.length,
              itemBuilder: (context, index) {
                final faq = FaqDataService.faqList[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    label: Text(faq.question,
                        style: const TextStyle(fontSize: 12)),
                    onPressed: () => _sendMessage(faq.question),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),

          // ---- Barra de entrada de texto ----
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Escribe tu pregunta ambiental...',
                    ),
                    onSubmitted: _sendMessage,
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: AppTheme.primaryGreen,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () => _sendMessage(_controller.text),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
