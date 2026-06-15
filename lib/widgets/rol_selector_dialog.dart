import 'package:flutter/material.dart';
import '../config/theme.dart';

class RolSelectorDialog extends StatelessWidget {
  final List<String> roles;
  final Function(String) onRolSeleccionado;

  const RolSelectorDialog({
    super.key,
    required this.roles,
    required this.onRolSeleccionado,
  });

  // 🎨 ÍCONO SEGÚN ROL
  IconData _iconoPorRol(String rol) {
    switch (rol) {
      case "administrador":
      case "admin":
        return Icons.admin_panel_settings;
      case "cliente":
        return Icons.person;
      case "cajero":
        return Icons.point_of_sale;
      case "chofer":
        return Icons.directions_bus;
      default:
        return Icons.account_circle;
    }
  }

  // 📝 LABEL SEGÚN ROL
  String _labelPorRol(String rol) {
    switch (rol) {
      case "administrador":
      case "admin":
        return "Administrador";
      case "cliente":
        return "Cliente";
      case "cajero":
        return "Cajero";
      case "chofer":
        return "Chofer";
      default:
        return rol;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔝 TÍTULO
            const Text(
              "¿Con qué rol deseas entrar?",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 20),

            // 🎭 LISTA DE ROLES
            ...roles.map((rol) => _RolOpcion(
                  icon: _iconoPorRol(rol),
                  label: _labelPorRol(rol),
                  onTap: () {
                    Navigator.pop(context);
                    onRolSeleccionado(rol);
                  },
                )),
          ],
        ),
      ),
    );
  }
}

// 🃏 WIDGET OPCIÓN ROL
class _RolOpcion extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _RolOpcion({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
            const Spacer(),
            const Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: AppColors.textLight,
            ),
          ],
        ),
      ),
    );
  }
}