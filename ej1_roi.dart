List<Map<String, dynamic>> plataformasROI = [
  {"name": "Android", "avgSpend": 7.4},
  {"name": "iOS", "avgSpend": 19.4},
];

Map<String, dynamic> analizarROI(
  List<Map<String, dynamic>> plataformas,
  double umbralAltaRentabilidad,
) {
  List<Map<String, dynamic>> detalle = [];

  String mejorPlataforma = "N/A";
  double mejorSpend = -1;

  for (var p in plataformas) {
    String nombre = p['name'];
    double gasto = (p['avgSpend'] as num).toDouble(); // robusto

    String rentabilidad;
    if (gasto > umbralAltaRentabilidad) {
      rentabilidad = "Alta Rentabilidad";
    } else {
      rentabilidad = "Baja/Media Rentabilidad";
    }

    detalle.add({
      "name": nombre,
      "avgSpend": gasto,
      "rentabilidad": rentabilidad,
    });

    if (gasto > mejorSpend) {
      mejorSpend = gasto;
      mejorPlataforma = nombre;
    }
  }

  return {
    "RecomendacionFinal": {
      "mejorPlataforma": mejorPlataforma,
      "umbral": umbralAltaRentabilidad,
      "criterio": "Mayor avgSpend (monetización más eficiente).",
    },
    "detalle": detalle,
  };
}

void Ej1() {
  var r = analizarROI(plataformasROI, 10.0);

  print("\n=== Ejercicio 1: ROI ===");
  print("Recomendación Final: ${r['RecomendacionFinal']['mejorPlataforma']}");
  print("Criterio: ${r['RecomendacionFinal']['criterio']}");
  print("Umbral: ${r['RecomendacionFinal']['umbral']}");

  print("Detalle:");
  (r["detalle"] as List<Map<String, dynamic>>).forEach((d) {
    print("- ${d['name']} -> ${d['rentabilidad']} (avgSpend: ${d['avgSpend']})");
  });
}