import 'package:flutter/material.dart';

class Ejercicio1 extends StatelessWidget {
  const Ejercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/fondo1.jpg',
          fit: BoxFit.cover,
        ),
        const Center(
          child: Text(
            'Ejercicio 1',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(blurRadius: 6, color: Colors.black),
              ],
            ),
          ),
        ),
      ],
    );
  }
}