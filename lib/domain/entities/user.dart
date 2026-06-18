/// Entidade de domínio do usuário autenticado.
class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String image;

  /// Token de acesso retornado pelo `POST /auth/login`.
  final String token;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.image,
    required this.token,
  });

  /// Nome completo exibido na tela principal.
  String get fullName {
    final full = '$firstName $lastName'.trim();
    return full.isEmpty ? username : full;
  }
}
