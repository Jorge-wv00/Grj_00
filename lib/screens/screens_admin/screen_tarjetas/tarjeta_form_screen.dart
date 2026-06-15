import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../services/services_admin/tarjeta_service.dart';
import '../../../services/services_admin/usuario_service.dart';
import '../../../models/models_admin/usuario_model.dart';

class TarjetaFormScreen extends StatefulWidget {
  const TarjetaFormScreen({super.key});

  @override
  State<TarjetaFormScreen> createState() => _TarjetaFormScreenState();
}

class _TarjetaFormScreenState extends State<TarjetaFormScreen> {
  final TextEditingController uidController = TextEditingController();

  List<User> clientes = [];
  User? clienteSeleccionado;
  String? tarjetaIdCreada;

  bool loadingClientes = true;
  bool creandoTarjeta = false;
  bool asignandoTarjeta = false;

  @override
  void initState() {
    super.initState();
    cargarClientes();
  }

  Future<void> cargarClientes() async {
    setState(() => loadingClientes = true);

    try {
      final usuarios = await UsuarioService.listarUsuarios();
      setState(() {
        clientes = usuarios.where((u) => u.roles == "cliente").toList();
      });
    } catch (e) {
      print("Error cargando clientes: $e");
    }

    setState(() => loadingClientes = false);
  }

  Future<void> crearTarjeta() async {
    if (uidController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingresa un UID válido")),
      );
      return;
    }

    setState(() => creandoTarjeta = true);

    try {
      final response =
          await TarjetaService.crearTarjeta(uidController.text.trim());
      setState(() => tarjetaIdCreada = response['id']);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ Tarjeta creada: ${response['uid']}")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Error: $e")),
      );
    }

    setState(() => creandoTarjeta = false);
  }

  Future<void> asignarTarjeta() async {
    if (tarjetaIdCreada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Primero crea una tarjeta")),
      );
      return;
    }

    if (clienteSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecciona un cliente")),
      );
      return;
    }

    setState(() => asignandoTarjeta = true);

    try {
      await TarjetaService.asignarTarjeta(
        tarjetaIdCreada!,
        clienteSeleccionado!.id,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Tarjeta asignada exitosamente")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ El cliente ya tiene tarjeta asignada")),
      );
    }

    setState(() => asignandoTarjeta = false);
  }

  // 📝 CAMPO UID REUTILIZABLE
  Widget _CampoUid() {
    return Container(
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
      child: TextField(
        controller: uidController,
        decoration: const InputDecoration(
          hintText: "UID de la tarjeta",
          hintStyle: TextStyle(color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  // 🔘 BOTÓN PRINCIPAL REUTILIZABLE
  Widget _BotonPrincipal({
    required String label,
    required VoidCallback? onPressed,
    required bool loading,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: loading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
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
        automaticallyImplyLeading: false,
        title: const Text(
          "Crear Tarjeta",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // 🔤 CAMPO UID
            _CampoUid(),

            const SizedBox(height: 16),

            // ✅ BOTÓN CREAR TARJETA
            _BotonPrincipal(
              label: "Crear Tarjeta",
              onPressed: crearTarjeta,
              loading: creandoTarjeta,
            ),

            const SizedBox(height: 24),

            // 👤 SELECTOR CLIENTE
            loadingClientes
                ? const LinearProgressIndicator()
                : Container(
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
                    child: DropdownButtonFormField<User>(
                      decoration: const InputDecoration(
                        hintText: "Seleccionar Cliente o Usuario",
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                      ),
                      value: clienteSeleccionado,
                      items: clientes.map((c) {
                        return DropdownMenuItem(
                          value: c,
                          child: Text("${c.nombre} - ${c.ci}"),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => clienteSeleccionado = value);
                      },
                    ),
                  ),

            const SizedBox(height: 16),

            // 🔗 BOTÓN ASIGNAR TARJETA
            _BotonPrincipal(
              label: "Asignar Tarjeta",
              onPressed: asignarTarjeta,
              loading: asignandoTarjeta,
            ),
          ],
        ),
      ),
    );
  }
}