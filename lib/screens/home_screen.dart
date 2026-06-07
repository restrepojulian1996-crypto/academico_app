import 'package:flutter/material.dart';
import 'actividades_screen.dart';
import 'perfil_screen.dart';
import 'evidencias_screen.dart';

class HomeScreen extends StatelessWidget {
  final Map<String, dynamic> usuario;

  const HomeScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Académico App')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              'Bienvenido ${usuario['nombre']}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ActividadesScreen(),
                  ),
                );
              },
              child: const Text('Actividades'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EvidenciasScreen(),
                  ),
                );
              },
              child: const Text('Evidencias'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PerfilScreen(usuario: usuario),
                  ),
                );
              },
              child: const Text('Perfil'),
            ),
          ],
        ),
      ),
    );
  }
}
