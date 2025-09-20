import 'package:flutter/material.dart';

class Acerca extends StatelessWidget {
  const Acerca({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior
      appBar: AppBar(
        title: const Text("Acerca de mí"),
        backgroundColor: const Color(0xFFF48FB1),
      ),

      body: SingleChildScrollView(
        // Para que pueda hacer scroll si el texto es largo
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Foto de perfil
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "https://images.wikia.com/phineasandferb/images/6/69/Vanessa.jpg",
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Anne Valentina Narvaez Gironza",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE91E63),
              ),
            ),
            const SizedBox(height: 10),

            // Texto del perfil profesional
            const Text(
              "Soy aprendiz del SENA en Análisis y Desarrollo de Software "
              "del CTPI Regional Cauca. "
              "He trabajado con lenguajes como Dart, PHP, Python, JavaScript, Java y demas. "
              "Me apasionan las bases de datos (MySQL, MongoDB, PostgreSQL, phpMyAdmin), "
              "la creación de diagramas, documentación de proyectos y el aseguramiento de calidad. \n\n"
              "Aspiro continuar mis estudios universitarios en Ingeniería de Software "
              "y trabajar con empresas pequeñas y grandes, apoyándolas con soluciones "
              "tecnológicas modernas y efectivas. Me motiva ayudar a los equipos a "
              "mejorar sus procesos mediante aplicaciones prácticas y bien diseñadas.",
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
