import 'package:mobile_arquitetura_01/core/error/exceptions.dart';
import 'package:mobile_arquitetura_01/core/error/failures.dart';
import 'package:mobile_arquitetura_01/data/datasources/auth_remote_data_source.dart';
import 'package:mobile_arquitetura_01/domain/entities/user.dart';
import 'package:mobile_arquitetura_01/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<User> login({
    required String username,
    required String password,
  }) async {
    try {
      return await remoteDataSource.login(
        username: username,
        password: password,
      );
    } on AuthException catch (e) {
      throw AuthFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException catch (e) {
      throw NetworkFailure(message: e.message);
    } catch (e) {
      throw ParsingFailure(message: 'Erro ao autenticar: ${e.toString()}');
    }
  }
}
