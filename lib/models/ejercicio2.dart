import 'package:flutter/material.dart';

class Ejercicio2 extends StatefulWidget {
  const Ejercicio2({super.key});

  @override
  State<Ejercicio2> createState() => _Ejercicio2State();
}

class _Ejercicio2State extends State<Ejercicio2> {
  final TextEditingController _volumenController = TextEditingController();
  final TextEditingController _tiempoController = TextEditingController();
  final TextEditingController _factorController = TextEditingController(text: '20');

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

  void _calcularGotas() {
    final double? volumen = double.tryParse(_volumenController.text.trim());
    final double? tiempo = double.tryParse(_tiempoController.text.trim());
    final double? factor = double.tryParse(_factorController.text.trim());

    if (volumen == null || tiempo == null || factor == null) {
      _mostrarAlerta('Por favor, ingrese valores numéricos válidos en todos los campos.');
      return;
    }

    if (tiempo <= 0) {
      _mostrarAlerta('Error: el tiempo debe ser mayor a 0.');
      setState(() {
        _resultado = '';
      });
      return;
    }

    final double gotasPorMinuto = (volumen * factor) / (tiempo * 60);

    setState(() {
      _resultado = 'Gotas/min: ${gotasPorMinuto.toStringAsFixed(2)}';
    });
  }

  @override
  void dispose() {
    _volumenController.dispose();
    _tiempoController.dispose();
    _factorController.dispose();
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
              'Cálculo de Gotas por Minuto',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _volumenController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Volumen a infundir (mL)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _tiempoController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Tiempo (horas)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _factorController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Factor de goteo (ej: 20 gotas/mL)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calcularGotas,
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