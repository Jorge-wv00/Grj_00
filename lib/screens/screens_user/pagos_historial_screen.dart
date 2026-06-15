import 'package:flutter/material.dart';
import '../../config/theme.dart';

class PagosHistorialScreen extends StatefulWidget {
  final String uid;

  const PagosHistorialScreen({super.key, required this.uid});

  @override
  State<PagosHistorialScreen> createState() => _PagosHistorialScreenState();
}

class _PagosHistorialScreenState extends State<PagosHistorialScreen> {
  bool loading = false;
  String filtroActivo = "semanal";

  // TODO: Crear PagoModel cuando exista el endpoint
  // TODO: Crear PagosService con GET /transacciones/tarjeta/{uid}
  // TODO: Llamar al service en initState igual que RecargasHistorialScreen
  // TODO: Implementar filtrado diario/semanal igual que RecargasHistorialScreen
  // TODO: Implementar agrupación por fecha igual que RecargasHistorialScreen

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Text(
          "Historial de Pagos",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        children: [
          // 🎛️ TOGGLE DIARIO / SEMANAL (listo para conectar)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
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
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => filtroActivo = "diario"),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: filtroActivo == "diario"
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "Diario",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: filtroActivo == "diario"
                                ? AppColors.primary
                                : AppColors.textLight,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => filtroActivo = "semanal"),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: filtroActivo == "semanal"
                              ? AppColors.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "Semanal",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: filtroActivo == "semanal"
                                ? Colors.white
                                : AppColors.textLight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 📋 CONTENIDO (pendiente endpoint)
          const Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_bus_outlined,
                    size: 60,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Historial de pagos",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Próximamente disponible",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textLight,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 💰 TOTAL (listo para conectar)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              border: Border(
                top: BorderSide(color: AppColors.primary.withOpacity(0.3)),
              ),
            ),
            child: Text(
              "Total ${filtroActivo == 'diario' ? 'Diario' : 'Semanal'}: Bs 0.00",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}