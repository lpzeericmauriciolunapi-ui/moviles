import 'package:flutter/material.dart';

class PacientesScreen extends StatelessWidget {
  const PacientesScreen({super.key});

  final List<Map<String, dynamic>> pacientes = const [
    {
      'nombre': 'Sofía Martínez',
      'edad': '5 años',
      'diagnostico': 'Control de crecimiento',
      'ultimaVisita': '15/04/2024',
    },
    {
      'nombre': 'Mateo González',
      'edad': '8 años',
      'diagnostico': 'Evaluación nutricional',
      'ultimaVisita': '10/04/2024',
    },
    {
      'nombre': 'Valentina Rodríguez',
      'edad': '3 años',
      'diagnostico': 'Vacunación',
      'ultimaVisita': '05/04/2024',
    },
    {
      'nombre': 'Lucas Fernández',
      'edad': '10 años',
      'diagnostico': 'Control odontológico',
      'ultimaVisita': '01/04/2024',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pacientes Pediátricos'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () {
                _showAddPacienteDialog(context);
              },
              icon: const Icon(Icons.add),
              label: const Text('Nuevo Paciente'),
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
              itemCount: pacientes.length,
              itemBuilder: (context, index) {
                final paciente = pacientes[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        paciente['nombre'][0],
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                      ),
                    ),
                    title: Text(
                      paciente['nombre'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('Edad: ${paciente['edad']}'),
                        Text('Diagnóstico: ${paciente['diagnostico']}'),
                        Text(
                          'Última visita: ${paciente['ultimaVisita']}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {},
                    ),
                    onTap: () {
                      _showPacienteDetail(context, paciente);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddPacienteDialog(context);
        },
        backgroundColor: Colors.blue.shade800,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddPacienteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Agregar Nuevo Paciente'),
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
                    labelText: 'Edad',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Diagnóstico',
                    border: OutlineInputBorder(),
                  ),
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

  void _showPacienteDetail(
    BuildContext context,
    Map<String, dynamic> paciente,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(paciente['nombre']),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edad: ${paciente['edad']}'),
              const SizedBox(height: 8),
              Text('Diagnóstico: ${paciente['diagnostico']}'),
              const SizedBox(height: 8),
              Text('Última visita: ${paciente['ultimaVisita']}'),
              const Divider(),
              const Text(
                'Historial de consultas:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('• Control de peso: 10/04/2024'),
              const Text('• Evaluación: 15/03/2024'),
              const Text('• Vacunas: 20/02/2024'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade800,
              ),
              child: const Text('Editar'),
            ),
          ],
        );
      },
    );
  }
}
