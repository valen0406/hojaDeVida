import 'package:flutter/material.dart';

class Estudios extends StatelessWidget {
  const Estudios({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulación de datos con List<Map>
    final List<Map<String, String>> listaBachiller = List.generate(
      12,
      (indice) => {
        "institucion": "Institución Educativa la Milagrosa ${indice + 1}",
        "año": "${2006 + indice}",
      },
    );

    final List<Map<String, String>> listaTecnico = List.generate(
      8,
      (indice) => {
        "institucion": "SENA Tecnico ${indice + 1}",
        "año": "${2015 + indice}",
      },
    );

    final List<Map<String, String>> listaTecnologo = List.generate(
      7,
      (indice) => {
        "institucion": "SENA Tecnólogo ${indice + 1}",
        "año": "${2020 + indice}",
      },
    );

    final List<Map<String, String>> listaCursos = List.generate(
      8,
      (indice) => {
        "institucion": "Curso Especial ${indice + 1}",
        "año": "${2021 + indice}",
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Estudios"),
        backgroundColor: const Color(0xFFF48FB1),
      ),
      //(scroll con listas)
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [ // Llamo a mi método personalizado para construir cada lista
          _seccion("Bachillerato", listaBachiller),
          _seccion("Tecnólogo", listaTecnico),
          _seccion("Profesional", listaTecnologo),
          _seccion("Cursos", listaCursos),
        ],
      ),
    );
  }

  Widget _seccion(String titulo, List<Map<String, String>> lista) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      color: const Color(0xFFF3E5F5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ExpansionTile(
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFE91E63),
          ),
        ),
        children:
            lista
                .map(
                  (estudio) => ListTile(
                    leading: const Icon(Icons.school, color: Colors.pink),
                    title: Text(estudio["institucion"]!),
                    subtitle: Text("Año: ${estudio["año"]}"),
                  ),
                )
                .toList(),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class Estudios extends StatelessWidget {
  const Estudios({super.key});

  @override
  Widget build(BuildContext context) {
    // Simulación de datos con List<Map>
    final List<Map<String, String>> listaBachiller = List.generate(
      12,
      (indice) => {
        "institucion": "Institución Educativa la Milagrosa ${indice + 1}",
        "año": "${2006 + indice}",
      },
    );

    final List<Map<String, String>> listaTecnico = List.generate(
      8,
      (indice) => {
        "institucion": "SENA Tecnico ${indice + 1}",
        "año": "${2015 + indice}",
      },
    );

    final List<Map<String, String>> listaTecnologo = List.generate(
      7,
      (indice) => {
        "institucion": "SENA Tecnólogo ${indice + 1}",
        "año": "${2020 + indice}",
      },
    );

    final List<Map<String, String>> listaCursos = List.generate(
      8,
      (indice) => {
        "institucion": "Curso Especial ${indice + 1}",
        "año": "${2021 + indice}",
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Estudios"),
        backgroundColor: const Color(0xFFF48FB1),
      ),
      //(scroll con listas)
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [ // Llamo a mi método personalizado para construir cada lista
          _seccion("Bachillerato", listaBachiller),
          _seccion("Tecnólogo", listaTecnico),
          _seccion("Profesional", listaTecnologo),
          _seccion("Cursos", listaCursos),
        ],
      ),
    );
  }

  Widget _seccion(String titulo, List<Map<String, String>> lista) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      color: const Color(0xFFF3E5F5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ExpansionTile(
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFE91E63),
          ),
        ),
        children:
            lista
                .map(
                  (estudio) => ListTile(
                    leading: const Icon(Icons.school, color: Colors.pink),
                    title: Text(estudio["institucion"]!),
                    subtitle: Text("Año: ${estudio["año"]}"),
                  ),
                )
                .toList(),
      ),
    );
  }
}
