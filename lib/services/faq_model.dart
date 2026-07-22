import '../models/faq_model.dart';

/// ============================================================
/// ARCHIVO: lib/services/faq_data_service.dart
/// QUÉ HACE: Contiene la "base de conocimiento" del Asistente
/// Ambiental: una lista de preguntas frecuentes con palabras
/// clave asociadas. Incluye también la función `findAnswer()`
/// que simula un chatbot simple buscando coincidencias de
/// palabras clave en el texto escrito por el usuario.
/// CÓMO SE CONECTA: `screens/assistant_screen.dart` importa
/// `FaqDataService.faqList` para mostrar la lista de preguntas
/// sugeridas y usa `FaqDataService.findAnswer(texto)` cuando el
/// usuario escribe libremente en el chat.
/// ============================================================
class FaqDataService {
  static final List<FaqModel> faqList = [
    FaqModel(
      question: '¿Cómo puedo reducir mi consumo de agua en casa?',
      answer:
          'Cierra la llave mientras te cepillas los dientes, instala aireadores en los grifos, '
          'reutiliza el agua de lavado de verduras para regar plantas y revisa fugas '
          'periódicamente. En Colombia, el IDEAM estima que estas acciones pueden reducir '
          'el consumo doméstico hasta en un 20%.',
      keywords: ['agua', 'ahorrar agua', 'consumo de agua', 'grifo', 'fuga'],
      category: 'Agua',
    ),
    FaqModel(
      question: '¿Qué es el páramo y por qué es importante para Colombia?',
      answer:
          'El páramo es un ecosistema de alta montaña (por encima de los 3.000 msnm) que '
          'actúa como una "fábrica de agua natural". Colombia posee cerca del 50% de los '
          'páramos del mundo, y de ellos se abastece el agua de ciudades como Bogotá y '
          'Bucaramanga.',
      keywords: ['paramo', 'páramo', 'agua', 'ecosistema', 'montaña'],
      category: 'Ecosistemas',
    ),
    FaqModel(
      question: '¿Cómo separo correctamente las basuras para reciclar?',
      answer:
          'Usa 3 canecas: BLANCA para aprovechables (papel, cartón, plástico y vidrio limpio), '
          'NEGRA para no aprovechables (papel higiénico, servilletas sucias) y VERDE para '
          'orgánicos. Recuerda enjuagar los envases antes de depositarlos.',
      keywords: [
        'reciclar',
        'reciclaje',
        'basura',
        'canecas',
        'separar residuos'
      ],
      category: 'Reciclaje',
    ),
    FaqModel(
      question: '¿Qué es la huella de carbono?',
      answer:
          'Es la cantidad total de gases de efecto invernadero (medidos en CO2 equivalente) '
          'que se generan por las actividades de una persona, empresa o país. Incluye '
          'transporte, energía, alimentación y consumo.',
      keywords: [
        'huella de carbono',
        'co2',
        'gases efecto invernadero',
        'emisiones'
      ],
      category: 'Sostenibilidad',
    ),
    FaqModel(
      question: '¿Cómo puedo ahorrar energía eléctrica en mi hogar?',
      answer:
          'Cambia bombillas incandescentes por LED, desconecta cargadores que no uses, '
          'aprovecha la luz natural y usa electrodomésticos en horarios de menor demanda. '
          'Esto reduce tu factura y tu huella de carbono.',
      keywords: [
        'energia',
        'energía',
        'electricidad',
        'ahorrar luz',
        'bombillos'
      ],
      category: 'Energía',
    ),
    FaqModel(
      question: '¿Qué especies están en peligro de extinción en Colombia?',
      answer:
          'Colombia tiene especies emblemáticas amenazadas como el cóndor de los Andes, el '
          'oso de anteojos, la rana dorada de Colombia (Andinobates) y el manatí. La '
          'deforestación y la caza ilegal son las principales amenazas.',
      keywords: ['especies', 'extinción', 'fauna', 'animales en peligro'],
      category: 'Ecosistemas',
    ),
    FaqModel(
      question: '¿Cómo reporto un caso de deforestación o tala ilegal?',
      answer:
          'Puedes usar la sección "Reporte Ciudadano" de esta app para enviar la ubicación '
          'y una foto del hecho. También puedes llamar a la línea nacional de atención '
          'ambiental de las Corporaciones Autónomas Regionales (CAR) de tu región.',
      keywords: ['deforestación', 'tala', 'reportar', 'denunciar'],
      category: 'Sostenibilidad',
    ),
    FaqModel(
      question:
          '¿Qué puedo hacer para reducir el uso de plástico de un solo uso?',
      answer:
          'Lleva bolsas reutilizables al mercado, usa botellas y termos recargables, evita '
          'pitillos plásticos y prefiere productos con empaques biodegradables.',
      keywords: ['plastico', 'plástico', 'un solo uso', 'bolsas'],
      category: 'Sostenibilidad',
    ),
  ];

  /// Busca en la base de conocimiento una respuesta que coincida con
  /// alguna palabra clave contenida en el texto escrito por el usuario.
  /// Si no encuentra coincidencias, retorna un mensaje por defecto.
  static String findAnswer(String userText) {
    final text = userText.toLowerCase();
    for (final faq in faqList) {
      for (final keyword in faq.keywords) {
        if (text.contains(keyword.toLowerCase())) {
          return faq.answer;
        }
      }
    }
    return 'No tengo información específica sobre eso todavía 🌱. '
        'Intenta preguntarme sobre agua, energía, reciclaje, huella de carbono '
        'o ecosistemas colombianos, o revisa las preguntas sugeridas abajo.';
  }
}
