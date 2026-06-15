import 'package:flutter/material.dart';
import '../../../models/models_admin/tarjeta_model.dart';
import '../../../models/models_admin/usuario_model.dart';

class RecargaFiltrosWidget extends StatelessWidget {
  final List<Tarjeta> tarjetasActivas;
  final Tarjeta? tarjetaFiltroSeleccionada;

  // TODO: Cuando exista GET /usuarios/cobradores, reemplazar
  // List<User> usuarios por List<User> cobradores
  final List<User> usuarios;
  final User? cobradorSeleccionado;

  final bool loadingTarjetas;
  final bool loadingUsuarios;
  final Function(Tarjeta?) onTarjetaChanged;
  final Function(User?) onCobradorChanged;
  final VoidCallback onFiltrarPorTarjeta;
  final VoidCallback onFiltrarPorUsuario;
  final VoidCallback onFiltrarPorCobrador;

  const RecargaFiltrosWidget({
    super.key,
    required this.tarjetasActivas,
    required this.tarjetaFiltroSeleccionada,
    required this.usuarios,
    required this.cobradorSeleccionado,
    required this.loadingTarjetas,
    required this.loadingUsuarios,
    required this.onTarjetaChanged,
    required this.onCobradorChanged,
    required this.onFiltrarPorTarjeta,
    required this.onFiltrarPorUsuario,
    required this.onFiltrarPorCobrador,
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
            "Filtros",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // 🎫 FILTRO POR UID (tarjeta o usuario, mismo uid)
          Row(
            children: [
              Expanded(
                child: loadingTarjetas
                    ? const LinearProgressIndicator()
                    : DropdownButtonFormField<Tarjeta>(
                        decoration: const InputDecoration(
                          labelText: "Filtrar por UID",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.credit_card),
                          isDense: true,
                        ),
                        value: tarjetaFiltroSeleccionada,
                        items: tarjetasActivas.map((t) {
                          return DropdownMenuItem(
                            value: t,
                            child: Text(t.uid),
                          );
                        }).toList(),
                        onChanged: onTarjetaChanged,
                      ),
              ),
              const SizedBox(width: 8),
              // Buscar por tarjeta
              ElevatedButton(
                onPressed: onFiltrarPorTarjeta,
                child: const Text("Tarjeta"),
              ),
              const SizedBox(width: 8),
              // Buscar por usuario con mismo uid
              ElevatedButton(
                onPressed: onFiltrarPorUsuario,
                child: const Text("Usuario"),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // 👨‍💼 FILTRO POR COBRADOR
          // TODO: Cambiar 'usuarios' por 'cobradores' cuando exista el endpoint
          Row(
            children: [
              Expanded(
                child: loadingUsuarios
                    ? const LinearProgressIndicator()
                    : DropdownButtonFormField<User>(
                        decoration: const InputDecoration(
                          labelText: "Filtrar por Cobrador",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                          isDense: true,
                        ),
                        value: cobradorSeleccionado,
                        items: usuarios.map((u) {
                          return DropdownMenuItem(
                            value: u,
                            child: Text(u.nombre),
                          );
                        }).toList(),
                        onChanged: onCobradorChanged,
                      ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: onFiltrarPorCobrador,
                child: const Text("Buscar"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}