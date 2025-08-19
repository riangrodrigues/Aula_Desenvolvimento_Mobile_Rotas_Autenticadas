// lib/auth_service.dart

// Esta classe vai simular o estado de autenticação do usuário.
class AuthService {
  // Uma variável estática para ser acessível de qualquer lugar do app.
  // Começa como 'false' (deslogado).
  static bool _isAuthenticated = false;

  // Um "getter" para que outras partes do código possam verificar o estado sem modificá-lo.
  static bool get isAuthenticated => _isAuthenticated;

  // Método para simular o login.
  static void login() {
    _isAuthenticated = true;
  }

  // Método para simular o logout.
  static void logout() {
    _isAuthenticated = false;
  }
}
