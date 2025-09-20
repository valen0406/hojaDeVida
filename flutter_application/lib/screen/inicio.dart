// Esta es la pantalla principal de mi Hoja de Vida
// Aquí tengo el menú de navegación con Drawer y las opciones principales

import 'package:flutter/material.dart';
import 'datosPersonales.dart';
import 'estudios.dart';
import 'empleos.dart';
import 'panelUsuario.dart';
import 'acerca.dart';
import 'package:flutter/services.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar es la barra superior de la aplicación
      appBar: AppBar(
        title: const Text("Hoja de Vida"),
        backgroundColor: const Color(0xFFF48FB1),
      ),

      // Drawer es el menú lateral que se despliega
      drawer: Drawer(
        backgroundColor: const Color(0xFFFDE2E4),
        child: ListView(
          padding: EdgeInsets.zero, // quito márgenes internos
          children: [
            // Encabezado del Drawer
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFF48FB1)),
              child: Text(
                "Menú de Navegación",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            // Opción: Inicio
            ListTile(
              leading: const Icon(Icons.home, color: Colors.pink),
              title: const Text("Inicio"),
              onTap: () {
                Navigator.pop(context); // cierro el Drawer
              },
            ),
            // Opción: Panel de Usuario
            ListTile(
              leading: const Icon(Icons.person, color: Colors.pink),
              title: const Text("Panel de Usuario"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PanelUsuario()),
                );
              },
            ),
            // Opción: Acerca de
            ListTile(
              leading: const Icon(Icons.info, color: Colors.pink),
              title: const Text("Acerca de"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Acerca()),
                );
              },
            ),
            // Opción: Correo (no abre pantalla, solo muestra un mensaje)
            ListTile(
              leading: const Icon(Icons.email, color: Colors.pink),
              title: const Text("Correo"),
              onTap: () {
                // Muestro un mensaje en la parte inferior
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Correo: ana.valentina@email.com"),
                  ),
                );
              },
            ),
            // Opción: Salir (cierra el Drawer)
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.pink),
              title: const Text("Salir"),
              onTap: () {
                SystemNavigator.pop();
              },
            ),
          ],
        ),
      ),

      // Cuerpo principal con tarjetas de menú
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Opción: Datos Personales
          _tarjetaMenu(
            contexto: context,
            titulo: "Datos Personales",
            icono: Icons.badge,
            pantalla: const DatosPersonales(),
            color: const Color(0xFFFCE4EC),
          ),
          // Opción: Estudios
          _tarjetaMenu(
            contexto: context,
            titulo: "Estudios",
            icono: Icons.school,
            pantalla: const Estudios(),
            color: const Color(0xFFF3E5F5),
          ),
          // Opción: Empleos
          _tarjetaMenu(
            contexto: context,
            titulo: "Empleos",
            icono: Icons.work,
            pantalla: const Empleos(),
            color: const Color(0xFFE1F5FE),
          ),
        ],
      ),
    );
  }

  // Método que construye una tarjeta de menú reutilizable
  Widget _tarjetaMenu({
    required BuildContext contexto,
    required String titulo,
    required IconData icono,
    required Widget pantalla,
    required Color color,
  }) {
    return Card(
      color: color, // color pastel
      child: ListTile(
        leading: Icon(icono, color: Colors.pink), // ícono fucsia
        title: Text(titulo),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.pink),
        onTap: () {
          // Cuando doy clic, me lleva a la pantalla correspondiente
          Navigator.push(
            contexto,
            MaterialPageRoute(builder: (context) => pantalla),
          );
        },
      ),
    );
  }
}
