import 'package:flutter/material.dart';
import '../../config/theme.dart';
import 'recargas_historial_screen.dart';
import 'pagos_historial_screen.dart';

class HistorialScreen extends StatelessWidget {
  final String uid;

  const HistorialScreen({super.key, required this.uid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // 🔝 APPBAR
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Text(
          "Historial",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            const Text(
              "¿Qué historial deseas ver?",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 30),

            // 💳 BOTÓN RECARGAS
            _HistorialOpcion(
              icon: Icons.account_balance_wallet,
              titulo: "Recargas",
              subtitulo: "Ver historial de recargas realizadas",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecargasHistorialScreen(uid: uid),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 🚌 BOTÓN PAGOS
            _HistorialOpcion(
              icon: Icons.directions_bus,
              titulo: "Pagos",
              subtitulo: "Ver historial de viajes y pagos",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PagosHistorialScreen(uid: uid),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🃏 WIDGET OPCIÓN REUTILIZABLE
class _HistorialOpcion extends StatelessWidget {
  final IconData icon;
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const _HistorialOpcion({
    required this.icon,
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // 🎨 ÍCONO
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary, size: 28),
            ),

            const SizedBox(width: 16),

            // 📋 TEXTO
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitulo,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),

            // ▶️ FLECHA
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textLight,
            ),
          ],
        ),
      ),
    );
  }
}