import '../../models/models_user/dashboard_info.dart';
import '../../models/models_admin/tarjeta_model.dart';
import '../storage_service.dart';
import '../services_admin/tarjeta_service.dart';

class DashboardService {
  // 📊 OBTENER INFO DEL DASHBOARD DEL CLIENTE
  static Future<DashboardInfo> obtenerInfoCliente() async {
    // 1. Obtener datos del usuario logueado
    final usuario = await StorageService.getUsuario();
    final nombreUsuario = usuario?["nombre"] ?? "Usuario";
    final clienteId = usuario?["id"] ?? "";

    // 2. Buscar tarjetas del cliente
    final todasLasTarjetas = await TarjetaService.listarTarjetas();
    final tarjetasDelCliente = todasLasTarjetas
        .where((t) => t.clienteId == clienteId)
        .toList();

    // 3. Si tiene tarjeta, tomar la primera (o sumar saldos si tiene varias)
    if (tarjetasDelCliente.isNotEmpty) {
      final tarjeta = tarjetasDelCliente.first;
      
      return DashboardInfo(
        nombreUsuario: nombreUsuario,
        uidTarjeta: tarjeta.uid,
        saldo: tarjeta.saldo,
        tieneTarjeta: true,
      );
    } else {
      // 4. No tiene tarjeta
      return DashboardInfo(
        nombreUsuario: nombreUsuario,
        uidTarjeta: null,
        saldo: 0.0,
        tieneTarjeta: false,
      );
    }
  }
}