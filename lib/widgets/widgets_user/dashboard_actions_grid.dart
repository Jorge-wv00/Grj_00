import 'package:flutter/material.dart';
import 'dashboard_card.dart';
import '../../screens/screens_user/historial_screen.dart';

class DashboardActionsGrid extends StatelessWidget {
  final String uid; // ← AÑADIR

  const DashboardActionsGrid({super.key, required this.uid});
  //const DashboardActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 12,
      crossAxisSpacing: 2,
      children: [
        DashboardCard(
          icon: Icons.account_balance_wallet,
          label: "Recargar\nSaldo",
          onTap: () {
            // TODO: Implementar recarga
          },
        ),
        DashboardCard(
          icon: Icons.credit_card,
          label: "Mis\nTarjetas",
          onTap: () {
            // TODO: Implementar mis tarjetas
          },
        ),

        DashboardCard(
          icon: Icons.history,
          label: "Historial",
          onTap: () {
            // Necesitas pasar el uid de la tarjeta del cliente
            Navigator.push(
              context,
                MaterialPageRoute(
                builder: (_) => HistorialScreen(uid: uid),
                ),
              );
            },
          ),
        // DashboardCard(
        //   icon: Icons.history,
        //   label: "Historial",
        //   onTap: () {
        //     // TODO: Implementar historial
        //   },
        //),
        DashboardCard(
          icon: Icons.directions_bus,
          label: "Viajes",
          onTap: () {
            // TODO: Implementar viajes
          },
        ),
      ],
    );
  }
}