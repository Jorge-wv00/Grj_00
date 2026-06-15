import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart' show kIsWeb; // 👈 Importante para detectar si es Web

import 'screens/login_screen.dart';
import 'screens/screens_admin/home_screen.dart';
import 'services/storage_service.dart';
//import 'services/push_service.dart';
import 'screens/screens_user/cliente_dashboard_screen.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart'; // ← generado por FlutterFire CLI

// 🔔 HANDLER EN BACKGROUND (Solo para móviles nativos)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("📩 Notificación en background: ${message.notification?.title}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔥 Cargar variables de entorno
  await dotenv.load(fileName: ".env");
  print("API URL: ${dotenv.env["API_URL"]}");

  // 🔥 Inicializar Firebase (Esto funciona tanto en Web como en Móvil gracias a firebase_options.dart)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 🛡️ CONFIGURACIÓN CONDICIONAL: Solo si NO es Web (Android/iOS)
  if (!kIsWeb) {
    // 🔔 Registrar handler de background solo en móviles
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // 🔔 Pedir permisos de notificaciones móviles
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      sound: true,
      badge: true,
    );
  } else {
    print("🌐 Corriendo en el navegador Edge/Chrome. Se omiten configuraciones push móviles.");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    checkLogin(); 
  }

  // Future<void> checkLogin() async {
  //   final token = await StorageService.getToken();

  //   if (!mounted) return;

  //   if (token != null) {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (_) => const HomeScreen()),
  //     );
  //   } else {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (_) => const LoginScreen()),
  //     );
  //   }
  // }

    Future<void> checkLogin() async {
    final token = await StorageService.getToken();

    if (!mounted) return;

    if (token != null) {
      // 🔍 Verificar rol para redirigir correctamente
      final usuario = await StorageService.getUsuario();
      final dynamic rolData = usuario?["roles"] ?? usuario?["rol"];

      List<String> roles = [];
      if (rolData is List) {
        roles = rolData.map((r) => r.toString()).toList();
      } else if (rolData != null) {
        roles = [rolData.toString()];
      }

      final String rol = roles.isNotEmpty ? roles.first : "";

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
        // ⚠️ Sin rol reconocido → ir al login
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

