import 'package:flutter/material.dart';

class empleos extends StatelessWidget {
  const empleos({super.key});

  // Simulamos lista de empleos
  final List<Map<String, String>> listaEmpleos = const [
    {
      "cargo": "Desarrollador Flutter",
      "empresa": "Tech Solutions",
      "fecha": "2021 - Actualidad"
    },
    {
      "cargo": "Analista de Datos",
      "empresa": "DataCorp",
      "fecha": "2019 - 2021"
    },
    {
      "cargo": "Soporte Técnico",
      "empresa": "HelpDesk S.A.",
      "fecha": "2017 - 2019"
    },
    {
      "cargo": "Practicante de Sistemas",
      "empresa": "Universidad Nacional",
      "fecha": "2016 - 2017"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Empleos"),
        backgroundColor: const Color(0xFFF48FB1), // fucsia pastel
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: listaEmpleos.length,
        itemBuilder: (context, index) {
          final empleo = listaEmpleos[index];
          return Card(
            color: const Color(0xFFF3E5F5), // lila pastel
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: const Icon(Icons.work, color: Colors.pink),
              title: Text(
                empleo["cargo"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE91E63), // fucsia
                ),
              ),
              subtitle: Text("${empleo["empresa"]} \n${empleo["fecha"]}"),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
