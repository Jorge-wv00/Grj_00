import 'package:flutter/material.dart';
import '../../../models/models_admin/usuario_model.dart';

class UsuarioBuscadorWidget extends StatefulWidget {
  final List<User> usuarios;
  final Function(Map<String, dynamic>) onUsuarioEncontrado;
  final VoidCallback onReiniciar;
  final bool buscando;

  const UsuarioBuscadorWidget({
    super.key,
    required this.usuarios,
    required this.onUsuarioEncontrado,
    required this.onReiniciar,
    required this.buscando,
  });

  @override
  State<UsuarioBuscadorWidget> createState() =>
      _UsuarioBuscadorWidgetState();
}

class _UsuarioBuscadorWidgetState extends State<UsuarioBuscadorWidget> {
  User? usuarioSeleccionado;

  @override
  void didUpdateWidget(UsuarioBuscadorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 🔄 RESETEAR SELECCIÓN SI CAMBIA LA LISTA
    if (oldWidget.usuarios != widget.usuarios) {
      setState(() {
        usuarioSeleccionado = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.grey[100],
      child: Row(
        children: [
          // 🔽 DROPDOWN CI
          Expanded(
            flex: 2,
            child: DropdownButtonFormField<User>(
              decoration: const InputDecoration(
                labelText: "CI",
                border: OutlineInputBorder(),
                isDense: true,
              ),
              value: usuarioSeleccionado,
              items: widget.usuarios.map((u) {
                return DropdownMenuItem(
                  value: u,
                  child: Text(u.ci),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  usuarioSeleccionado = value;
                });
              },
            ),
          ),

          const SizedBox(width: 8),

          // 📧 CORREO (se rellena automáticamente)
          Expanded(
            flex: 3,
            child: TextFormField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Correo",
                border: const OutlineInputBorder(),
                isDense: true,
                // Muestra el correo del usuario seleccionado
                hintText: usuarioSeleccionado?.correo ?? "---",
              ),
              controller: TextEditingController(
                text: usuarioSeleccionado?.correo ?? "",
              ),
            ),
          ),

          const SizedBox(width: 8),

          // 🔍 BOTÓN BUSCAR
          widget.buscando
              ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  icon: const Icon(Icons.search),
                  tooltip: "Buscar",
                  onPressed: usuarioSeleccionado == null
                      ? null
                      : () {
                          widget.onUsuarioEncontrado({
                            "ci": usuarioSeleccionado!.ci,
                            "correo": usuarioSeleccionado!.correo,
                          });
                        },
                ),

          // 🔄 BOTÓN REINICIAR
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Ver todos",
            onPressed: () {
              setState(() {
                usuarioSeleccionado = null;
              });
              widget.onReiniciar();
            },
          ),
        ],
      ),
    );
  }
}