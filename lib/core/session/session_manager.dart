import 'package:mobile_arquitetura_01/domain/entities/user.dart';

/// Guarda a sessão do usuário autenticado em memória.
///
/// É a camada de "sessão", separada do serviço de rede e da UI: a tela
/// pergunta a ela quem está logado e se há acesso liberado.
class SessionManager {
  User? _currentUser;

  /// Usuário atualmente autenticado, ou `null` se não há sessão.
  User? get currentUser => _currentUser;

  /// Token da sessão atual.
  String? get token => _currentUser?.token;

  /// Indica se existe um usuário autenticado (usado para bloquear acesso).
  bool get isAuthenticated => _currentUser != null;

  /// Salva a sessão após um login bem-sucedido.
  void saveSession(User user) {
    _currentUser = user;
  }

  /// Encerra a sessão (logout).
  void clearSession() {
    _currentUser = null;
  }
}
