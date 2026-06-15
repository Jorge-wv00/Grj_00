import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../services/services_admin/tarjeta_service.dart';
import '../../../models/models_admin/tarjeta_model.dart';
import '../../../widgets/witgets_admin/witgets_tarjetas/tarjeta_list_item.dart';
import 'tarjeta_form_screen.dart';

class TarjetasScreen extends StatefulWidget {
  const TarjetasScreen({super.key});

  @override
  State<TarjetasScreen> createState() => _TarjetasScreenState();
}

class _TarjetasScreenState extends State<TarjetasScreen> {
  List<Tarjeta> tarjetas = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    cargarTarjetas();
  }

  Future<void> cargarTarjetas() async {
    setState(() => loading = true);

    try {
      final data = await TarjetaService.listarTarjetas();
      setState(() => tarjetas = data);
    } catch (e) {
      print("Error cargando tarjetas: $e");
    }

    setState(() => loading = false);
  }

  void abrirFormulario() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TarjetaFormScreen()),
    );
    cargarTarjetas();
  }

  // TODO: Implementar eliminar cuando exista el endpoint
  void eliminar(String id) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Función disponible próximamente")),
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
          "Tarjetas",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      // ➕ BOTÓN CREAR
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: abrirFormulario,
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: Column(
        children: [
          const SizedBox(height: 12),

          // 🔍 BUSCADOR (visual, funcionalidad pendiente de endpoint)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const TextField(
                // TODO: Implementar búsqueda cuando exista el endpoint
                enabled: false,
                decoration: InputDecoration(
                  hintText: "Buscar Tarjeta...",
                  prefixIcon: Icon(Icons.search, color: AppColors.primary),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // 📋 LISTA DE TARJETAS
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : tarjetas.isEmpty
                    ? const Center(child: Text("No hay tarjetas"))
                    : ListView.builder(
                        itemCount: tarjetas.length,
                        itemBuilder: (_, i) {
                          final t = tarjetas[i];
                          return TarjetaListItem(
                            tarjeta: t,
                            onEditar: () {
                              // TODO: Implementar editar tarjeta
                            },
                            onEliminar: () => eliminar(t.id),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}