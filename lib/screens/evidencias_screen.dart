import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class EvidenciasScreen extends StatefulWidget {
  const EvidenciasScreen({super.key});

  @override
  State<EvidenciasScreen> createState() => _EvidenciasScreenState();
}

class _EvidenciasScreenState extends State<EvidenciasScreen> {
  final ApiService apiService = ApiService();
  final DatabaseService databaseService = DatabaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrega de Evidencias')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: apiService.obtenerActividades(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final actividades = snapshot.data ?? [];

          return ListView.builder(
            itemCount: actividades.length,
            itemBuilder: (context, index) {
              final actividad = actividades[index];
              final titulo = actividad['titulo'];

              return FutureBuilder<bool>(
                future: databaseService.evidenciaEntregada(titulo),
                builder: (context, estadoSnapshot) {
                  final entregada = estadoSnapshot.data ?? false;

                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      title: Text(titulo),
                      subtitle: Text('Fecha límite: ${actividad['fecha']}'),
                      trailing: ElevatedButton(
                        onPressed: () async {
                          if (entregada) {
                            await databaseService.eliminarEvidencia(titulo);
                            await databaseService.mostrarEvidencias();
                          } else {
                            await databaseService.guardarEvidencia(titulo);
                            await databaseService.mostrarEvidencias();
                          }

                          if (!mounted) return;

                          setState(() {});
                        },
                        child: Text(entregada ? 'Cancelar' : 'Entregar'),
                      ),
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
