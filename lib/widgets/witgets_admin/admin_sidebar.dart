import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../services/storage_service.dart';
import '../../screens/screens_admin/screen_usuarios/usuarios_screen.dart';
import '../../screens/screens_admin/screen_tarjetas/tarjetas_screen.dart';
import '../../screens/screens_admin/screen_recargas/recargas_screen.dart';
import '../../screens/login_screen.dart';

class AdminSidebar extends StatefulWidget {
  final BuildContext parentContext;

  const AdminSidebar({super.key, required this.parentContext});

  @override
  State<AdminSidebar> createState() => _AdminSidebarState();
}

class _AdminSidebarState extends State<AdminSidebar> {
  // 🔽 CONTROLA SI EL DESPLEGABLE ESTÁ ABIERTO
  bool _organizacionesExpanded = false;

  void _navegar(Widget screen) {
    Navigator.push(
      widget.parentContext,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  void _cerrarSesion() async {
    await StorageService.logout();
    if (widget.parentContext.mounted) {
      Navigator.pushReplacement(
        widget.parentContext,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      child: Column(
        children: [
          // 👤 HEADER
          Container(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 20),
            color: AppColors.primaryDark,
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 28,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Admin",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "admin@example.com",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 📋 ITEMS DEL MENÚ
          _SidebarItem(
            icon: Icons.people,
            label: "Usuarios",
            onTap: () => _navegar(const UsuariosScreen()),
          ),
          _SidebarItem(
            icon: Icons.credit_card,
            label: "Tarjetas",
            onTap: () => _navegar(const TarjetasScreen()),
          ),
          _SidebarItem(
            icon: Icons.refresh,
            label: "Recargas",
            onTap: () => _navegar(const RecargasScreen()),
          ),

          // 🔽 ITEM DESPLEGABLE - ORGANIZACIONES
          // TODO: Cambiar nombre "Organizaciones" cuando se defina
          _SidebarItemExpansion(
            icon: Icons.business,
            label: "Organizaciones",
            expanded: _organizacionesExpanded,
            onTap: () {
              setState(() {
                _organizacionesExpanded = !_organizacionesExpanded;
              });
            },
            children: [
              // TODO: Navegar a screen Líneas cuando exista el endpoint
              _SidebarSubItem(
                label: "Líneas",
                onTap: () {
                  ScaffoldMessenger.of(widget.parentContext).showSnackBar(
                    const SnackBar(content: Text("Próximamente: Líneas")),
                  );
                },
              ),
              // TODO: Navegar a screen Micros cuando exista el endpoint
              _SidebarSubItem(
                label: "Micros",
                onTap: () {
                  ScaffoldMessenger.of(widget.parentContext).showSnackBar(
                    const SnackBar(content: Text("Próximamente: Micros")),
                  );
                },
              ),
              // TODO: Navegar a screen Operadores cuando exista el endpoint
              _SidebarSubItem(
                label: "Operadores",
                onTap: () {
                  ScaffoldMessenger.of(widget.parentContext).showSnackBar(
                    const SnackBar(content: Text("Próximamente: Operadores")),
                  );
                },
              ),
            ],
          ),

          const Spacer(),

          // 🚪 CERRAR SESIÓN
          _SidebarItem(
            icon: Icons.logout,
            label: "Salir",
            onTap: _cerrarSesion,
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// 📋 ITEM NORMAL DEL SIDEBAR
class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}

// 🔽 ITEM DESPLEGABLE DEL SIDEBAR
class _SidebarItemExpansion extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool expanded;
  final VoidCallback onTap;
  final List<Widget> children;

  const _SidebarItemExpansion({
    required this.icon,
    required this.label,
    required this.expanded,
    required this.onTap,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.white),
          title: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: Icon(
            expanded ? Icons.expand_less : Icons.expand_more,
            color: Colors.white,
          ),
          onTap: onTap,
        ),

        // 📋 SUBITEMS (se muestran si está expandido)
        if (expanded)
          Container(
            color: AppColors.primaryDark.withOpacity(0.3),
            child: Column(children: children),
          ),
      ],
    );
  }
}

// 📌 SUBITEM DEL DESPLEGABLE
class _SidebarSubItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _SidebarSubItem({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 56),
      title: Text(
        label,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 14,
        ),
      ),
      leading: const Icon(
        Icons.arrow_right,
        color: Colors.white54,
        size: 20,
      ),
      onTap: onTap,
    );
  }
}