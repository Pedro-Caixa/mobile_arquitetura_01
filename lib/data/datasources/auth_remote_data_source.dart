import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mobile_arquitetura_01/core/constants/api_constants.dart';
import 'package:mobile_arquitetura_01/core/error/exceptions.dart';
import 'package:mobile_arquitetura_01/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String username, required String password});
}

/// Implementação do login via `POST /auth/login` do DummyJSON.
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    final url = Uri.parse(ApiConstants.baseUrl + ApiConstants.loginEndpoint);

    try {
      final response = await client
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'username': username,
              'password': password,
              'expiresInMins': 60,
            }),
          )
          .timeout(ApiConstants.timeout);

      final Map<String, dynamic> body =
          json.decode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return UserModel.fromJson(body);
      } else {
        // O DummyJSON devolve { "message": "Invalid credentials" } em erro.
        throw AuthException(
          message: body['message'] as String? ?? 'Falha na autenticação',
          statusCode: response.statusCode,
        );
      }
    } on AuthException {
      rethrow;
    } catch (e) {
      throw NetworkException(message: 'Erro de rede: ${e.toString()}');
    }
  }
}
