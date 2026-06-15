import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class PushService {
  static String get baseUrl => dotenv.env['API_URL']!;

  static Future<void> sendToken(String token, {String? userId}) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/device-token/"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "token": token,
          "user_id": userId,
          "device": "android"
        }),
      );
      print("✅ Token enviado: ${response.body}");
    } catch (e) {
      print("❌ Error enviando token: $e");
    }
  }
}