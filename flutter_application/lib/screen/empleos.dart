import 'package:flutter/material.dart';

class Empleos extends StatelessWidget {
  const Empleos({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> listaEmpleos = [
      {
        "empresa": "Empresa A",
        "cargo": "Auxiliar Administrativo",
        "año": "2018 - 2019",
      },
      {
        "empresa": "Empresa B",
        "cargo": "Desarrolladora Junior",
        "año": "2019 - 2020",
      },
      {
        "empresa": "Empresa C",
        "cargo": "Analista de Datos",
        "año": "2020 - 2022",
      },
      {
        "empresa": "Empresa D",
        "cargo": "Desarrolladora Flutter",
        "año": "2022 - Presente",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Empleos"),
        backgroundColor: const Color(0xFFF48FB1),
      ),
      body: ListView.builder(
        itemCount: listaEmpleos.length,
        itemBuilder: (context, indice) {
          final empleo = listaEmpleos[indice];
          return Card(
            margin: const EdgeInsets.all(10),
            color: const Color(0xFFE1F5FE),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: const Icon(Icons.work, color: Colors.pink),
              title: Text(
                empleo["cargo"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("${empleo["empresa"]} \n${empleo["año"]}"),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
