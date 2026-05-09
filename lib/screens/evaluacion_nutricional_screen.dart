import 'package:flutter/material.dart';

class EvaluacionNutricionalScreen extends StatefulWidget {
  const EvaluacionNutricionalScreen({super.key});

  @override
  State<EvaluacionNutricionalScreen> createState() =>
      _EvaluacionNutricionalScreenState();
}

class _EvaluacionNutricionalScreenState
    extends State<EvaluacionNutricionalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _edadController = TextEditingController();
  final _pesoController = TextEditingController();
  final _tallaController = TextEditingController();
  String _genero = 'Femenino';
  String _resultadoOMS = '';
  String _resultadoFrisancho = '';

  void _calcularEvaluacion() {
    if (_formKey.currentState!.validate()) {
      double peso = double.parse(_pesoController.text);
      double talla =
          double.parse(_tallaController.text) / 100; // Convertir a metros
      double imc = peso / (talla * talla);

      // Simulación de evaluación OMS (en producción aquí iría la lógica real)
      if (imc < 18.5) {
        _resultadoOMS = 'Bajo peso';
      } else if (imc < 25) {
        _resultadoOMS = 'Peso normal';
      } else if (imc < 30) {
        _resultadoOMS = 'Sobrepeso';
      } else {
        _resultadoOMS = 'Obesidad';
      }

      // Simulación de evaluación Frisancho (percentiles)
      _resultadoFrisancho =
          'Percentil ${(imc * 10).toInt()} - ${imc < 18.5
              ? "Por debajo del promedio"
              : imc < 25
              ? "Normal"
              : "Por encima del promedio"}';

      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluación Nutricional'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        'Datos del Paciente',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _edadController,
                        decoration: const InputDecoration(
                          labelText: 'Edad (años)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.cake),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingrese la edad';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: _genero,
                        decoration: const InputDecoration(
                          labelText: 'Género',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Femenino',
                            child: Text('Femenino'),
                          ),
                          DropdownMenuItem(
                            value: 'Masculino',
                            child: Text('Masculino'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _genero = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _pesoController,
                        decoration: const InputDecoration(
                          labelText: 'Peso (kg)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.monitor_weight),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingrese el peso';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _tallaController,
                        decoration: const InputDecoration(
                          labelText: 'Talla (cm)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.height),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingrese la talla';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _calcularEvaluacion,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Calcular Evaluación',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (_resultadoOMS.isNotEmpty) ...[
              const SizedBox(height: 20),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'Resultados',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Evaluación OMS:',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  _resultadoOMS,
                                  style: TextStyle(
                                    color: _resultadoOMS == 'Peso normal'
                                        ? Colors.green
                                        : Colors.orange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Evaluación Frisancho:',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(_resultadoFrisancho),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.yellow.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.info, color: Colors.blue),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Nota: Esta es una versión de demostración. En producción se implementarán las tablas completas de OMS y Frisancho.',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _edadController.dispose();
    _pesoController.dispose();
    _tallaController.dispose();
    super.dispose();
  }
}
