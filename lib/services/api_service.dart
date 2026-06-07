class ApiService {
  Future<List<Map<String, dynamic>>> obtenerActividades() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      {
        "titulo": "Tarea de Matemáticas",
        "descripcion": "Resolver ejercicios de integrales y derivadas.",
        "fecha": "10/06/2026",
        "materia": "Cálculo Integral",
        "profesor": "Carlos Gómez",
        "requisitos":
            "Resolver los ejercicios 1 al 20 del taller y presentar procedimiento completo.",
        "estado": "Pendiente",
        "observaciones":
            "Trabajo individual. No se aceptan entregas fuera de la fecha.",
      },
      {
        "titulo": "Proyecto Flutter",
        "descripcion": "Desarrollar una aplicación móvil académica.",
        "fecha": "15/06/2026",
        "materia": "Programación Móvil",
        "profesor": "Ana Martínez",
        "requisitos":
            "Implementar login, registro, actividades y almacenamiento local SQLite.",
        "estado": "Pendiente",
        "observaciones":
            "Debe incluir documentación técnica y capturas de pantalla.",
      },
      {
        "titulo": "Exposición de Bases de Datos",
        "descripcion": "Presentar conceptos de normalización.",
        "fecha": "18/06/2026",
        "materia": "Bases de Datos",
        "profesor": "Luis Ramírez",
        "requisitos":
            "Preparar presentación de mínimo 10 diapositivas y ejemplos prácticos.",
        "estado": "Pendiente",
        "observaciones": "Exposición en grupos de máximo 3 estudiantes.",
      },
      {
        "titulo": "Quiz de Programación",
        "descripcion": "Evaluación sobre estructuras de datos.",
        "fecha": "20/06/2026",
        "materia": "Estructuras de Datos",
        "profesor": "Sandra López",
        "requisitos": "Estudiar listas, pilas, colas y árboles.",
        "estado": "Pendiente",
        "observaciones": "Duración de 60 minutos.",
      },
    ];
  }
}
