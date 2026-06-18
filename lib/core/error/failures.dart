abstract class Failure {
  final String message;

  Failure({required this.message});
}

class ServerFailure extends Failure {
  final int? statusCode;

  ServerFailure({
    required super.message,
    this.statusCode,
  });
}

class NetworkFailure extends Failure {
  NetworkFailure({required super.message});
}

class CacheFailure extends Failure {
  CacheFailure({required super.message});
}

class ParsingFailure extends Failure {
  ParsingFailure({required super.message});
}

class AuthFailure extends Failure {
  final int? statusCode;

  AuthFailure({required super.message, this.statusCode});
}
