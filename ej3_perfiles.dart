Map<String, Map<String, dynamic>> perfilesUsuario = {
  "Hardcore": {
    "prefers": ["Customizacion", "Sideloading", "RootAccess"],
    "riskTolerance": true, // bool
  },
  "Ejecutivo": {
    "prefers": ["Estabilidad", "Seguridad", "SoporteCorporativo"],
    "riskTolerance": false,
  },
};

List<Map<String, dynamic>> plataformasAtributos = [
  {
    "name": "Android",
    "attributes": ["Customizacion", "Sideloading", "VariedadModelos", "RootAccess"]
  },
  {
    "name": "iOS",
    "attributes": ["Estabilidad", "Seguridad", "SoporteCorporativo"]
  }
];

Map<String, dynamic> matchPerfil(String perfilNombre) {
  var perfil = perfilesUsuario[perfilNombre];
  if (perfil == null) {
    return {
      "perfil": perfilNombre,
      "mejorPlataforma": "N/A",
      "matchScore": 0,
      "hits": <String>[],
    };
  }

  List<String> preferencias = List<String>.from(perfil["prefers"]);
  bool toleraRiesgo = perfil["riskTolerance"] as bool;

  Map<String, int> score = {};
  Map<String, List<String>> hitsPorPlataforma = {};

  for (var plat in plataformasAtributos) {
    String nombre = plat['name'];
    List<String> attrs = List<String>.from(plat['attributes']);

    int puntos = 0;
    List<String> hits = [];

    for (var pref in preferencias) {
      if (attrs.contains(pref)) {
        puntos++;
        hits.add(pref);
      }
    }

    // Ajuste conservador: si NO tolera riesgo, penaliza sideload/root.
    if (!toleraRiesgo && (attrs.contains("Sideloading") || attrs.contains("RootAccess"))) {
      puntos = (puntos - 1).clamp(0, 9999);
    }

    score[nombre] = puntos;
    hitsPorPlataforma[nombre] = hits;
  }

  var mejor = score.entries.reduce((a, b) => (a.value >= b.value) ? a : b);

  return {
    "perfil": perfilNombre,
    "mejorPlataforma": mejor.key,
    "matchScore": mejor.value,
    "hits": hitsPorPlataforma[mejor.key] ?? [],
  };
}

void Ej3() {
  print("\n=== Ejercicio 3: Perfiles ===");

  var h = matchPerfil("Hardcore");
  print("Hardcore -> ${h['mejorPlataforma']} (score: ${h['matchScore']}) hits: ${h['hits']}");

  var e = matchPerfil("Ejecutivo");
  print("Ejecutivo -> ${e['mejorPlataforma']} (score: ${e['matchScore']}) hits: ${e['hits']}");

  print("Dato corporativo: al Ejecutivo no le vendes libertad; le vendes control 😄");
}