// class Recarga {
//   final String uid;
//   final double monto;
//   final String metodo;
//   final double saldoAntes;
//   final double saldoDespues;
//   final String fecha;

//   Recarga({
//     required this.uid,
//     required this.monto,
//     required this.metodo,
//     required this.saldoAntes,
//     required this.saldoDespues,
//     required this.fecha,
//   });

//   // 🔽 JSON → Objeto
//   factory Recarga.fromJson(Map<String, dynamic> json) {
//     return Recarga(
//       uid: json['uid'] ?? '',
//       monto: (json['monto'] ?? 0).toDouble(),
//       metodo: json['metodo'] ?? '',
//       saldoAntes: (json['saldo_antes'] ?? 0).toDouble(),
//       saldoDespues: (json['saldo_despues'] ?? 0).toDouble(),
//       fecha: json['fecha'] ?? '',
//     );
//   }

//   // 🔼 Objeto → JSON (para POST)
//   Map<String, dynamic> toJson() {
//     return {
//       "uid": uid,
//       "monto": monto,
//       "metodo": metodo,
//     };
//   }

//   // 📅 Formatear fecha legible
//   String get fechaFormateada {
//     try {
//       final dt = DateTime.parse(fecha);
//       return "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
//     } catch (e) {
//       return fecha;
//     }
//   }
// }

class Recarga {
  final String id;
  final String uid;
  final String tarjetaId;
  final String cobradorId;
  final double monto;
  final String metodo;
  final String canal;
  final double saldoAntes;
  final double saldoDespues;
  final String txId;
  final String observacion;
  final String estado;
  final String fecha;

  Recarga({
    required this.id,
    required this.uid,
    required this.tarjetaId,
    required this.cobradorId,
    required this.monto,
    required this.metodo,
    required this.canal,
    required this.saldoAntes,
    required this.saldoDespues,
    required this.txId,
    required this.observacion,
    required this.estado,
    required this.fecha,
  });

  // 🔽 JSON → Objeto
  factory Recarga.fromJson(Map<String, dynamic> json) {
    return Recarga(
      id: json['id'] ?? '',
      uid: json['uid'] ?? '',
      tarjetaId: json['tarjeta_id'] ?? '',
      cobradorId: json['cobrador_id'] ?? '',
      monto: (json['monto'] ?? 0).toDouble(),
      metodo: json['metodo'] ?? '',
      canal: json['canal'] ?? '',
      saldoAntes: (json['saldo_antes'] ?? 0).toDouble(),
      saldoDespues: (json['saldo_despues'] ?? 0).toDouble(),
      txId: json['tx_id'] ?? '',
      observacion: json['observacion'] ?? '',
      estado: json['estado'] ?? '',
      fecha: json['fecha'] ?? '',
    );
  }

  // 🔼 Objeto → JSON (para POST)
  Map<String, dynamic> toJson() {
    return {
      "uid": uid,
      "cobrador_id": cobradorId,
      "monto": monto,
      "metodo": metodo,
      "canal": canal,
      "tx_id": txId,
      "observacion": observacion,
    };
  }

  // 📅 Formatear fecha legible
  String get fechaFormateada {
    try {
      final dt = DateTime.parse(fecha);
      return "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (e) {
      return fecha;
    }
  }

  // ✅ Verificar si está confirmada
  bool get isConfirmada => estado == "confirmado";
}