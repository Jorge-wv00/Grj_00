import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../storage_service.dart';
import '../../models/models_admin/recarga_model.dart';

class HistorialService {
  static String get baseUrl => dotenv.env['API_URL']!;

  static Future<Map<String, String>> _headers() async {
    final token = await StorageService.getToken();
    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  // 📋 OBTENER HISTORIAL POR UID DE TARJETA
  // TODO: Reemplazar con GET /pagos/tarjeta/{uid} cuando exista el endpoint
  static Future<List<Recarga>> obtenerHistorial(String uid) async {
    final res = await http.get(
      Uri.parse("$baseUrl/recargas/tarjeta/$uid"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      final List data = json is List ? json : (json['data'] ?? []);
      return data.map((e) => Recarga.fromJson(e)).toList();
    } else {
      throw Exception("Error al obtener historial: ${res.body}");
    }
  }
}