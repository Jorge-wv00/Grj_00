class DashboardInfo {
  final String nombreUsuario;
  final String? uidTarjeta;
  final double saldo;
  final bool tieneTarjeta;

  DashboardInfo({
    required this.nombreUsuario,
    this.uidTarjeta,
    required this.saldo,
    required this.tieneTarjeta,
  });
}