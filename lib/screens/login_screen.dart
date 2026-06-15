import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';
import '../services/push_service.dart';
import '../widgets/rol_selector_dialog.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'screens_admin/home_screen.dart';
import 'screens_user/cliente_dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool loading = false;
  bool obscurePassword = true;

  // 🔀 NAVEGAR SEGÚN ROL
  void _navegarPorRol(String rol) {
    if (!mounted) return;

    if (rol == "administrador" || rol == "admin") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else if (rol == "cliente") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ClienteDashboardScreen()),
      );
    } else {
      // TODO: Crear screens para cajero, chofer, operador
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Pantalla para '$rol' próximamente")),
      );
    }
  }

  Future<void> login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final response = await AuthService.login(email, password);

      if (response != null && response["ok"] == true) {
        final token = response["access_token"];
        Map<String, dynamic> usuario =
            Map<String, dynamic>.from(response["usuario"]);

        // 🔍 Soporta tanto "rol" como "roles"
        final dynamic rolData = usuario["roles"] ?? usuario["rol"];

        if (rolData is List && rolData.isNotEmpty) {
          usuario["rol"] = rolData.first.toString();
        } else {
          usuario["rol"] = rolData.toString();
        }

        // 4. GUARDAR SESIÓN
        print("LOGIN OK");

        await StorageService.saveToken(token, usuario);

        // 🔔 Enviar token Firebase
        print("SESION GUARDADA");

        String? firebaseToken = await FirebaseMessaging.instance.getToken();

        print("TOKEN FCM: $firebaseToken");

        if (firebaseToken != null) {
          await PushService.sendToken(
            firebaseToken,
            userId: usuario["id"].toString(),
          );
        }

        print("ANTES DE NAVEGAR");

        // 5. VERIFICAR ROL Y REDIRIGIR
        List<String> roles = [];
        if (rolData is List) {
          roles = rolData.map((r) => r.toString()).toList();
        } else {
          roles = [rolData.toString()];
        }

        if (mounted) {
          if (roles.length > 1) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => RolSelectorDialog(
                roles: roles,
                onRolSeleccionado: _navegarPorRol,
              ),
            );
          } else {
            _navegarPorRol(roles.first);
          }
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Credenciales incorrectas")),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Error de conexión: $e")),
        );
        //print("$e");
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  // 📝 FORMULARIO (compartido entre móvil y desktop)
  Widget _formulario() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Iniciar Sesión",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),

        const SizedBox(height: 8),

        // 📧 EMAIL
        CustomTextField(
          controller: emailController,
          label: "Correo Electrónico",
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),

        const SizedBox(height: 16),

        // 🔒 PASSWORD
        CustomTextField(
          controller: passwordController,
          label: "Contraseña",
          icon: Icons.lock_outline,
          obscureText: obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: AppColors.textLight,
            ),
            onPressed: () {
              setState(() => obscurePassword = !obscurePassword);
            },
          ),
        ),

        const SizedBox(height: 24),

        // 🔘 BOTÓN INGRESAR
        CustomButton(
          text: "Ingresar",
          onPressed: login,
          loading: loading,
        ),

        const SizedBox(height: 16),

        // 🔗 OLVIDASTE CONTRASEÑA
        Center(
          child: TextButton(
            onPressed: () {
              // TODO: Implementar recuperación de contraseña
            },
            child: const Text(
              "¿Olvidaste tu contraseña?",
              style: AppTextStyles.link,
            ),
          ),
        ),
      ],
    );
  }

  // 🎨 PANEL IZQUIERDO (solo desktop/tablet)
  Widget _panelIzquierdo() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🚌 ÍCONO BUS
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white24,
            child: Icon(
              Icons.directions_bus,
              size: 55,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 24),

          Text(
            "Bienvenido",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 8),

          Text(
            "Inicia sesión en tu cuenta",
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // 📱 LAYOUT MÓVIL (el que ya teníamos)
  Widget _layoutMovil() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // 🎨 HEADER NARANJA
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 50),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white24,
                  child: Icon(
                    Icons.directions_bus,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 16),
                Text("Bienvenido", style: AppTextStyles.title),
                SizedBox(height: 8),
                Text(
                  "Inicia sesión en tu cuenta",
                  style: AppTextStyles.subtitle,
                ),
              ],
            ),
          ),

          // 📝 FORMULARIO
          Padding(
            padding: const EdgeInsets.all(30),
            child: _formulario(),
          ),
        ],
      ),
    );
  }

  // 🖥️ LAYOUT DESKTOP/TABLET (dos columnas)
  Widget _layoutDesktop() {
    return Row(
      children: [
        // 🎨 PANEL IZQUIERDO NARANJA
        Expanded(
          flex: 4,
          child: _panelIzquierdo(),
        ),

        // 📝 PANEL DERECHO FORMULARIO
        Expanded(
          flex: 6,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 60,
                vertical: 40,
              ),
              child: ConstrainedBox(
                // Limita el ancho del formulario en pantallas muy grandes
                constraints: const BoxConstraints(maxWidth: 450),
                child: _formulario(),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        // 📐 RESPONSIVE: LayoutBuilder decide qué layout usar
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              return _layoutDesktop(); // 🖥️ Desktop y Tablet
            } else {
              return _layoutMovil(); // 📱 Móvil
            }
          },
        ),
      ),
    );
  }
}