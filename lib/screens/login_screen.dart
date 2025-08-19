// lib/login_screen.dart
import 'package:flutter/material.dart';
import '../auth_service.dart'; // Importamos nosso serviço de autenticação

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Entrar'),
          onPressed: () {
            // 1. Chama o método de login do nosso serviço
            AuthService.login();
            
            // 2. Navega para a tela home, substituindo a tela de login na pilha
            Navigator.pushReplacementNamed(context, '/home');
          },
        ),
      ),
    );
  }
}
