// lib/providers/auth_provider.dart
import 'package:flutter/foundation.dart';
import '../core/models/models.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  AuthStatus _status = AuthStatus.initial;
  FloreUser? _currentUser;
  String? _errorMessage;

  AuthStatus get status       => _status;
  FloreUser? get currentUser  => _currentUser;
  String?    get errorMessage => _errorMessage;
  bool       get isLoggedIn   => _currentUser != null;

  // Simula login — substitua pela chamada real à API Spring Boot
  Future<bool> login(String email, String password) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800)); // simula latência

    // Validação mock — igual ao que estava mocado no Kotlin
    if (email == 'joao@email.com' && password == '123456') {
      _currentUser = FloreUser(
        id: 'usr_001',
        nome: 'Joao Lucas',
        email: email,
      );
      _status = AuthStatus.authenticated;
      notifyListeners();
      return true;
    }

    _errorMessage = 'E-mail ou senha incorretos';
    _status = AuthStatus.error;
    notifyListeners();
    return false;
  }

  // Simula cadastro
  Future<bool> register({
    required String nome,
    required String email,
    required String password,
    String? fotoPath,
  }) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1000));

    _currentUser = FloreUser(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      nome: nome,
      email: email,
      fotoPath: fotoPath,
    );
    _status = AuthStatus.authenticated;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    if (_status == AuthStatus.error) {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }
}