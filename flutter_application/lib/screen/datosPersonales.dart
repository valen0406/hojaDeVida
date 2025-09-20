import 'package:flutter/material.dart';

class datosPersonales extends StatelessWidget {
  const datosPersonales({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Datos Personales"),
        backgroundColor: const Color(0xFFF48FB1), // fucsia pastel
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "https://cdn-icons-png.flaticon.com/512/3135/3135715.png", // avatar ejemplo
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: const Color(0xFFFDE2E4), // rosado pastel
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: Icon(Icons.person, color: Colors.pink),
                title: Text("Nombres:"),
                subtitle: Text("Ana Valentina"),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              color: const Color(0xFFF3E5F5), // lila pastel
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: Icon(Icons.person_outline, color: Colors.pink),
                title: Text("Apellidos:"),
                subtitle: Text("Gómez Pérez"),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              color: const Color(0xFFE1F5FE), // azul pastel
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: Icon(Icons.home, color: Colors.pink),
                title: Text("Dirección:"),
                subtitle: Text("Calle 123 #45-67"),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              color: const Color(0xFFFFF9C4), // amarillo pastel
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: Icon(Icons.phone, color: Colors.pink),
                title: Text("Teléfono:"),
                subtitle: Text("+57 300 123 4567"),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              color: const Color(0xFFC8E6C9), // verde pastel
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const ListTile(
                leading: Icon(Icons.email, color: Colors.pink),
                title: Text("Email:"),
                subtitle: Text("ana.valentina@email.com"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
