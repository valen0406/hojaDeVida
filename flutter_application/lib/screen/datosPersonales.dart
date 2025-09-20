// Esta pantalla muestra mis datos personales en forma de lista

import 'package:flutter/material.dart';

class DatosPersonales extends StatelessWidget {
  const DatosPersonales({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior
      appBar: AppBar(
        title: const Text("Datos Personales"),
        backgroundColor: const Color(0xFFF48FB1),
      ),

      // Cuerpo de la pantalla
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://images.wikia.com/phineasandferb/images/6/69/Vanessa.jpg",
              ),
            ),
            const SizedBox(height: 20), // espacio entre widgets
            // Llamo a mi método que construye cada fila de información
            _datoFila("Nombres", "Anne Valentina"),
            _datoFila("Apellidos", "Narvaez Gironza"),
            _datoFila("Dirección", "Calle 123 #45-67"),
            _datoFila("Teléfono", "310 741 58 97"),
            _datoFila("Email", "annevalentinaj@gmail.com"),
          ],
        ),
      ),
    );
  }

  // Método que construye cada fila con etiqueta + valor
  Widget _datoFila(String etiqueta, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            "$etiqueta: ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFFE91E63),
            ),
          ),

          Expanded(child: Text(valor, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
