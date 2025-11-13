import 'package:person_finances/features/modules/auth/domain/entities/user.dart';

abstract class IAuthRemoteDataSource {
  Future<User> register({
    required String name,
    required String email,
    required String password,
  });

  Future<User> login({
    required String email,
    required String password,
  });
}
