import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'storage_service.dart'; // Ajusta la ruta relativa a tu storage_service

class NotificationService {
  static String get baseUrl => dotenv.env['API_URL']!;

  // 🔐 Headers con token de sesión del Admin
  static Future<Map<String, String>> _headers() async {
    final token = await StorageService.getToken();
    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  /// 🔔 ENVIAR NOTIFICACIÓN MASIVA (Fase Demo)
  /// 🚀 Escalabilidad: En el futuro, si agregas notificaciones por segmento o individuales,
  /// solo debes crear métodos como 'enviarNotificacionPorUsuario(String uid, ...)' aquí.
// 🔔 ENVIAR NOTIFICACIÓN A USUARIO ESPECÍFICO
  static Future<bool> enviarNotificacionUsuario({
    required String userId,
    required String titulo,
    required String cuerpo,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/notifications/send/user"),
        headers: await _headers(),
        body: jsonEncode({
          "user_id": userId,
          "title": titulo,
          "body": cuerpo,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("🔔 Notificación enviada al usuario: $userId");
        return true;
      } else {
        print("❌ Error notificación: ${response.body}");
        return false;
      }
    } catch (e) {
      print("❌ Excepción notificación: $e");
      return false;
    }
  }
}

