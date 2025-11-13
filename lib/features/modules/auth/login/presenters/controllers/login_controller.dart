import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:person_finances/core/failures.dart';
import 'package:person_finances/features/modules/auth/domain/entities/user.dart';
import 'package:person_finances/features/modules/auth/domain/usecases/login_usecase.dart';

@injectable
class LoginController {
  final LoginUseCase _loginUseCase;

  LoginController(this._loginUseCase);

  final loginResult = ValueNotifier<Either<Failure, User>?>(null);
  final isLoading = ValueNotifier<bool>(false);

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    isLoading.value = true;
    final params = LoginParams(email: email, password: password);
    final result = await _loginUseCase(params);

    loginResult.value = result;
    isLoading.value = false;
  }
}
