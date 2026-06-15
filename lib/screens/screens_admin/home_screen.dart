import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/witgets_admin/admin_sidebar.dart';
import 'screen_usuarios/usuarios_screen.dart';
import 'screen_tarjetas/tarjetas_screen.dart';
import 'screen_recargas/recargas_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool esDesktop = constraints.maxWidth > 600;

        return Scaffold(
          backgroundColor: AppColors.background,

          // 🍔 DRAWER solo en móvil
          drawer: esDesktop
              ? null // ← en desktop no hay drawer
              : Drawer(
                  child: AdminSidebar(parentContext: context),
                ),

          // 🔝 APPBAR
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,

            // 🔘 Ocultar hamburger en desktop
            automaticallyImplyLeading: !esDesktop,

            title: const Text(
              "Dashboard",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          // 📐 BODY
          body: esDesktop
              ? _layoutDesktop(context)
              : _layoutMovil(context),
        );
      },
    );
  }

  // 🖥️ LAYOUT DESKTOP (sidebar fijo + contenido)
  Widget _layoutDesktop(BuildContext context) {
    return Row(
      children: [
        // 📌 SIDEBAR FIJO
        SizedBox(
          width: 220,
          child: AdminSidebar(parentContext: context),
        ),

        // 📊 CONTENIDO PRINCIPAL
        Expanded(
          child: _contenidoDashboard(context),
        ),
      ],
    );
  }

  // 📱 LAYOUT MÓVIL (drawer + contenido)
  Widget _layoutMovil(BuildContext context) {
    return _contenidoDashboard(context);
  }

  // 🎴 CONTENIDO COMPARTIDO (cards del dashboard)
  Widget _contenidoDashboard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),

          // 🎴 CARDS DE ACCESOS RÁPIDOS
          Row(
            children: [
              // 👥 USUARIOS
              Expanded(
                child: _DashboardCard(
                  icon: Icons.people,
                  label: "Total\nUsuarios",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const UsuariosScreen()),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // 💳 TARJETAS
              Expanded(
                child: _DashboardCard(
                  icon: Icons.credit_card,
                  label: "Tarjetas\nAsignadas",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TarjetasScreen()),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // 🔄 RECARGAS
              Expanded(
                child: _DashboardCard(
                  icon: Icons.history,
                  label: "Historial\nde Recargas",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const RecargasScreen()),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 🃏 WIDGET CARD REUTILIZABLE
class _DashboardCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: 32),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}