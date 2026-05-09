import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Persona'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const _RegisterField(label: 'Nombre', icon: Icons.person_outline),
            const _RegisterField(label: 'Apellido', icon: Icons.person_outline),
            const _RegisterField(label: 'Fecha de Nacimiento', icon: Icons.calendar_today_outlined),
            const _RegisterField(label: 'DNI / Identificación', icon: Icons.badge_outlined),
            const _RegisterField(label: 'Correo Electrónico', icon: Icons.email_outlined),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('GUARDAR REGISTRO'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RegisterField extends StatelessWidget {
  final String label;
  final IconData icon;

  const _RegisterField({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
        ),
      ),
    );
  }
}
