import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class ActividadesScreen extends StatelessWidget {
  const ActividadesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();
    final databaseService = DatabaseService();

    return Scaffold(
      appBar: AppBar(title: const Text('Actividades Académicas')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: apiService.obtenerActividades(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final actividades = snapshot.data ?? [];

          return ListView.builder(
            itemCount: actividades.length,
            itemBuilder: (context, index) {
              final actividad = actividades[index];

              return FutureBuilder<bool>(
                future: databaseService.evidenciaEntregada(actividad['titulo']),
                builder: (context, estadoSnapshot) {
                  final bool entregada = estadoSnapshot.data ?? false;

                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      leading: const Icon(Icons.assignment),
                      title: Text(
                        actividad['titulo'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Fecha: ${actividad['fecha']}\n'
                        'Estado: ${entregada ? "Completada" : "Pendiente"}',
                      ),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(actividad['titulo'] ?? ''),
                            content: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Descripción',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(actividad['descripcion'] ?? ''),

                                  const SizedBox(height: 15),

                                  const Text(
                                    'Materia',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(actividad['materia'] ?? ''),

                                  const SizedBox(height: 10),

                                  const Text(
                                    'Profesor',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(actividad['profesor'] ?? ''),

                                  const SizedBox(height: 15),

                                  const Text(
                                    'Requisitos',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(actividad['requisitos'] ?? ''),

                                  const SizedBox(height: 15),

                                  Text(
                                    'Fecha de entrega: ${actividad['fecha']}',
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    'Estado: ${entregada ? "Completada" : "Pendiente"}',
                                  ),

                                  const SizedBox(height: 15),

                                  const Text(
                                    'Observaciones',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(actividad['observaciones'] ?? ''),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text('Cerrar'),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
