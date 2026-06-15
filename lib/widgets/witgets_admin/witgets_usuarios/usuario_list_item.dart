import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../models/models_admin/usuario_model.dart';

class UsuarioListItem extends StatelessWidget {
  final User usuario;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  const UsuarioListItem({
    super.key,
    required this.usuario,
    required this.onEditar,
    required this.onEliminar,
  });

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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

        // 👤 AVATAR
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withOpacity(0.15),
          child: Text(
            usuario.nombre.isNotEmpty ? usuario.nombre[0].toUpperCase() : "?",
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // 📋 DATOS
        title: Text(
          usuario.nombre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: AppColors.textDark,
          ),
        ),
        subtitle: Text(
          usuario.correo,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textLight,
          ),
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