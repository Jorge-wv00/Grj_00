import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../storage_service.dart';
import '../../models/models_admin/tarjeta_model.dart';

class TarjetaService {
  static String get baseUrl => dotenv.env['API_URL']!;

  // 🔐 Headers con token
  static Future<Map<String, String>> _headers() async {
    final token = await StorageService.getToken();

    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  // 📋 LISTAR TARJETAS
  static Future<List<Tarjeta>> listarTarjetas() async {
    final res = await http.get(
      Uri.parse("$baseUrl/tarjetas"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((e) => Tarjeta.fromJson(e)).toList();
    } else {
      throw Exception("Error al listar tarjetas: ${res.body}");
    }
  }

  // ➕ CREAR TARJETA
  static Future<Map<String, dynamic>> crearTarjeta(String uid) async {
    final res = await http.post(
      Uri.parse("$baseUrl/tarjetas"),
      headers: await _headers(),
      body: jsonEncode({"uid": uid}),
    );

    if (res.statusCode == 200 || res.statusCode == 201) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Error al crear tarjeta: ${res.body}");
    }
  }

  // 🔗 ASIGNAR TARJETA
  // static Future<bool> asignarTarjeta(String tarjetaId, String clienteId) async {
  //   final res = await http.post(
  //     Uri.parse("$baseUrl/tarjetas/asignar"),
  //     headers: await _headers(),
  //     body: jsonEncode({
  //       "tarjeta_id": tarjetaId,
  //       "cliente_id": clienteId,
  //     }),
  //   );

  //   if (res.statusCode == 200) {
  //     final json = jsonDecode(res.body);
  //     return json["ok"] == true || json["message"] != null;
  //   } else {
  //     throw Exception("Error al asignar tarjeta: ${res.body}");
  //   }
  // }



  static Future<bool> asignarTarjeta(String tarjetaId, String clienteId) async {
  print("═══════════════════════════════════");
  print("tarjeta_id: $tarjetaId");
  print("cliente_id: $clienteId");
  print("═══════════════════════════════════");

  final res = await http.post(
    Uri.parse("$baseUrl/tarjetas/asignar"),
    headers: await _headers(),
    body: jsonEncode({
      "tarjeta_id": tarjetaId,
      "cliente_id": clienteId,
    }),
  );

  print("STATUS: ${res.statusCode}");
  print("RESPUESTA: ${res.body}");
  print("═══════════════════════════════════");

  if (res.statusCode == 200) {
    final json = jsonDecode(res.body);
    return json["ok"] == true || json["message"] != null;
  } else {
    throw Exception("Error al asignar tarjeta: ${res.body}");
  }
}
}