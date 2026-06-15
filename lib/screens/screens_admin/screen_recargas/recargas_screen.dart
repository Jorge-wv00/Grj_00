import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../services/services_admin/recarga_service.dart';
import '../../../services/services_admin/tarjeta_service.dart';
import '../../../services/services_admin/usuario_service.dart';
import '../../../models/models_admin/recarga_model.dart';
import '../../../models/models_admin/tarjeta_model.dart';
import '../../../models/models_admin/usuario_model.dart';
import '../../../widgets/witgets_admin/witgets_recargas/recarga_list_item.dart';
import 'recarga_form_screen.dart';

class RecargasScreen extends StatefulWidget {
  const RecargasScreen({super.key});

  @override
  State<RecargasScreen> createState() => _RecargasScreenState();
}

class _RecargasScreenState extends State<RecargasScreen> {
  List<Recarga> recargas = [];
  List<Tarjeta> tarjetasActivas = [];
  List<User> usuarios = [];

  bool loadingRecargas = true;
  bool loadingTarjetas = true;
  bool loadingUsuarios = true;

  Tarjeta? tarjetaFiltro;
  User? cobradorSeleccionado;

  String filtroActivo = "todas";

  @override
  void initState() {
    super.initState();
    cargarRecargas();
    cargarTarjetasActivas();
    cargarUsuarios();
  }

  Future<void> cargarRecargas() async {
    setState(() => loadingRecargas = true);
    try {
      final data = await RecargaService.listarRecargas();
      setState(() {
        recargas = data;
        filtroActivo = "todas";
      });
    } catch (e) {
      print("Error: $e");
    }
    setState(() => loadingRecargas = false);
  }

  Future<void> filtrarPorUsuario() async {
    if (tarjetaFiltro == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecciona un UID")),
      );
      return;
    }
    setState(() => loadingRecargas = true);
    try {
      final data = await RecargaService.buscarPorUsuario(tarjetaFiltro!.uid);
      setState(() {
        recargas = data;
        filtroActivo = "usuario";
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
    setState(() => loadingRecargas = false);
  }

  Future<void> filtrarPorTarjeta() async {
    if (tarjetaFiltro == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecciona un UID")),
      );
      return;
    }
    setState(() => loadingRecargas = true);
    try {
      final data = await RecargaService.buscarPorTarjeta(tarjetaFiltro!.uid);
      setState(() {
        recargas = data;
        filtroActivo = "tarjeta";
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
    setState(() => loadingRecargas = false);
  }

  Future<void> filtrarPorCobrador() async {
    if (cobradorSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecciona un cobrador")),
      );
      return;
    }
    setState(() => loadingRecargas = true);
    try {
      final data =
          await RecargaService.buscarPorCobrador(cobradorSeleccionado!.id);
      setState(() {
        recargas = data;
        filtroActivo = "cobrador";
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
    setState(() => loadingRecargas = false);
  }

  Future<void> cargarTarjetasActivas() async {
    setState(() => loadingTarjetas = true);
    try {
      final data = await TarjetaService.listarTarjetas();
      setState(() {
        tarjetasActivas = data.where((t) => t.isActiva).toList();
      });
    } catch (e) {
      print("Error: $e");
    }
    setState(() => loadingTarjetas = false);
  }

  Future<void> cargarUsuarios() async {
    setState(() => loadingUsuarios = true);
    try {
      final data = await UsuarioService.listarUsuarios();
      setState(() => usuarios = data);
    } catch (e) {
      print("Error: $e");
    }
    setState(() => loadingUsuarios = false);
  }

  // 🔘 CHIP DE FILTRO REUTILIZABLE
  Widget _FiltroChip({
    required String label,
    required String valor,
    required VoidCallback onTap,
  }) {
    final isSelected = filtroActivo == valor;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textDark,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // 🔝 APPBAR
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: const Text(
          "Recargas",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: cargarRecargas,
            tooltip: "Ver todas",
          ),
        ],
      ),

      // ➕ BOTÓN NUEVA RECARGA
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RecargaFormScreen()),
          );
          cargarRecargas();
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🎛️ SECCIÓN FILTROS
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Filtros",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),

                // 🔽 DROPDOWN UID + CHIPS
                Row(
                  children: [
                    // DROPDOWN
                    Expanded(
                      child: loadingTarjetas
                          ? const LinearProgressIndicator()
                          : Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border:
                                    Border.all(color: Colors.grey[300]!),
                              ),
                              child: DropdownButtonFormField<Tarjeta>(
                                decoration: const InputDecoration(
                                  hintText: "Filtrar por UID",
                                  prefixIcon: Icon(
                                    Icons.filter_list,
                                    color: AppColors.primary,
                                    size: 20,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 8,
                                  ),
                                ),
                                value: tarjetaFiltro,
                                items: tarjetasActivas.map((t) {
                                  return DropdownMenuItem(
                                    value: t,
                                    child: Text(t.uid),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() => tarjetaFiltro = value);
                                },
                              ),
                            ),
                    ),

                    const SizedBox(width: 8),

                    // CHIP USUARIO
                    _FiltroChip(
                      label: "Usuario",
                      valor: "usuario",
                      onTap: filtrarPorUsuario,
                    ),

                    const SizedBox(width: 8),

                    // CHIP TARJETA
                    _FiltroChip(
                      label: "Tarjeta",
                      valor: "tarjeta",
                      onTap: filtrarPorTarjeta,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 📊 INDICADOR FILTRO ACTIVO
          if (filtroActivo != "todas")
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6),
              color: Colors.blue[50],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.filter_list, size: 16, color: Colors.blue[700]),
                  const SizedBox(width: 5),
                  Text(
                    filtroActivo == "usuario"
                        ? "Filtrado por Usuario"
                        : filtroActivo == "tarjeta"
                            ? "Filtrado por Tarjeta"
                            : "Filtrado por Cobrador",
                    style: TextStyle(
                      color: Colors.blue[700],
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: cargarRecargas,
                    child: Icon(Icons.close, size: 16, color: Colors.blue[700]),
                  ),
                ],
              ),
            ),

          // 📋 LISTA DE RECARGAS
          Expanded(
            child: loadingRecargas
                ? const Center(child: CircularProgressIndicator())
                : recargas.isEmpty
                    ? const Center(child: Text("No hay recargas"))
                    : ListView.builder(
                        itemCount: recargas.length,
                        itemBuilder: (_, i) {
                          return RecargaListItem(recarga: recargas[i]);
                        },
                      ),
          ),
        ],
      ),
    );
  }
}