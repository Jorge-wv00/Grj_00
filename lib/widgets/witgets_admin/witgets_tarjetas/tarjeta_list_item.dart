import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../models/models_admin/tarjeta_model.dart';

class TarjetaListItem extends StatelessWidget {
  final Tarjeta tarjeta;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  const TarjetaListItem({
    super.key,
    required this.tarjeta,
    required this.onEditar,
    required this.onEliminar,
  });

  // 🎨 COLOR Y TEXTO SEGÚN ESTADO
  Color get _estadoColor {
    switch (tarjeta.estado) {
      case "activa":
        return Colors.green;
      case "sin_asignar":
        return Colors.grey;
      default:
        return Colors.red;
    }
  }

  String get _estadoLabel {
    switch (tarjeta.estado) {
      case "activa":
        return "Activa";
      case "sin_asignar":
        return "Sin asignar";
      default:
        return tarjeta.estado;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

        // 💳 ÍCONO TARJETA
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.credit_card,
            color: AppColors.primary,
          ),
        ),

        // 📋 DATOS
        title: Row(
          children: [
            Text(
              "Tarjeta ${tarjeta.uid}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(width: 8),

            // 🟢 BADGE ESTADO
            Row(
              children: [
                Icon(Icons.circle, size: 10, color: _estadoColor),
                const SizedBox(width: 4),
                Text(
                  _estadoLabel,
                  style: TextStyle(
                    fontSize: 12,
                    color: _estadoColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),

        // 👤 CLIENTE ID
        // TODO: Reemplazar cliente_id por cliente_nombre cuando el endpoint lo devuelva
        subtitle: Text(
          tarjeta.tieneCliente ? tarjeta.clienteId : "Sin cliente asignado",
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textLight,
          ),
          overflow: TextOverflow.ellipsis,
        ),

        // ⚙️ BOTONES ACCIÓN
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ✏️ EDITAR
            _ActionButton(
              icon: Icons.edit,
              color: AppColors.primary,
              onTap: onEditar,
            ),
            const SizedBox(width: 8),

            // 🗑️ ELIMINAR
            _ActionButton(
              icon: Icons.delete,
              color: AppColors.primaryDark.withOpacity(0.75),
              onTap: onEliminar,
            ),
          ],
        ),
      ),
    );
  }
}

// 🔘 BOTÓN ACCIÓN REUTILIZABLE
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}