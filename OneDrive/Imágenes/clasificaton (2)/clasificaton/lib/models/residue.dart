/// Modelo que representa un residuo en el juego.
/// En esta version usamos emojis en lugar de imagenes PNG para los residuos.
class Residue {
  final String id;
  final String name;
  final String emoji;
  final String containerId; // 'blanco', 'negro', 'rojo', 'verde'

  const Residue({
    required this.id,
    required this.name,
    required this.emoji,
    required this.containerId,
  });
}

/// Banco completo de residuos con emojis grandes.
///
/// Clasificación de colores usada en TODO el juego (Clasificatón):
///   BLANCO = Aprovechables    (reciclables: plástico, papel/cartón, vidrio
///            entero, metal limpio)
///   NEGRO  = No Aprovechables (basura ordinaria: sucia, mixta, sin
///            posibilidad de reciclaje ni compostaje)
///   ROJO   = Peligrosos       (químicos, biosanitarios, electrónicos,
///            pilas, vidrio roto: requieren manejo especial)
///   VERDE  = Orgánicos        (se descomponen naturalmente / compostables)
final List<Residue> allResidues = [
  // --- BLANCO: Aprovechables ---
  Residue(id: 'botella_plastica', name: 'Botella de plastico', emoji: '🥤', containerId: 'blanco'),
  Residue(id: 'bolsa_plastica', name: 'Bolsa plastica', emoji: '🛍️', containerId: 'blanco'),
  Residue(id: 'tapa_botella_plastica', name: 'Tapa de botella', emoji: '🍼', containerId: 'blanco'),
  Residue(id: 'envase_yogur', name: 'Envase de yogur', emoji: '🥛', containerId: 'blanco'),
  Residue(id: 'caja_carton', name: 'Caja de carton', emoji: '📦', containerId: 'blanco'),
  Residue(id: 'revistas', name: 'Revistas', emoji: '📰', containerId: 'blanco'),
  Residue(id: 'hojas_periodico', name: 'Hojas de periodico', emoji: '📰', containerId: 'blanco'),
  Residue(id: 'botella_vidrio', name: 'Botella de vidrio', emoji: '🍾', containerId: 'blanco'),

  // --- NEGRO: No Aprovechables ---
  Residue(id: 'plato_salchipapa', name: 'Plato de salchipapa', emoji: '🍟', containerId: 'negro'),
  Residue(id: 'empaque_producto', name: 'Empaque de producto', emoji: '📦', containerId: 'negro'),
  Residue(id: 'lapiceros', name: 'Lapiceros', emoji: '✏️', containerId: 'negro'),
  Residue(id: 'elementos_seguridad', name: 'Elementos de seguridad', emoji: '⛑️', containerId: 'negro'),
  Residue(id: 'residuos_barrido', name: 'Residuos de barrido', emoji: '🧹', containerId: 'negro'),
  Residue(id: 'olla', name: 'Olla', emoji: '🍳', containerId: 'negro'),

  // --- ROJO: Peligrosos ---
  Residue(id: 'pilas', name: 'Pilas', emoji: '🔋', containerId: 'rojo'),
  Residue(id: 'botella_vidrio_rota', name: 'Botella de vidrio rota', emoji: '💔', containerId: 'rojo'),
  Residue(id: 'residuos_agroquimicos', name: 'Residuos agroquimicos', emoji: '☠️', containerId: 'rojo'),
  Residue(id: 'recipientes_agroquimicos', name: 'Recipientes agroquimicos', emoji: '🧪', containerId: 'rojo'),
  Residue(id: 'equipos_electronicos', name: 'Equipos electronicos', emoji: '📱', containerId: 'rojo'),
  Residue(id: 'medicamentos', name: 'Medicamentos', emoji: '💊', containerId: 'rojo'),
  Residue(id: 'llanta', name: 'Llanta', emoji: '🛞', containerId: 'rojo'),
  Residue(id: 'bombillos', name: 'Bombillos', emoji: '💡', containerId: 'rojo'),

  // --- VERDE: Orgánicos ---
  Residue(id: 'cascara_banano', name: 'Cascara de banano', emoji: '🍌', containerId: 'verde'),
  Residue(id: 'restos_comida_cruda', name: 'Restos de comida cruda', emoji: '🥩', containerId: 'verde'),
  Residue(id: 'fruta_mal_estado', name: 'Fruta en mal estado', emoji: '🍎', containerId: 'verde'),
  Residue(id: 'cascara_verduras', name: 'Cascara de verduras', emoji: '🥬', containerId: 'verde'),
  Residue(id: 'cascara_huevo', name: 'Cascara de huevo', emoji: '🥚', containerId: 'verde'),
  Residue(id: 'espina_pescado', name: 'Espina de pescado', emoji: '🐟', containerId: 'verde'),
  Residue(id: 'hueso_pollo', name: 'Hueso de pollo', emoji: '🍗', containerId: 'verde'),
  Residue(id: 'estiercol_vaca', name: 'Estiercol de vaca', emoji: '💩', containerId: 'verde'),
  Residue(id: 'restos_cosecha', name: 'Restos de cosecha', emoji: '🌾', containerId: 'verde'),
  Residue(id: 'plumas', name: 'Plumas', emoji: '🪶', containerId: 'verde'),
];
