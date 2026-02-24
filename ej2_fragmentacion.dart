Map<String, double> adopcionVersiones = {
  "Android 15": 42.0,
  "iOS 18": 61.2,
};

Map<String, dynamic> filtrarFragmentacion(
  Map<String, double> adopcion,
  double umbralCritico,
) {
  List<String> versionesPorDebajo = [];
  Map<String, String> estrategias = {};

  adopcion.forEach((version, porcentaje) {
    if (porcentaje < umbralCritico) {
      versionesPorDebajo.add(version);
      estrategias[version] =
          "Retrocompatibilidad + degradado de funciones (mantener core estable).";
    }
  });

  return {
    "umbral": umbralCritico,
    "versionesPorDebajo": versionesPorDebajo,
    "estrategias": estrategias,
  };
}

void Ej2() {
  var r = filtrarFragmentacion(adopcionVersiones, 50.0);

  print("\n=== Ejercicio 2: Fragmentación ===");
  print("Umbral crítico: ${r['umbral']}%");

  List<String> versiones = List<String>.from(r["versionesPorDebajo"]);
  if (versiones.isEmpty) {
    print("Todas las versiones superan el umbral. Lanzamiento aprobado.");
    return;
  }

  print("Versiones por debajo del umbral:");
  versiones.forEach((v) => print("- $v"));

  print("Estrategias:");
  (r["estrategias"] as Map<String, String>).forEach((k, v) {
    print("- $k => $v");
  });
}