// Este es el archivo principal de mi proyecto Flutter
// Aquí inicio mi aplicación de hoja de vida (HV)

import 'package:flutter/material.dart';
import 'screen/inicio.dart'; // importo la pantalla principal (Inicio)

void main() {
  // La función main es el punto de entrada de la aplicación
  runApp(const AplicacionPrincipal());
}

// Clase que define mi aplicación principal
class AplicacionPrincipal extends StatelessWidget {
  const AplicacionPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    // Retorno el MaterialApp que contiene TODA mi app
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // quito la cinta de "debug"
      home: Inicio(), // aquí llamo mi pantalla de inicio
    );
  }
}
