import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../models/models_admin/recarga_model.dart';
import '../../services/services_user/historial_service.dart';
import '../../widgets/widgets_user/witdgets_historial/historial_seccion.dart';

class RecargasHistorialScreen extends StatefulWidget {
  final String uid;

  const RecargasHistorialScreen({super.key, required this.uid});

  @override
  State<RecargasHistorialScreen> createState() =>
      _RecargasHistorialScreenState();
}

class _RecargasHistorialScreenState extends State<RecargasHistorialScreen> {
  List<Recarga> todasLasRecargas = [];
  bool loading = true;
  String filtroActivo = "semanal";

  @override
  void initState() {
    super.initState();
    cargarHistorial();
  }

  Future<void> cargarHistorial() async {
    setState(() => loading = true);

    try {
      // TODO: Reemplazar con endpoint específico de recargas por uid cuando exista
      final data = await HistorialService.obtenerHistorial(widget.uid);
      setState(() => todasLasRecargas = data);
    } catch (e) {
      print("Error cargando historial recargas: $e");
    }

    setState(() => loading = false);
  }

  // 📅 FILTRAR LOCALMENTE
  // TODO: Pasar filtro como parámetro al service cuando el backend lo soporte
  List<Recarga> get recargasFiltradas {
    final ahora = DateTime.now();

    if (filtroActivo == "diario") {
      return todasLasRecargas.where((r) {
        try {
          final fecha = DateTime.parse(r.fecha);
          return fecha.year == ahora.year &&
              fecha.month == ahora.month &&
              fecha.day == ahora.day;
        } catch (_) {
          return false;
        }
      }).toList();
    }

    if (filtroActivo == "semanal") {
      final inicioSemana =
          ahora.subtract(Duration(days: ahora.weekday - 1));
      return todasLasRecargas.where((r) {
        try {
          final fecha = DateTime.parse(r.fecha);
          return fecha
              .isAfter(inicioSemana.subtract(const Duration(days: 1)));
        } catch (_) {
          return false;
        }
      }).toList();
    }

    return todasLasRecargas;
  }

  double get totalFiltrado =>
      recargasFiltradas.fold(0, (sum, r) => sum + r.monto);

  Map<String, List<Recarga>> get recargasAgrupadas {
    final Map<String, List<Recarga>> grupos = {};
    final ahora = DateTime.now();

    for (final r in recargasFiltradas) {
      try {
        final fecha = DateTime.parse(r.fecha);
        final String clave;

        if (fecha.year == ahora.year &&
            fecha.month == ahora.month &&
            fecha.day == ahora.day) {
          clave = "Hoy";
        } else if (fecha.year == ahora.year &&
            fecha.month == ahora.month &&
            fecha.day == ahora.day - 1) {
          clave = "Ayer";
        } else {
          clave =
              "${fecha.day.toString().padLeft(2, '0')}/${fecha.month.toString().padLeft(2, '0')}/${fecha.year}";
        }

        grupos.putIfAbsent(clave, () => []).add(r);
      } catch (_) {}
    }

    return grupos;
  }

  @override
  Widget build(BuildContext context) {
    final String tituloFiltro =
        filtroActivo == "diario" ? "Hoy" : "Esta Semana";

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Text(
          "Historial de Recargas",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        children: [
          // 🎛️ TOGGLE DIARIO / SEMANAL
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

          // 📋 LISTA
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : recargasFiltradas.isEmpty
                    ? Center(
                        child: Text(
                          "No hay recargas $tituloFiltro",
                          style:
                              const TextStyle(color: AppColors.textLight),
                        ),
                      )
                    : ListView(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(16, 8, 16, 4),
                            child: Text(
                              tituloFiltro,
                              style: const TextStyle(
                                fontSize: 15,
                                color: AppColors.textLight,
                              ),
                            ),
                          ),
                          const Divider(height: 1),
                          ...recargasAgrupadas.entries.map(
                            (entry) => HistorialSeccion(
                              titulo: entry.key,
                              recargas: entry.value,
                            ),
                          ),
                        ],
                      ),
          ),

          // 💰 TOTAL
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
              "Total ${filtroActivo == 'diario' ? 'Diario' : 'Semanal'}: Bs ${totalFiltrado.toStringAsFixed(2)}",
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