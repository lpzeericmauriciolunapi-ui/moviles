import 'package:flutter/material.dart';

class UsuariosScreen extends StatelessWidget {
  const UsuariosScreen({super.key});

  final List<Map<String, dynamic>> usuarios = const [
    {
      'nombre': 'Dra. María López',
      'rol': 'Pediatra',
      'email': 'maria.lopez@pediatria.com',
      'activo': true,
    },
    {
      'nombre': 'Dr. Carlos Ruiz',
      'rol': 'Nutriólogo',
      'email': 'carlos.ruiz@pediatria.com',
      'activo': true,
    },
    {
      'nombre': 'Enfermera Ana Torres',
      'rol': 'Enfermería',
      'email': 'ana.torres@pediatria.com',
      'activo': true,
    },
    {
      'nombre': 'Admin Sistema',
      'rol': 'Administrador',
      'email': 'admin@pediatria.com',
      'activo': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuarios del Sistema'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () {
                _showAddUserDialog(context);
              },
              icon: const Icon(Icons.person_add),
              label: const Text('Agregar Usuario'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: usuarios.length,
              itemBuilder: (context, index) {
                final usuario = usuarios[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: usuario['activo']
                          ? Colors.green.shade100
                          : Colors.grey.shade200,
                      child: Icon(
                        Icons.person,
                        color: usuario['activo'] ? Colors.green : Colors.grey,
                      ),
                    ),
                    title: Text(
                      usuario['nombre'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Rol: ${usuario['rol']}'),
                        Text(
                          usuario['email'],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: usuario['activo'],
                          onChanged: (value) {},
                          activeColor: Colors.green,
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAddUserDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Agregar Usuario'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Nombre completo',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Rol',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Pediatra',
                      child: Text('Pediatra'),
                    ),
                    DropdownMenuItem(
                      value: 'Nutriólogo',
                      child: Text('Nutriólogo'),
                    ),
                    DropdownMenuItem(
                      value: 'Enfermería',
                      child: Text('Enfermería'),
                    ),
                    DropdownMenuItem(
                      value: 'Administrador',
                      child: Text('Administrador'),
                    ),
                  ],
                  onChanged: (value) {},
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Contraseña',
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade800,
              ),
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }
}
