import 'package:flutter/material.dart';

class Ejercicio3 extends StatefulWidget {
  const Ejercicio3({super.key});

  @override
  State<Ejercicio3> createState() => _Ejercicio3State();
}

class _Ejercicio3State extends State<Ejercicio3> {
  final TextEditingController _distanciaController = TextEditingController();
  final TextEditingController _precioController = TextEditingController();
  final TextEditingController _eficienciaController = TextEditingController();

  String _resultado = '';

  void _mostrarAlerta(String mensaje) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Aviso'),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  void _calcularCosto() {
    final double? distancia = double.tryParse(_distanciaController.text.trim());
    final double? precio = double.tryParse(_precioController.text.trim());
    final double? eficiencia = double.tryParse(_eficienciaController.text.trim());

    if (distancia == null || precio == null || eficiencia == null) {
      _mostrarAlerta('Por favor, ingrese valores numéricos válidos en todos los campos.');
      return;
    }

    if (eficiencia <= 0) {
      _mostrarAlerta('Error: la eficiencia del auto debe ser mayor a 0.');
      setState(() {
        _resultado = '';
      });
      return;
    }

    // Fórmula: 
    final double litros = distancia / eficiencia;
    final double costoTotal = litros * precio;

    setState(() {
      _resultado = 'Costo total del viaje: \$${costoTotal.toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    _distanciaController.dispose();
    _precioController.dispose();
    _eficienciaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Costo de Combustible',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _distanciaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Distancia del viaje (km)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _precioController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Precio por litro de combustible',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _eficienciaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Eficiencia del auto (km/litro, ej: 14)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calcularCosto,
              child: const Text('Calcular'),
            ),
            const SizedBox(height: 20),
            if (_resultado.isNotEmpty)
              Text(
                _resultado,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}