import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../services/services_admin/usuario_service.dart';
import '../../../models/models_admin/usuario_model.dart';
import '../../../widgets/witgets_admin/witgets_usuarios/usuario_buscador_widget.dart';
import '../../../widgets/witgets_admin/witgets_usuarios/usuario_list_item.dart';
import 'usuario_form_screen.dart';

class UsuariosScreen extends StatefulWidget {
  const UsuariosScreen({super.key});

  @override
  State<UsuariosScreen> createState() => _UsuariosScreenState();
}

class _UsuariosScreenState extends State<UsuariosScreen> {
  List<User> usuarios = [];
  List<User> usuariosFiltrados = [];
  bool loading = true;
  bool buscandoUsuario = false;
  bool modosBusqueda = false;

  @override
  void initState() {
    super.initState();
    cargarUsuarios();
  }

  Future<void> cargarUsuarios() async {
    setState(() => loading = true);

    try {
      final data = await UsuarioService.listarUsuarios();
      setState(() {
        usuarios = data;
        usuariosFiltrados = data;
      });
    } catch (e) {
      print("Error: $e");
    }

    setState(() => loading = false);
  }

  Future<void> eliminar(String id) async {
    await UsuarioService.eliminarUsuario(id);
    cargarUsuarios();
  }

  void abrirFormulario([User? usuario]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UsuarioFormScreen(usuario: usuario),
      ),
    );
    cargarUsuarios();
  }

  // 🔍 BUSCAR USUARIO
  Future<void> buscarUsuario(Map<String, dynamic> datos) async {
    setState(() => buscandoUsuario = true);

    try {
      final resultado = await UsuarioService.buscarUsuario(
        datos["ci"],
        datos["correo"],
      );

      if (resultado != null) {
        setState(() {
          usuariosFiltrados = [User.fromJson(resultado)];
          modosBusqueda = true;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Usuario no encontrado: $e")),
      );
    }

    setState(() => buscandoUsuario = false);
  }

  // 🔄 REINICIAR LISTA
  void reiniciarLista() {
    setState(() {
      usuariosFiltrados = usuarios;
      modosBusqueda = false;
    });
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
          "Usuarios",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      // ➕ BOTÓN CREAR
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => abrirFormulario(),
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: Column(
        children: [
          const SizedBox(height: 12),

          // 🔍 BUSCADOR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: UsuarioBuscadorWidget(
              usuarios: usuarios,
              onUsuarioEncontrado: buscarUsuario,
              onReiniciar: reiniciarLista,
              buscando: buscandoUsuario,
            ),
          ),

          const SizedBox(height: 8),

          // 📊 INDICADOR MODO BÚSQUEDA
          if (modosBusqueda)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
              color: Colors.blue[50],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search, size: 16, color: Colors.blue[700]),
                  const SizedBox(width: 5),
                  Text(
                    "Mostrando resultado de búsqueda",
                    style: TextStyle(color: Colors.blue[700], fontSize: 13),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 8),

          // 📋 LISTA DE USUARIOS
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : usuariosFiltrados.isEmpty
                    ? const Center(child: Text("No hay usuarios"))
                    : ListView.builder(
                        itemCount: usuariosFiltrados.length,
                        itemBuilder: (_, i) {
                          final u = usuariosFiltrados[i];
                          return UsuarioListItem(
                            usuario: u,
                            onEditar: () => abrirFormulario(u),
                            onEliminar: () => eliminar(u.id),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}