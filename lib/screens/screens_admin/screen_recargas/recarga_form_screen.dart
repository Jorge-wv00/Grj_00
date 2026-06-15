import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../services/services_admin/recarga_service.dart';
import '../../../services/services_admin/tarjeta_service.dart';
import '../../../services/storage_service.dart';
import '../../../models/models_admin/tarjeta_model.dart';
import '../../../services/notification_service.dart';

class RecargaFormScreen extends StatefulWidget {
  const RecargaFormScreen({super.key});

  @override
  State<RecargaFormScreen> createState() => _RecargaFormScreenState();
}

class _RecargaFormScreenState extends State<RecargaFormScreen> {
  final TextEditingController montoController = TextEditingController();
  final TextEditingController txIdController = TextEditingController();
  final TextEditingController observacionController = TextEditingController();

  List<Tarjeta> tarjetasActivas = [];
  Tarjeta? tarjetaSeleccionada;
  bool loadingTarjetas = true;
  bool creandoRecarga = false;
  String? cobradorId;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  Future<void> cargarDatos() async {
    await Future.wait([
      cargarTarjetas(),
      cargarCobradorId(),
    ]);
  }

  Future<void> cargarTarjetas() async {
    try {
      final data = await TarjetaService.listarTarjetas();
      setState(() {
        tarjetasActivas = data.where((t) => t.isActiva).toList();
      });
    } catch (e) {
      print("Error cargando tarjetas: $e");
    }
    setState(() => loadingTarjetas = false);
  }

  Future<void> cargarCobradorId() async {
    try {
      final usuario = await StorageService.getUsuario();
      setState(() => cobradorId = usuario?["id"]);
    } catch (e) {
      print("Error cargando cobrador ID: $e");
    }
  }

  Future<void> crearRecarga() async {
    if (tarjetaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Selecciona una tarjeta")),
      );
      return;
    }

    if (montoController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingresa un monto válido")),
      );
      return;
    }

    if (txIdController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingresa un TX ID")),
      );
      return;
    }

    if (cobradorId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error: No se pudo obtener tu ID")),
      );
      return;
    }

    final monto = double.tryParse(montoController.text.trim());

    if (monto == null || monto <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("El monto debe ser mayor a 0")),
      );
      return;
    }

    setState(() => creandoRecarga = true);

  //   try {
  //     await RecargaService.crearRecarga(
  //       tarjetaSeleccionada!.uid,
  //       cobradorId!,
  //       monto,
  //       txIdController.text.trim(),
  //       observacionController.text.trim(),
  //     );

  //     if (mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text("✅ Recarga creada exitosamente")),
  //       );
  //       Navigator.pop(context);
  //     }
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("❌ Error: $e")),
  //     );
  //   }

  //   setState(() => creandoRecarga = false);
  // }

  try {
      // 1. Crear el registro de la recarga en la base de datos
      final exitoRecarga = await RecargaService.crearRecarga(
        tarjetaSeleccionada!.uid,
        cobradorId!,
        monto,
        txIdController.text.trim(),
        observacionController.text.trim(),
      );

      // 2. Si la base de datos procesó la recarga, disparamos la notificación
      // if (exitoRecarga) {
      //   String tituloPush = "¡Recarga Exitosa! 💰";
      //   String cuerpoPush = "Se ha acreditado una recarga de Bs. ${monto.toStringAsFixed(2)} con éxito.";

      //   // Invocamos de forma limpia el nuevo servicio modular
      //   await NotificationService.enviarNotificacionMasiva(
      //     titulo: tituloPush,
      //     cuerpo: cuerpoPush,
      //   );
      // }

      if (exitoRecarga) {
        // 🔔 Notificar al cliente específico dueño de la tarjeta
        await NotificationService.enviarNotificacionUsuario(
          userId: tarjetaSeleccionada!.clienteId, // ← ID del cliente de la tarjeta
          titulo: "¡Recarga Exitosa! 💰",
          cuerpo: "Se acreditó Bs. ${monto.toStringAsFixed(2)} a tu tarjeta ${tarjetaSeleccionada!.uid}.",
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Recarga creada y usuarios notificados")),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Error: $e")),
        );
      }
    }

    setState(() => creandoRecarga = false);
  }
  
  // 📝 CAMPO REUTILIZABLE
  Widget _Campo({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
          "Nueva Recarga",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // 🎫 DROPDOWN TARJETAS
            loadingTarjetas
                ? const LinearProgressIndicator()
                : Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: DropdownButtonFormField<Tarjeta>(
                      decoration: const InputDecoration(
                        hintText: "UID de la Tarjeta",
                        prefixIcon: Icon(
                          Icons.credit_card,
                          color: AppColors.primary,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                      ),
                      value: tarjetaSeleccionada,
                      items: tarjetasActivas.map((t) {
                        return DropdownMenuItem(
                          value: t,
                          child: Text(t.uid),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => tarjetaSeleccionada = value);
                      },
                    ),
                  ),

            const SizedBox(height: 14),

            // 💰 MONTO
            _Campo(
              controller: montoController,
              hint: "Monto",
              icon: Icons.attach_money,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 14),

            // 🆔 TX ID
            _Campo(
              controller: txIdController,
              hint: "TID",
              icon: Icons.tag,
            ),

            const SizedBox(height: 14),

            // 📝 OBSERVACIÓN
            _Campo(
              controller: observacionController,
              hint: "Observación (opcional)",
              icon: Icons.note_outlined,
            ),

            const SizedBox(height: 30),

            // ✅ BOTÓN CREAR
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: creandoRecarga ? null : crearRecarga,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: creandoRecarga
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        "Crear Recarga",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}