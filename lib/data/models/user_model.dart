import 'package:mobile_arquitetura_01/domain/entities/user.dart';

/// Modelo do usuário, mapeado a partir da resposta de `POST /auth/login`.
///
/// O DummyJSON retorna o token em `accessToken` nas versões recentes e em
/// `token` nas antigas — ambos são tratados aqui.
class UserModel extends User {
  UserModel({
    required super.id,
    required super.username,
    required super.email,
    required super.firstName,
    required super.lastName,
    required super.image,
    required super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      image: json['image'] as String? ?? '',
      token: (json['accessToken'] ?? json['token'] ?? '') as String,
    );
  }
}
