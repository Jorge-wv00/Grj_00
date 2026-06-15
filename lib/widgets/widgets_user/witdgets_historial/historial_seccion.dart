import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../models/models_admin/recarga_model.dart';
import 'historial_item.dart';

class HistorialSeccion extends StatelessWidget {
  final String titulo;
  final List<Recarga> recargas;

  const HistorialSeccion({
    super.key,
    required this.titulo,
    required this.recargas,
  });

  @override
  Widget build(BuildContext context) {
    if (recargas.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 📅 TÍTULO SECCIÓN
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            titulo,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textLight,
            ),
          ),
        ),

        const Divider(height: 1),

        // 📋 ITEMS
        ...recargas.map((r) => Column(
              children: [
                HistorialItem(recarga: r),
                const Divider(height: 1),
              ],
            )),
      ],
    );
  }
}