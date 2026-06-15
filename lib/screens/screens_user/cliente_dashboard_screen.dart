import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../models/models_user/dashboard_info.dart';
import '../../services/services_user/dashboard_service.dart';
import '../../widgets/widgets_user/dashboard_header.dart';
import '../../widgets/widgets_user/dashboard_actions_grid.dart';
import '../../widgets/widgets_user/witdgets_dashboard/saldo_card.dart';
import '../../widgets/widgets_user/dashboard_action_buttons.dart';
import '../../widgets/widgets_user/proximos_viajes_section.dart';
import '../../widgets/widgets_user/dashboard_bottom_nav.dart';

class ClienteDashboardScreen extends StatefulWidget {
  const ClienteDashboardScreen({super.key});

  @override
  State<ClienteDashboardScreen> createState() => _ClienteDashboardScreenState();
}

class _ClienteDashboardScreenState extends State<ClienteDashboardScreen> {
  DashboardInfo? dashboardInfo;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  Future<void> cargarDatos() async {
    setState(() => loading = true);

    try {
      final info = await DashboardService.obtenerInfoCliente();
      setState(() {
        dashboardInfo = info;
      });
    } catch (e) {
      print("Error cargando dashboard: $e");
    }

    setState(() => loading = false);
  }

  // 🔄 REFRESCAR SOLO EL SALDO (sin loading de pantalla completa)
  Future<void> refrescarSaldo() async {
    try {
      final info = await DashboardService.obtenerInfoCliente();
      setState(() {
        dashboardInfo = info;
      });
    } catch (e) {
      print("Error refrescando saldo: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: RefreshIndicator(
                onRefresh: cargarDatos,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      // 🎨 HEADER
                      DashboardHeader(
                        nombreUsuario: dashboardInfo?.nombreUsuario ?? 'Usuario',
                      ),

                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🎴 GRID DE ACCIONES
                            DashboardActionsGrid(uid: dashboardInfo?.uidTarjeta ?? ""),

                            const SizedBox(height: 24),

                            // 💳 TARJETA DE SALDO
                            SaldoCard(
                              uid: dashboardInfo?.uidTarjeta,
                              saldo: dashboardInfo?.saldo ?? 0.0,
                              tieneTarjeta: dashboardInfo?.tieneTarjeta ?? false,
                              onRefrescar: refrescarSaldo, // ← AÑADIR
                            ),

                            const SizedBox(height: 20),

                            // 🔘 BOTONES ACCIÓN
                            const DashboardActionButtons(),

                            const SizedBox(height: 30),

                            // 🚌 PRÓXIMOS VIAJES
                            const ProximosViajesSection(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

      // 📱 BOTTOM NAVIGATION
      bottomNavigationBar: const DashboardBottomNav(),
    );
  }
}