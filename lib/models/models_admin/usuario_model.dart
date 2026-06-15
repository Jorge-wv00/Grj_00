// class User {
//   final String id;
//   final String nombre;
//   final String ci;
//   final String correo;
//   final String telefono;
//   final String password;
//   //final List<String> rol;
//   final String rol; 
//   final String estado;
//   final Map<String, dynamic> perfil;

//   User({
//     required this.id,
//     required this.nombre,
//     required this.ci,
//     required this.correo,
//     required this.telefono,
//     required this.password,
//     required this.rol,
//     required this.estado,
//     required this.perfil,
//   });

//   // 🔽 JSON → Objeto
//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'] ?? '',
//       nombre: json['nombre'] ?? '',
//       ci: json['ci'] ?? '',
//       correo: json['correo'] ?? '',
//       password: json['password'] ?? '',
//       telefono: json['telefono'] ?? '',
//       //rol: List<String>.from(json['rol'] ?? []),
//       rol: json['rol'] ?? '',
//       estado: json['estado'] ?? '',
//       perfil: json['perfil'] ?? {},
//     );
//   }

//   // 🔼 Objeto → JSON
//   Map<String, dynamic> toJson() {
//     return {
//       "nombre": nombre,
//       "ci": ci,
//       "correo": correo,
//       "telefono": telefono,
//       "password": password, 
//       "rol": rol,
//       "estado": estado,
//       "perfil": perfil,
//     };
//   }
// }

class User {
  final String id;
  final String nombre;
  final String ci;
  final String correo;
  final String telefono;
  final String password;
  final String roles;
  final String estado;
  final Map<String, dynamic> perfil;

  User({
    required this.id,
    required this.nombre,
    required this.ci,
    required this.correo,
    required this.telefono,
    required this.password,
    required this.roles,
    required this.estado,
    required this.perfil,
  });

  // 🔽 CONVERTIR DE JSON A OBJETO (Recibir datos del servidor)
  // Maneja el rol tanto si viene como texto simple o como una lista.
  factory User.fromJson(Map<String, dynamic> json) {
    // --- Lógica para manejar el rol (sea String o List) ---
    String rolProcesado = '';
    final dynamic rolOriginal = json['roles'];

    if (rolOriginal is List) {
      // Si es una lista ["administrador"], tomamos el primer elemento
      rolProcesado = rolOriginal.isNotEmpty ? rolOriginal.first.toString() : '';
    } else {
      // Si ya es un String "cliente", lo usamos directamente
      rolProcesado = rolOriginal?.toString() ?? '';
    }

    return User(
      id: json['id'] ?? json['_id'] ?? '', // Soporte para id y _id de MongoDB
      nombre: json['nombre'] ?? '',
      ci: json['ci']?.toString() ?? '', // Convertimos a String por si llega como int
      correo: json['correo'] ?? '',
      password: json['password'] ?? '',
      telefono: json['telefono']?.toString() ?? '', 
      roles: rolProcesado, // <--- Usamos el rol ya procesado
      estado: json['estado'] ?? '',
      perfil: json['perfil'] ?? {},
    );
  }

  // 🔼 Objeto → JSON (Para enviar a FastAPI)
  Map<String, dynamic> toJson() {
    return {
      "nombre": nombre,
      "ci": ci,
      "correo": correo,
      "telefono": telefono,
      "password": password, 
      "roles": [roles], 
      "estado": estado,
      "perfil": perfil,
    };
  }

}
