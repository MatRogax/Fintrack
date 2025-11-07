import 'package:dartz/dartz.dart';
import 'package:person_finances/core/failures.dart';
import 'package:person_finances/features/modules/auth/domain/entities/user.dart';

abstract class IAuthRepository {
  Future<Either<Failure, User>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });
}
