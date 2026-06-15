import 'package:flutter/material.dart';
import '../../config/theme.dart';

class DashboardHeader extends StatelessWidget {
  final String nombreUsuario;

  const DashboardHeader({
    super.key,
    required this.nombreUsuario,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 👋 SALUDO
          Text(
            "Hola, $nombreUsuario",
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          // 👤 AVATAR
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              color: AppColors.primary,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}