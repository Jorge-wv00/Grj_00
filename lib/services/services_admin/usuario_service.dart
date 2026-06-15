import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../storage_service.dart';
import '../../models/models_admin/usuario_model.dart';

class UsuarioService {
  static String get baseUrl => dotenv.env['API_URL']!;

  // 🔐 Headers con token
  static Future<Map<String, String>> _headers() async {
    final token = await StorageService.getToken();

    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  // 👤 LISTAR USUARIOS
  static Future<List<User>> listarUsuarios() async {
    final res = await http.get(
      Uri.parse("$baseUrl/usuarios"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      //print("DATOS RECIBIDOS: $data");

      return data.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception("Error al listar usuarios: ${res.body}");
    }
  }

  // 👤 OBTENER USUARIO POR ID
  static Future<User> obtenerUsuario(String id) async {
    final res = await http.get(
      Uri.parse("$baseUrl/usuarios/$id"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return User.fromJson(data);
    } else {
      throw Exception("Error al obtener usuario: ${res.body}");
    }
  }

  // ➕ CREAR USUARIO
  static Future<bool> crearUsuario(User user) async {
    final res = await http.post(
      Uri.parse("$baseUrl/usuarios"),
      headers: await _headers(),
      body: jsonEncode(user.toJson()),
    );

    if (res.statusCode == 200 || res.statusCode == 201) {
      final json = jsonDecode(res.body);
      return json["ok"] == true;
    } else {
      throw Exception("Error al crear usuario: ${res.body}");
    }
  }

  // ✏️ ACTUALIZAR USUARIO
  static Future<bool> actualizarUsuario(String id, User user) async {
    final res = await http.put(
      Uri.parse("$baseUrl/usuarios/$id"),
      headers: await _headers(),
      body: jsonEncode(user.toJson()),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      return json["ok"] == true;
    } else {
      throw Exception("Error al actualizar usuario: ${res.body}");
    }
  }

  // ❌ ELIMINAR USUARIO
  static Future<bool> eliminarUsuario(String id) async {
    final res = await http.delete(
      Uri.parse("$baseUrl/usuarios/$id"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      return json["ok"] == true;
    } else {
      throw Exception("Error al eliminar usuario: ${res.body}");
    }
  }

    // 🔍 BUSCAR USUARIO POR CI Y CORREO
  static Future<Map<String, dynamic>?> buscarUsuario(
    String ci,
    String correo,
  ) async {
    final res = await http.get(
      Uri.parse("$baseUrl/usuarios/buscar/?ci=$ci&correo=$correo"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Usuario no encontrado: ${res.body}");
    }
  }
}
