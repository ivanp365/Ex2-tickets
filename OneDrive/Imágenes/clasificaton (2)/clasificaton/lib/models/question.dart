enum DifficultyLevel { primary, secondary }

class Question {
  final String text;
  final List<String> options; // Siempre 4 opciones (A, B, C, D), CORTAS
  final int correctIndex; // 0, 1, 2 o 3
  final String explanation;
  final DifficultyLevel level;

  const Question({
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.level,
  });
}

/// Clasificación de colores usada en TODO el juego (Clasificatón):
///   BLANCO = Aprovechables    (reciclables)
///   NEGRO  = No Aprovechables (basura ordinaria)
///   ROJO   = Peligrosos       (requieren manejo especial)
///   VERDE  = Orgánicos        (compostables)
///
/// Las opciones se mantienen cortas (1 a 3 palabras) a propósito: el
/// recuadro de la pregunta tiene un espacio fijo y con textos largos el
/// texto se recorta (overflow: ellipsis, maxLines: 2).
final List<Question> questionBank = [
  // ==========================================
  // NIVEL PRIMARIA (15 Preguntas)
  // ==========================================
  const Question(
    text: '¿Qué residuo es orgánico?',
    options: [
      'Botella plástica',
      'Cáscara de fruta',
      'Lata de metal',
      'Bombillo dañado'
    ],
    correctIndex: 1,
    explanation: 'La cáscara de fruta se descompone naturalmente (verde).',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Dónde va una botella de vidrio entera y limpia?',
    options: ['Rojo', 'Negro', 'Blanco', 'Verde'],
    correctIndex: 2,
    explanation: 'El vidrio limpio se recicla, va en Aprovechables (blanco).',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Cuál va en el contenedor blanco?',
    options: ['Bolsa plástica', 'Pila usada', 'Hueso de pollo', 'Pañal usado'],
    correctIndex: 0,
    explanation: 'La bolsa plástica limpia es Aprovechable (blanco).',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Qué va en el contenedor blanco?',
    options: [
      'Pilas usadas',
      'Restos de comida',
      'Caja de cartón',
      'Vidrio roto'
    ],
    correctIndex: 2,
    explanation: 'El cartón limpio es reciclable, va en blanco.',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Dónde va la cáscara de banano?',
    options: ['Rojo', 'Blanco', 'Verde', 'Negro'],
    correctIndex: 2,
    explanation: 'Es materia orgánica, va en el contenedor verde.',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Cuál es un residuo peligroso?',
    options: [
      'Hoja de cuaderno',
      'Pila de juguete',
      'Empaque de papel',
      'Caja de cartón'
    ],
    correctIndex: 1,
    explanation: 'Las pilas contienen químicos tóxicos (rojo).',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Dónde van los restos de comida cruda?',
    options: ['Rojo', 'Negro', 'Blanco', 'Verde'],
    correctIndex: 3,
    explanation: 'Los restos de comida son orgánicos (verde).',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Qué NO va en el contenedor blanco?',
    options: [
      'Revistas',
      'Hojas de papel',
      'Restos de comida',
      'Botella plástica'
    ],
    correctIndex: 2,
    explanation: 'Los restos de comida son orgánicos, van en verde.',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Dónde van los medicamentos vencidos?',
    options: ['Verde', 'Rojo', 'Blanco', 'Negro'],
    correctIndex: 1,
    explanation: 'Son residuos peligrosos, van en rojo.',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Dónde van las espinas de pescado?',
    options: ['Blanco', 'Rojo', 'Verde', 'Negro'],
    correctIndex: 2,
    explanation: 'Los restos de animales son orgánicos (verde).',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Para qué sirve reciclar papel y cartón?',
    options: [
      'Salvar árboles',
      'Limpiar el mar',
      'Generar basura',
      'Producir metano'
    ],
    correctIndex: 0,
    explanation: 'Reciclar papel evita talar más árboles.',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Dónde va una servilleta con grasa?',
    options: ['Blanco', 'Negro', 'Verde', 'Rojo'],
    correctIndex: 1,
    explanation: 'El papel sucio ya no se recicla, va en negro.',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Qué hacer con la botella antes de reciclar?',
    options: ['Quemarla', 'Enterrarla', 'Aplastarla', 'Llenarla de agua'],
    correctIndex: 2,
    explanation: 'Vaciarla y aplastarla ahorra espacio.',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Dónde van las cáscaras de huevo?',
    options: ['Blanco', 'Rojo', 'Negro', 'Verde'],
    correctIndex: 3,
    explanation: 'Son orgánicas, sirven para compost (verde).',
    level: DifficultyLevel.primary,
  ),
  const Question(
    text: '¿Qué color es para lo peligroso?',
    options: ['Verde', 'Rojo', 'Blanco', 'Negro'],
    correctIndex: 1,
    explanation: 'El rojo recibe los residuos peligrosos.',
    level: DifficultyLevel.primary,
  ),

  // ==========================================
  // NIVEL SECUNDARIA (15 Preguntas)
  // ==========================================
  const Question(
    text: '¿Dónde entregar medicamentos vencidos?',
    options: ['Negro', 'Verde', 'Rojo', 'Blanco'],
    correctIndex: 2,
    explanation: 'Son residuos químicos especiales (rojo).',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Dónde van los equipos electrónicos (RAEE)?',
    options: ['Negro', 'Rojo', 'Blanco', 'Verde'],
    correctIndex: 1,
    explanation: 'Los electrónicos son peligrosos (rojo).',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Dónde va el estiércol de animales?',
    options: ['Rojo', 'Blanco', 'Negro', 'Verde'],
    correctIndex: 3,
    explanation: 'Es biomasa degradable, va en verde.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Qué hacer con el aceite de cocina usado?',
    options: ['Al lavaplatos', 'Quemarlo', 'Guardarlo (rojo)', 'Regarlo'],
    correctIndex: 2,
    explanation: 'Contamina el agua; se guarda y va en rojo.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Qué significa RSU?',
    options: [
      'Reciclaje Único',
      'Riesgo Urbano',
      'Residuos Sólidos Urbanos',
      'Residuos Sin Uso'
    ],
    correctIndex: 2,
    explanation: 'RSU: residuos de actividades domiciliarias.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Por qué el bombillo ahorrador es peligroso?',
    options: [
      'Vidrio grueso',
      'Tiene mercurio',
      'Muy pesado',
      'Se rompe fácil'
    ],
    correctIndex: 1,
    explanation: 'El mercurio es tóxico, requiere manejo especial.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Beneficio principal del compostaje?',
    options: ['Genera plástico', 'Filtra el aire', 'Crea abono', 'Produce luz'],
    correctIndex: 2,
    explanation: 'Transforma orgánicos en abono natural.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Dónde van los envases de veneno?',
    options: ['Blanco', 'Rojo', 'Verde', 'Negro'],
    correctIndex: 1,
    explanation: 'Alta peligrosidad química, van en rojo.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Qué plástico se recicla más fácil (PET)?',
    options: ['Tubería PVC', 'Llantas', 'Botellas de agua', 'Icopor'],
    correctIndex: 2,
    explanation: 'El PET se usa en botellas de bebidas (blanco).',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Dónde van chicles y colillas?',
    options: ['Verde', 'Blanco', 'Rojo', 'Negro'],
    correctIndex: 3,
    explanation: 'No se reciclan ni compostan: basura ordinaria.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Por qué no se recicla el papel plastificado?',
    options: [
      'Es muy duro',
      'No se quema',
      'Pesa mucho',
      'Mezcla plástico y papel'
    ],
    correctIndex: 3,
    explanation: 'La mezcla dificulta separarlo en la papelera.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Dónde van las jeringas de uso doméstico?',
    options: ['Verde', 'Rojo (recipiente rígido)', 'Blanco', 'Negro'],
    correctIndex: 1,
    explanation: 'Son cortopunzantes peligrosos, van en rojo.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Primer paso en el manejo de residuos?',
    options: ['Reciclar', 'Reutilizar', 'Incinerar', 'Reducir'],
    correctIndex: 3,
    explanation: 'Reducir el consumo es lo más importante.',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Dónde van las baterías de carro?',
    options: ['Rojo', 'Blanco', 'Negro', 'Verde'],
    correctIndex: 0,
    explanation: 'Tienen plomo y ácido, son peligrosas (rojo).',
    level: DifficultyLevel.secondary,
  ),
  const Question(
    text: '¿Qué es la lixiviación?',
    options: [
      'Aire limpio',
      'Humo de basura',
      'Líquido contaminante',
      'Proceso de reciclaje'
    ],
    correctIndex: 2,
    explanation: 'Es el líquido tóxico de la basura en descomposición.',
    level: DifficultyLevel.secondary,
  ),
];
