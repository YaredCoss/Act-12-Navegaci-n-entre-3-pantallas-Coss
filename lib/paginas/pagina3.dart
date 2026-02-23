import 'package:flutter/material.dart';

// --- PÁGINA 3: ESTILO MINT & DARK ---
class PaginaTres extends StatelessWidget {
  const PaginaTres({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF002B2B), // Verde muy oscuro
      appBar: AppBar(
        title: const Text("página 3 El Coss", 
          style: TextStyle(color: Color(0xFF00FFC8), fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF004D40),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF00FFC8)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.stars_rounded, size: 120, color: Color(0xFF00FFC8)),
            const SizedBox(height: 10),
            const Text(
              "¡LOGRO DESBLOQUEADO!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const Text(
              "Navegación completada",
              style: TextStyle(color: Color(0xFF00FFC8), fontSize: 16),
            ),
            const SizedBox(height: 50),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF00FFC8), width: 2),
                foregroundColor: const Color(0xFF00FFC8),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
              icon: const Icon(Icons.refresh),
              label: const Text("REINICIAR TOUR"),
            ),
          ],
        ),
      ),
    );
  }
}