import 'package:mobile_arquitetura_01/domain/entities/user.dart';

abstract class AuthRepository {
  Future<User> login({required String username, required String password});
}
