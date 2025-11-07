class ServerException implements Exception {
  final String message;

  ServerException({
    this.message =
        'Ocorreu um erro no servidor. Tente novamente mais tarde.',
  });
}

class AuthException implements Exception {
  final String message;

  AuthException({required this.message});
}
