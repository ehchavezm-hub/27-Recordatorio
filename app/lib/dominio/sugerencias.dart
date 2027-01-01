/// Sugerencia de categoría con reglas locales, sin enviar nada fuera del equipo.
const _palabras = <String, List<String>>{
  'Salud': [
    'médico',
    'medico',
    'doctor',
    'pastilla',
    'medicina',
    'dentista',
    'cita médica',
    'gimnasio',
    'vacuna',
    'análisis',
  ],
  'Trabajo': [
    'reunión',
    'reunion',
    'informe',
    'cliente',
    'proyecto',
    'obra',
    'entregar',
    'correo',
    'contrato',
    'valorización',
  ],
  'Casa': [
    'pagar',
    'luz',
    'agua',
    'internet',
    'alquiler',
    'comprar',
    'limpiar',
    'basura',
    'mercado',
    'gas',
  ],
};

String? sugerirCategoria(String titulo) {
  final palabras = titulo.toLowerCase().split(RegExp(r'[^a-záéíóúñü]+'));
  final texto = ' ${palabras.join(' ')} ';
  for (final e in _palabras.entries) {
    if (e.value.any((p) => texto.contains(' $p '))) return e.key;
  }
  return null;
}
