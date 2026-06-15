import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../models/models_admin/recarga_model.dart';

class HistorialItem extends StatelessWidget {
  final Recarga recarga;

  const HistorialItem({
    super.key,
    required this.recarga,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        children: [
          // 🚌 ÍCONO
          // TODO: Reemplazar con ícono de línea cuando exista endpoint pagos
          const Icon(
            Icons.directions_bus,
            color: AppColors.primary,
            size: 28,
          ),

          const SizedBox(width: 12),

          // 📋 DATOS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 💰 MONTO
                // TODO: Reemplazar "Recarga" por nombre de línea cuando exista endpoint pagos
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Recarga – Bs ${recarga.monto.toStringAsFixed(2)}",
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      TextSpan(
                        text: "  –  ${_soloHora(recarga.fecha)} hs",
                        style: const TextStyle(
                          color: AppColors.textLight,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🕐 EXTRAER SOLO LA HORA DE LA FECHA
  String _soloHora(String fecha) {
    try {
      final dt = DateTime.parse(fecha);
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return "";
    }
  }
}