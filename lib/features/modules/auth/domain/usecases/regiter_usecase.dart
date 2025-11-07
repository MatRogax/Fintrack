import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:person_finances/core/failures.dart';
import 'package:person_finances/features/modules/auth/domain/contracts/Iauth_repository.dart';
import 'package:person_finances/features/modules/auth/domain/entities/user.dart';

@lazySingleton
class RegisterUseCase {
  final IAuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<Either<Failure, User>> call(RegisterParams params) async {
    return await _repository.register(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

class RegisterParams extends Equatable {
  final String name;
  final String email;
  final String password;

  const RegisterParams({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, password];
}
