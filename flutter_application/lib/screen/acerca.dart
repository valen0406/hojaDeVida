import 'package:flutter/material.dart';

class acerca extends StatelessWidget {
  const acerca({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Acerca de mí"),
        backgroundColor: const Color(0xFFF48FB1), // fucsia pastel
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          color: const Color(0xFFF3E5F5), // lila pastel
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Perfil Profesional",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE91E63), // fucsia fuerte
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "Soy una profesional apasionada por la tecnología y el desarrollo "
                  "móvil, con experiencia en Flutter, Dart y bases de datos. "
                  "Me caracterizo por mi creatividad, responsabilidad y "
                  "compromiso en cada proyecto que emprendo. "
                  "Mi objetivo es seguir creciendo como desarrolladora y aportar "
                  "soluciones innovadoras en el mundo digital.",
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
