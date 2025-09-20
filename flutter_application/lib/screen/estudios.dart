import 'package:flutter/material.dart';

class estudios extends StatelessWidget {
  const estudios({super.key});

  // Simulamos listas de estudios
  final List<Map<String, String>> bachiller = const [
    {"titulo": "Bachiller Académico", "institucion": "Colegio Nacional"},
    {"titulo": "Bachiller Técnico", "institucion": "Instituto Técnico"},
  ];

  final List<Map<String, String>> tecnologo = const [
    {"titulo": "Tecnólogo en Sistemas", "institucion": "SENA"},
    {"titulo": "Tecnólogo en Electrónica", "institucion": "Unitec"},
    {"titulo": "Tecnólogo en Diseño Gráfico", "institucion": "Politécnico"},
  ];

  final List<Map<String, String>> profesion = const [
    {"titulo": "Ingeniería de Software", "institucion": "Universidad Nacional"},
    {"titulo": "Psicología", "institucion": "Universidad de Antioquia"},
    {"titulo": "Administración de Empresas", "institucion": "Externado"},
  ];

  final List<Map<String, String>> cursos = const [
    {"titulo": "Flutter Avanzado", "institucion": "Udemy"},
    {"titulo": "Bases de Datos SQL", "institucion": "Platzi"},
    {"titulo": "Inteligencia Artificial", "institucion": "Coursera"},
    {"titulo": "Ciberseguridad", "institucion": "Cisco"},
    {"titulo": "Marketing Digital", "institucion": "Google"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Estudios"),
        backgroundColor: const Color(0xFFF48FB1), // fucsia pastel
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection("Bachiller", bachiller, const Color(0xFFFDE2E4)),
          _buildSection("Tecnólogo", tecnologo, const Color(0xFFF3E5F5)),
          _buildSection("Profesión", profesion, const Color(0xFFE1F5FE)),
          _buildSection("Cursos", cursos, const Color(0xFFFFF9C4)),
        ],
      ),
    );
  }

  // Método para armar secciones
  Widget _buildSection(String titulo, List<Map<String, String>> data, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      color: color, // pastel
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        leading: const Icon(Icons.book, color: Colors.pink),
        title: Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFE91E63), // fucsia fuerte
          ),
        ),
        children: data.map((item) {
          return ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.pink),
            title: Text(item["titulo"]!),
            subtitle: Text(item["institucion"]!),
          );
        }).toList(),
      ),
    );
  }
}
