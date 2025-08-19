// lib/home_screen.dart
import 'package:flutter/material.dart';
import '../auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _logout(BuildContext context) {
    AuthService.logout();
    Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página Inicial'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Ver Perfil'),
          onPressed: () {
            // Criamos o mapa de dados do usuário para enviar como parâmetro
            final Map<String, String> dadosUsuario = {
              'nome': 'Rian Rodrigues',
              'nascimento': '01/01/2000',
              'telefone': '(99) 99999-9999',
            };

            // Navegamos para a rota '/profile' e passamos o mapa como 'arguments'
            Navigator.pushNamed(context, '/profile', arguments: dadosUsuario);
          },
        ),
      ),
    );
  }
}
