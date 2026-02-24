List<Map<String, dynamic>> plataformasSeguridad = [
  {"name": "Android", "esCerrado": false, "tiendasTerceros": true},
  {"name": "iOS", "esCerrado": true, "tiendasTerceros": false},
];

List<Map<String, dynamic>> auditoriaSeguridad(
  List<Map<String, dynamic>> plataformas,
) {
  List<Map<String, dynamic>> aprobadas = [];

  for (var plat in plataformas) {
    bool esCerrado = plat['esCerrado'] as bool;
    bool tiendasTerceros = plat['tiendasTerceros'] as bool;

    if (esCerrado && !tiendasTerceros) {
      aprobadas.add(plat);
    }
  }

  return aprobadas;
}

void Ej4() {
  print("\n=== Ejercicio 4: Seguridad ===");

  var aprobadas = auditoriaSeguridad(plataformasSeguridad);

  if (aprobadas.isEmpty) {
    print("Ninguna plataforma cumple el baseline corporativo.");
    return;
  }

  aprobadas.forEach((p) {
    print("- ${p['name']} aprobada para empresa");
  });
}