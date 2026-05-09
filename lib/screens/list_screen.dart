import 'package:flutter/material.dart';
import '../models/person.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Persona> listaPersonas = [
      Persona(
        nombre: 'Agustín',
        apellido: 'Pérez',
        fechaNacimiento: '15/05/2000',
        dni: '72345678',
        correo: 'agustin@mail.com',
      ),
      Persona(
        nombre: 'Gerardo',
        apellido: 'Pérez',
        fechaNacimiento: '11/08/2005',
        dni: '76713563',
        correo: 'gerardopz@mail.com',
      ),
      Persona(
        nombre: 'María',
        apellido: 'García',
        fechaNacimiento: '20/10/1998',
        dni: '12345678',
        correo: 'maria@mail.com',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de Personas'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: listaPersonas.length,
        itemBuilder: (context, index) {
          final p = listaPersonas[index];
          return Card(
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.indigo.withOpacity(0.1),
                child: Text(
                  p.nombre[0],
                  style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                '${p.nombre} ${p.apellido}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('DNI: ${p.dni}'),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
