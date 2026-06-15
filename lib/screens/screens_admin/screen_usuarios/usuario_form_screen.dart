import 'package:flutter/material.dart';
import '../../../config/theme.dart';
import '../../../services/services_admin/usuario_service.dart';
import '../../../models/models_admin/usuario_model.dart';

class UsuarioFormScreen extends StatefulWidget {
  final User? usuario;

  const UsuarioFormScreen({super.key, this.usuario});

  @override
  State<UsuarioFormScreen> createState() => _UsuarioFormScreenState();
}

class _UsuarioFormScreenState extends State<UsuarioFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // 📝 CONTROLLERS
  final TextEditingController nombreCtrl = TextEditingController();
  final TextEditingController ciCtrl = TextEditingController();
  final TextEditingController telefonoCtrl = TextEditingController();
  final TextEditingController correoCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  String rol = "cliente";
  String tipoCliente = "normal";
  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();
    final u = widget.usuario;

    if (u != null) {
      nombreCtrl.text = u.nombre;
      ciCtrl.text = u.ci;
      telefonoCtrl.text = u.telefono;
      correoCtrl.text = u.correo;
      rol = u.roles;
      tipoCliente = u.perfil["tipo_cliente"] ?? "normal";
    } else {
      rol = "cliente";
    }
  }

  @override
  void dispose() {
    nombreCtrl.dispose();
    ciCtrl.dispose();
    telefonoCtrl.dispose();
    correoCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> guardar() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final user = User(
        id: widget.usuario?.id ?? "",
        nombre: nombreCtrl.text.trim(),
        ci: ciCtrl.text.trim(),
        correo: correoCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
        telefono: telefonoCtrl.text.trim(),
        roles: rol,
        estado: "activo",
        perfil: rol == "cliente" ? {"tipo_cliente": tipoCliente} : {},
      );

      bool ok;

      if (widget.usuario == null) {
        ok = await UsuarioService.crearUsuario(user);
      } else {
        ok = await UsuarioService.actualizarUsuario(widget.usuario!.id, user);
      }

      if (ok && mounted) Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  // 🔘 BOTÓN DE ROL SELECCIONABLE
  Widget _RolButton(String rolItem, String label) {
    final isSelected = rol == rolItem;
    return GestureDetector(
      onTap: () => setState(() => rol = rolItem),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // 🔘 BOTÓN DE TIPO CLIENTE SELECCIONABLE
  Widget _TipoClienteButton(String tipo, String label) {
    final isSelected = tipoCliente == tipo;
    return GestureDetector(
      onTap: () => setState(() => tipoCliente = tipo),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // 📝 CAMPO DE TEXTO REUTILIZABLE
  Widget _Campo({
    required TextEditingController controller,
    required String label,
    bool obscure = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    Widget? suffixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: TextStyle(color: Colors.grey[400]),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.usuario != null;
    final esCliente = rol == "cliente";

    return Scaffold(
      backgroundColor: AppColors.background,

      // 🔝 APPBAR
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: Text(
          esEdicion ? "Editar Usuario" : "Crear Usuario",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // 📝 CAMPOS PRINCIPALES
              _Campo(
                controller: nombreCtrl,
                label: "Nombre",
                validator: (v) => v == null || v.isEmpty ? "Requerido" : null,
              ),
              _Campo(
                controller: correoCtrl,
                label: "Correo",
                keyboardType: TextInputType.emailAddress,
                validator: (v) => v == null || v.isEmpty ? "Requerido" : null,
              ),
              _Campo(
                controller: ciCtrl,
                label: "Cédula de Identidad",
                validator: (v) => v == null || v.isEmpty ? "Requerido" : null,
              ),
              _Campo(
                controller: telefonoCtrl,
                label: "Teléfono",
                keyboardType: TextInputType.phone,
              ),

              // 🔒 PASSWORD (solo creación)
              if (!esEdicion)
                _Campo(
                  controller: passwordCtrl,
                  label: "Contraseña",
                  obscure: obscurePassword,
                  validator: (v) =>
                      v == null || v.length < 4 ? "Mínimo 4 caracteres" : null,
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() => obscurePassword = !obscurePassword);
                    },
                  ),
                ),

              const SizedBox(height: 6),

              // 🎭 ROL
              const Text(
                "Rol",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: [
                  _RolButton("cliente", "Cliente"),
                  _RolButton("admin", "Administrador"),
                  _RolButton("chofer", "Chofer"),
                ],
              ),

              // 🎯 TIPO CLIENTE (solo si rol es cliente)
              if (esCliente) ...[
                const SizedBox(height: 20),
                const Text(
                  "Tipo de Cliente",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  children: [
                    _TipoClienteButton("normal", "Normal"),
                    _TipoClienteButton("vip", "VIP"),
                    _TipoClienteButton("empresa", "Empresa"),
                  ],
                ),
              ],

              const SizedBox(height: 30),

              // 🔘 BOTONES CANCELAR Y GUARDAR
              Row(
                children: [
                  // ❌ CANCELAR
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Cancelar",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // ✅ GUARDAR
                  Expanded(
                    child: ElevatedButton(
                      onPressed: guardar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        esEdicion ? "Guardar" : "Crear Usuario",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}