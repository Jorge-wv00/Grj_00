class Tarjeta {
  final String id;
  final String uid;
  final String clienteId;
  final double saldo;
  final String estado;
  final String fechaRegistro;

  Tarjeta({
    required this.id,
    required this.uid,
    required this.clienteId,
    required this.saldo,
    required this.estado,
    required this.fechaRegistro,
  });

  // 🔽 JSON → Objeto
  factory Tarjeta.fromJson(Map<String, dynamic> json) {
    return Tarjeta(
      id: json['id'] ?? '',
      uid: json['uid'] ?? '',
      clienteId: json['cliente_id'] ?? '',
      saldo: (json['saldo'] ?? 0).toDouble(),
      estado: json['estado'] ?? '',
      fechaRegistro: json['fecha_registro'] ?? '',
    );
  }

  // 🔼 Objeto → JSON
  Map<String, dynamic> toJson() {
    return {
      "uid": uid,
    };
  }

  // ✅ Verificar si está activa
  bool get isActiva => estado == "activa";

  // 👤 Verificar si tiene cliente asignado
  bool get tieneCliente => clienteId.isNotEmpty;
}