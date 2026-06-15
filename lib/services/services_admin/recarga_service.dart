// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter_dotenv/flutter_dotenv.dart';

// import 'storage_service.dart';
// import '../models/recarga_model.dart';

// class RecargaService {
//   static String get baseUrl => dotenv.env['API_URL']!;

//   // 🔐 Headers con token
//   static Future<Map<String, String>> _headers() async {
//     final token = await StorageService.getToken();

//     return {
//       "Content-Type": "application/json",
//       "Authorization": "Bearer $token",
//     };
//   }

//   // 📋 LISTAR TODAS LAS RECARGAS
//   static Future<List<Recarga>> listarRecargas() async {
//     final res = await http.get(
//       Uri.parse("$baseUrl/recargas/"),
//       headers: await _headers(),
//     );

//     if (res.statusCode == 200) {
//       final Map<String, dynamic> body = jsonDecode(res.body);
//       final List listado = body['data'];
//       //final List data = jsonDecode(res.body);
//       return listado.map((e) => Recarga.fromJson(e)).toList();
//     } else {
//       throw Exception("Error al listar recargas: ${res.body}");
//     }
//   }

//   // 🔍 FILTRAR RECARGAS POR USUARIO
//   static Future<List<Recarga>> buscarPorUsuario(String usuarioId) async {
//     final res = await http.get(
//       Uri.parse("$baseUrl/recargas/usuario/$usuarioId"),
//       headers: await _headers(),
//     );

//     if (res.statusCode == 200) {
//       final json = jsonDecode(res.body);
//       final List data = json['data'] ?? [];
//       return data.map((e) => Recarga.fromJson(e)).toList();
//     } else {
//       throw Exception("Error al buscar recargas por usuario: ${res.body}");
//     }
//   }

//   // 🔍 FILTRAR RECARGAS POR TARJETA (UID)
//   static Future<List<Recarga>> buscarPorTarjeta(String uid) async {
//     final res = await http.get(
//       Uri.parse("$baseUrl/recargas/tarjeta/$uid"),
//       headers: await _headers(),
//     );

//     if (res.statusCode == 200) {
//       final Map<String, dynamic> body = jsonDecode(res.body);
//       final List data = body['data'] ?? [];
//       //final List data = jsonDecode(res.body);
//       return data.map((e) => Recarga.fromJson(e)).toList();
//     } else {
//       throw Exception("Error al buscar recargas por tarjeta: ${res.body}");
//     }
//   }

//   // ➕ CREAR RECARGA
//   static Future<bool> crearRecarga(String uid, double monto) async {
//     final res = await http.post(
//       Uri.parse("$baseUrl/recargas/"),
//       headers: await _headers(),
//       body: jsonEncode({
//         "uid": uid,
//         "monto": monto,
//         "metodo": "efectivo",
//       }),
//     );

//     if (res.statusCode == 200 || res.statusCode == 201) {
//       return true;
//     } else {
//       throw Exception("Error al crear recarga: ${res.body}");
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../storage_service.dart';
import '../../models/models_admin/recarga_model.dart';

class RecargaService {
  static String get baseUrl => dotenv.env['API_URL']!;

  // 🔐 Headers con token
  static Future<Map<String, String>> _headers() async {
    final token = await StorageService.getToken();

    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  // 📋 LISTAR TODAS LAS RECARGAS
  static Future<List<Recarga>> listarRecargas() async {
    final res = await http.get(
      Uri.parse("$baseUrl/recargas/"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      //final List data = jsonDecode(res.body);
      final json = jsonDecode(res.body);
      
      List<dynamic> data;
      
      if (json is List) {
        // Si es un array directo
        data = json;
      } else if (json is Map && json['data'] != null) {
        // Si es un objeto con 'data'
        data = json['data'];
      } else {
        throw Exception("Formato de respuesta no reconocido");
      }

      return data.map((e) => Recarga.fromJson(e)).toList();
    } else {
      throw Exception("Error al listar recargas: ${res.body}");
    }
  }
  // 🔍 FILTRAR RECARGAS POR USUARIO (usa uid de tarjeta)
  static Future<List<Recarga>> buscarPorUsuario(String uid) async {
    final res = await http.get(
      Uri.parse("$baseUrl/recargas/usuario/$uid"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      final List data = json is List ? json : (json['data'] ?? []);
      return data.map((e) => Recarga.fromJson(e)).toList();
    } else {
      throw Exception("Error al buscar recargas por usuario: ${res.body}");
    }
  }

  // 🔍 FILTRAR RECARGAS POR TARJETA (usa uid de tarjeta)
  static Future<List<Recarga>> buscarPorTarjeta(String uid) async {
    final res = await http.get(
      Uri.parse("$baseUrl/recargas/tarjeta/$uid"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      final List data = json is List ? json : (json['data'] ?? []);
      return data.map((e) => Recarga.fromJson(e)).toList();
    } else {
      throw Exception("Error al buscar recargas por tarjeta: ${res.body}");
    }
  }

  // 🔍 FILTRAR RECARGAS POR COBRADOR
  // TODO: Cambiar baseUrl/usuarios por baseUrl/usuarios/cobradores cuando exista el endpoint
  static Future<List<Recarga>> buscarPorCobrador(String cobradorId) async {
    final res = await http.get(
      Uri.parse("$baseUrl/recargas/cobrador/$cobradorId"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      final List data = json is List ? json : (json['data'] ?? []);
      return data.map((e) => Recarga.fromJson(e)).toList();
    } else {
      throw Exception("Error al buscar recargas por cobrador: ${res.body}");
    }
  }

  // ➕ CREAR RECARGA
  static Future<bool> crearRecarga(
    String uid,
    String cobradorId,
    double monto,
    String txId,
    String observacion,
  ) async {
    final res = await http.post(
      Uri.parse("$baseUrl/recargas/"),
      headers: await _headers(),
      body: jsonEncode({
        "uid": uid,
        "cobrador_id": cobradorId,
        "monto": monto,
        "metodo": "efectivo",
        "canal": "caja",
        "tx_id": txId,
        "observacion": observacion,
      }),
    );

    if (res.statusCode == 200 || res.statusCode == 201) {
      return true;
    } else {
      throw Exception("Error al crear recarga: ${res.body}");
    }
  }
}