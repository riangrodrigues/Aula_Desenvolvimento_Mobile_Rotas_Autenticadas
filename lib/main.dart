// lib/main.dart
import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rotas com Autenticação',
      debugShowCheckedModeBanner: false,
      // A rota inicial da nossa aplicação.
      initialRoute: '/',
      // onGenerateRoute é chamado sempre que uma rota nomeada é requisitada.
      // É o lugar perfeito para colocar nossa lógica de proteção!
      onGenerateRoute: (settings) {
        // Lista das nossas rotas privadas.
        final List<String> rotasPrivadas = ['/home', '/profile'];

        // Verificamos se a rota que o usuário quer acessar é privada E se ele NÃO está autenticado.
        if (rotasPrivadas.contains(settings.name) &&
            !AuthService.isAuthenticated) {
          // Se for o caso, redirecionamos para a tela de login.
          return MaterialPageRoute(builder: (_) => const LoginScreen());
        }

        // Se a rota não for privada ou se o usuário estiver autenticado,
        // construímos a rota normalmente.
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/home':
            return MaterialPageRoute(builder: (_) => const HomeScreen());
          case '/profile':
            // Passamos os argumentos para a tela de perfil.
            return MaterialPageRoute(
              builder: (_) => const ProfileScreen(),
              settings: settings, // Importante para repassar os argumentos!
            );
          default:
            // Rota para caso de erro.
            return MaterialPageRoute(builder: (_) => const LoginScreen());
        }
      },
    );
  }
}
