import 'package:flutter/material.dart';

// --- PÁGINA 2: ESTILO CYBERPUNK ---
class PaginaDos extends StatelessWidget {
  const PaginaDos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A), // Fondo casi negro
      appBar: AppBar(
        title: const Text("Segunda página 6J", 
          style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 10,
        shadowColor: Colors.pinkAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contenedor con borde neón para la imagen
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://picsum.photos/400/300',
                  width: 300,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(color: Colors.pinkAccent),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                shadowColor: Colors.pinkAccent,
                elevation: 15,
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              ),
              onPressed: () => Navigator.pushNamed(context, '/tercera'),
              icon: const Icon(Icons.bolt),
              label: const Text("AVANZAR A PÁGINA 3", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}