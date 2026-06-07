import 'package:flutter/material.dart';
import '../services/database_service.dart';

/// Pantalla de registro de estudiantes.
class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  /// Controladores de los campos
  final nombreController = TextEditingController();
  final correoController = TextEditingController();
  final programaController = TextEditingController();
  final semestreController = TextEditingController();
  final telefonoController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmarPasswordController = TextEditingController();

  /// Servicio de base de datos
  final DatabaseService databaseService = DatabaseService();

  /// Método para registrar estudiante
  Future<void> registrarEstudiante() async {
    if (passwordController.text != confirmarPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Las contraseñas no coinciden')),
      );
      return;
    }

    await databaseService.guardarEstudiante(
      nombre: nombreController.text,
      correo: correoController.text,
      programa: programaController.text,
      semestre: semestreController.text,
      telefono: telefonoController.text,
      password: passwordController.text,
      fechaRegistro: DateTime.now().toString(),
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Registro exitoso')));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Estudiante')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            /// Nombre
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: 'Nombre completo'),
            ),

            const SizedBox(height: 10),

            /// Correo
            TextField(
              controller: correoController,
              decoration: const InputDecoration(
                labelText: 'Correo institucional',
              ),
            ),

            const SizedBox(height: 10),

            /// Programa
            TextField(
              controller: programaController,
              decoration: const InputDecoration(
                labelText: 'Programa académico',
              ),
            ),

            const SizedBox(height: 10),

            /// Semestre
            TextField(
              controller: semestreController,
              decoration: const InputDecoration(labelText: 'Semestre'),
            ),

            const SizedBox(height: 10),

            /// Teléfono
            TextField(
              controller: telefonoController,
              decoration: const InputDecoration(
                labelText: 'Número de teléfono',
              ),
            ),

            const SizedBox(height: 10),

            /// Contraseña
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Contraseña'),
            ),

            const SizedBox(height: 10),

            /// Confirmar contraseña
            TextField(
              controller: confirmarPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirmar contraseña',
              ),
            ),

            const SizedBox(height: 20),

            /// Botón registrar
            ElevatedButton(
              onPressed: registrarEstudiante,
              child: const Text('Registrarse'),
            ),
          ],
        ),
      ),
    );
  }
}
