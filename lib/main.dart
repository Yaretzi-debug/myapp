import 'package:flutter/material.dart';

void main() => runApp(AppReposteria());

class AppReposteria extends StatelessWidget {
  const AppReposteria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reposteria',
      home: Chef(),
    );
  }
}//fin clase AppReposteria

class Chef extends StatelessWidget {
  const Chef({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reposteria Tagle'),
        backgroundColor: Colors.pinkAccent,
        actions:[
          Icon(Icons.more),
        ]
      ),
      drawer: Drawer(),
      body:Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center, // Centrado vertical en la columna
    children: [
      Container(
        padding: const EdgeInsets.all(24),
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          // Degradado Rosa Flor de Cerezo
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFB7C5), // Rosa Cerezo claro
              Color(0xFFFF9EAF), // Rosa Cerezo un poco más intenso
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // La tarjeta se ajusta al contenido
          children: [
            // Avatar con imagen de red
            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.white24,
              backgroundImage: NetworkImage(
                'https://raw.githubusercontent.com/Yaretzi-debug/IAMoviles_appBarCard_Gpo_6I/refs/heads/main/tagle.jpg', // URL de ejemplo
              ),
            ),
            const SizedBox(height: 16),
            // Título
            const Text(
              'Yaretzi Tagle',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            // Subtítulo
            const Text(
              'Gerente de repostería',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w300,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
)
    );
  }
}//fin clase chef