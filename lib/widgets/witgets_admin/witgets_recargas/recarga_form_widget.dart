import 'package:flutter/material.dart';
import '../../../models/models_admin/tarjeta_model.dart';

class RecargaFormWidget extends StatelessWidget {
  final List<Tarjeta> tarjetasActivas;
  final Tarjeta? tarjetaSeleccionada;
  final TextEditingController montoController;
  final TextEditingController txIdController;
  final TextEditingController observacionController;
  final bool loadingTarjetas;
  final bool creandoRecarga;
  final Function(Tarjeta?) onTarjetaChanged;
  final VoidCallback onCrearRecarga;

  const RecargaFormWidget({
    super.key,
    required this.tarjetasActivas,
    required this.tarjetaSeleccionada,
    required this.montoController,
    required this.txIdController,
    required this.observacionController,
    required this.loadingTarjetas,
    required this.creandoRecarga,
    required this.onTarjetaChanged,
    required this.onCrearRecarga,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.grey[100],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            "Crear Recarga",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // 🎫 DROPDOWN TARJETAS
          loadingTarjetas
              ? const LinearProgressIndicator()
              : DropdownButtonFormField<Tarjeta>(
                  decoration: const InputDecoration(
                    labelText: "Tarjeta (UID)",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.credit_card),
                    isDense: true,
                  ),
                  value: tarjetaSeleccionada,
                  items: tarjetasActivas.map((t) {
                    return DropdownMenuItem(
                      value: t,
                      child: Text(t.uid),
                    );
                  }).toList(),
                  onChanged: onTarjetaChanged,
                ),

          const SizedBox(height: 10),

          // 💰 CAMPO MONTO
          TextField(
            controller: montoController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Monto",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.attach_money),
              isDense: true,
            ),
          ),

          const SizedBox(height: 10),

          // 🆔 CAMPO TX_ID
          TextField(
            controller: txIdController,
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(
              labelText: "TX ID",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.receipt),
              isDense: true,
            ),
          ),

          const SizedBox(height: 10),

          // 📝 CAMPO OBSERVACIÓN
          TextField(
            controller: observacionController,
            keyboardType: TextInputType.text,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: "Observación (opcional)",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.note),
              isDense: true,
            ),
          ),

          const SizedBox(height: 10),

          // ✅ BOTÓN CREAR
          ElevatedButton(
            onPressed: creandoRecarga ? null : onCrearRecarga,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            child: creandoRecarga
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text(
                    "Crear Recarga",
                    style: TextStyle(color: Colors.white),
                  ),
          ),
        ],
      ),
    );
  }
}