import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'screens/perfil_page.dart';
import 'screens/registrar_alumno_page.dart';
import 'screens/listar_alumnos_page.dart';
import 'screens/faq_page.dart';

void main() {
  runApp(const EscuelaApp());
}

class EscuelaApp extends StatelessWidget {
  const EscuelaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EscuelaApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/perfil': (context) => const PerfilPage(),
        '/registrar': (context) => const RegistrarAlumnoPage(),
        '/alumnos': (context) => const ListarAlumnosPage(),
        '/faq': (context) => const FaqPage(),
      },
    );
  }
}