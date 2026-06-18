import 'package:flutter/material.dart';
import 'package:mobile_arquitetura_01/core/error/failures.dart';
import 'package:mobile_arquitetura_01/core/session/session_manager.dart';
import 'package:mobile_arquitetura_01/domain/entities/user.dart';
import 'package:mobile_arquitetura_01/domain/repositories/auth_repository.dart';

/// Gerencia o estado de autenticação e a sessão do usuário.
///
/// A UI observa este provider para decidir entre a tela de login e a tela
/// principal (bloqueio de acesso sem login) e para atualizar automaticamente
/// quando o status muda.
class AuthProvider extends ChangeNotifier {
  final AuthRepository repository;
  final SessionManager sessionManager;

  AuthProvider({required this.repository, required this.sessionManager});

  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => sessionManager.isAuthenticated;
  User? get currentUser => sessionManager.currentUser;

  /// Realiza o login e salva a sessão. Retorna `true` em caso de sucesso.
  Future<bool> login({
    required String username,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final user = await repository.login(
        username: username,
        password: password,
      );
      sessionManager.saveSession(user);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = _readableMessage(e);
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Encerra a sessão atual.
  void logout() {
    sessionManager.clearSession();
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  String _readableMessage(Object error) {
    if (error is Failure) return error.message;
    return 'Não foi possível entrar. Tente novamente.';
  }
}
