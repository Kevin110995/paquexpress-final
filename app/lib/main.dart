import 'package:flutter/material.dart';
// Importamos las dependencias de nuestra nueva estructura
import 'services/api_service.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PaquexpressApp());
}

class PaquexpressApp extends StatelessWidget {
  const PaquexpressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Paquexpress Agentes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      // El punto de entrada es la pantalla de verificación de sesión
      home: const CheckAuthScreen(),
    );
  }
}

// Pantalla pequeña local para decidir a dónde ir (Login o Home)
class CheckAuthScreen extends StatefulWidget {
  const CheckAuthScreen({super.key});
  @override
  State<CheckAuthScreen> createState() => _CheckAuthScreenState();
}

class _CheckAuthScreenState extends State<CheckAuthScreen> {
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  _checkLogin() async {
    // Pequeña pausa estética
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Usamos el servicio para ver si hay token guardado
    String? token = await _apiService.getToken();
    
    if (mounted) {
      if (token != null) {
        // Si hay token, vamos directo al Home
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
      } else {
        // Si no, al Login
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}