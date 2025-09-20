import 'package:flutter/material.dart';
import 'datosPersonales.dart';
import 'estudios.dart';
import 'empleos.dart';
import 'panelUsuario.dart';
import 'acerca.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hoja de Vida"),
        backgroundColor: const Color(0xFFF48FB1), // fucsia pastel
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFFFDE2E4), // rosado pastel
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFF48FB1), // fucsia pastel
              ),
              child: Text(
                "Menú de Navegación",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.pink),
              title: const Text("Inicio"),
              onTap: () {
                Navigator.pop(context); // regresa al home
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.pink),
              title: const Text("Panel de Usuario"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const panelUsuario()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.pink),
              title: const Text("Acerca de"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const acerca()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.email, color: Colors.pink),
              title: const Text("Correo"),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Correo: ejemplo@email.com")),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.pink),
              title: const Text("Salir"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: const Color(0xFFFCE4EC), // rosa suave
            child: ListTile(
              leading: const Icon(Icons.badge, color: Colors.pink),
              title: const Text("Datos Personales"),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.pink),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const datosPersonales()),
                );
              },
            ),
          ),
          Card(
            color: const Color(0xFFF3E5F5), // lila suave
            child: ListTile(
              leading: const Icon(Icons.school, color: Colors.pink),
              title: const Text("Estudios"),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.pink),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const estudios()),
                );
              },
            ),
          ),
          Card(
            color: const Color(0xFFE1F5FE), // azul pastel
            child: ListTile(
              leading: const Icon(Icons.work, color: Colors.pink),
              title: const Text("Empleos"),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.pink),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const empleos()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
