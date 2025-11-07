import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:person_finances/core/failures.dart';
import 'package:person_finances/features/modules/auth/domain/entities/user.dart';
import 'package:person_finances/features/modules/auth/domain/usecases/regiter_usecase.dart';

@injectable
class RegisterController {
  final RegisterUseCase _registerUseCase;

  RegisterController(this._registerUseCase);

  final registrationResult = ValueNotifier<Either<Failure, User>?>(
    null,
  );
  final isLoading = ValueNotifier<bool>(false);

  Future<void> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    final params = RegisterParams(
      name: name,
      email: email,
      password: password,
    );
    final result = await _registerUseCase(params);

    registrationResult.value = result;
    isLoading.value = false;
  }
}
