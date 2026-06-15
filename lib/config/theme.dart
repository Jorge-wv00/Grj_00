import 'package:flutter/material.dart';

// class AppColors {
//   // 🎨 Colores principales
//   static const Color primary = Color(0xFFFF8C00);        // Naranja
//   static const Color primaryDark = Color(0xFFE67E00);    // Naranja oscuro
//   static const Color background = Color(0xFFFFF5E6);     // Beige claro
//   static const Color white = Colors.white;
//   static const Color textDark = Color(0xFF333333);
//   static const Color textLight = Color(0xFF666666);
//   static const Color textOrange = Color(0xFFFF8C00);
// }

class AppColors {
  // 🎨 Colores principales (Verdes Oscuros)
  static const Color primary = Color(0xFF013220);        // Verde oscuro profundo (#013220)
  static const Color primaryDark = Color(0xFF013227);    // Verde oscuro azulado (#013227)
  static const Color background = Color(0xFFFFF5E6);     // Beige claro
  static const Color white = Colors.white;
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF666666);
  static const Color textGreen = Color(0xFF01231C);      // Verde bosque muy oscuro (#01231C)
}

class AppTextStyles {
  // 📝 Estilos de texto
  static const TextStyle title = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 16,
    color: Colors.white,
  );

  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textGreen,
  );

  static const TextStyle link = TextStyle(
    fontSize: 14,
    color: AppColors.textGreen,
    decoration: TextDecoration.underline,
  );
}