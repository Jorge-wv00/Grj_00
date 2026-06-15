import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../models/models_admin/recarga_model.dart';

class RecargaListItem extends StatelessWidget {
  final Recarga recarga;

  const RecargaListItem({
    super.key,
    required this.recarga,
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

        // 💰 MONTO (reemplaza el ícono de mensaje)
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "\$",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                recarga.monto.toStringAsFixed(0),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // 📋 DATOS
        title: Row(
          children: [
            Text(
              "Tarjeta ${recarga.uid}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(width: 8),

            // 🟢 MÉTODO
            Row(
              children: [
                Icon(Icons.circle, size: 10, color: Colors.green[600]),
                const SizedBox(width: 4),
                Text(
                  recarga.metodo,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),

            // 💳 SALDO ANTES → DESPUÉS
            Text(
              "Saldo: \$${recarga.saldoAntes.toStringAsFixed(2)} → \$${recarga.saldoDespues.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 2),

            // 📅 FECHA
            Text(
              recarga.fechaFormateada,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}