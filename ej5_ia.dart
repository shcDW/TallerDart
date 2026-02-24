List<String> capacidadesIA = [
  "Traduccion en vivo",
  "Generacion de contenido",
  "Resumen de web",
];

Map<String, List<String>> asistentesIA = {
  "Apple Intelligence": ["Resumen de web", "Generacion de contenido"],
  "Gemini": ["Traduccion en vivo", "Generacion de contenido", "Resumen de web"],
};

Map<String, dynamic> compararAsistentes(
  List<String> capacidades,
  Map<String, List<String>> asistentes,
) {
  Map<String, List<String>> faltantes = {};
  Map<String, int> score = {};

  asistentes.forEach((nombre, caps) {
    List<String> noCumple = [];
    int puntos = 0;

    for (var cap in capacidades) {
      if (caps.contains(cap)) {
        puntos++;
      } else {
        noCumple.add(cap);
      }
    }

    faltantes[nombre] = noCumple;
    score[nombre] = puntos;
  });

  var mejor = score.entries.reduce((a, b) => (a.value >= b.value) ? a : b);

  return {
    "mejor": mejor.key,
    "scoreMejor": mejor.value,
    "faltantesPorAsistente": faltantes,
  };
}

void Ej5() {
  print("\n=== Ejercicio 5: IA ===");

  var r = compararAsistentes(capacidadesIA, asistentesIA);

  print("Mejor asistente por cobertura: ${r['mejor']} (score: ${r['scoreMejor']})");

  (r['faltantesPorAsistente'] as Map<String, List<String>>).forEach((nombre, lista) {
    if (lista.isEmpty) {
      print("- $nombre: cumple todo.");
    } else {
      print("- $nombre no tiene: $lista");
    }
  });
}