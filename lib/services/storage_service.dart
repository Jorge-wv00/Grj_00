import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {

  // 🔐 Guardar sesión completa
  static Future<void> saveToken(String token, Map<String, dynamic> usuario) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("token", token);
    await prefs.setString("usuario", jsonEncode(usuario));
  }

  // 🔑 Obtener token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  // 👤 Obtener usuario
  static Future<Map<String, dynamic>?> getUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("usuario");

    if (data != null) {
      return jsonDecode(data);
    }
    return null;
  }

  // 🚪 Logout
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
    await prefs.remove("usuario");
  }
}