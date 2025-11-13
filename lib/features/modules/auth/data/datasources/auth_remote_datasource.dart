import 'package:injectable/injectable.dart';
import 'package:person_finances/core/failures.dart';
import 'package:person_finances/features/modules/auth/domain/contracts/Iauth_datasource.dart';
import 'package:person_finances/features/modules/auth/domain/entities/user.dart'
    as app;
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton(as: IAuthRemoteDataSource)
class AuthRemoteDataSource implements IAuthRemoteDataSource {
  final SupabaseClient _supabase;
  AuthRemoteDataSource(this._supabase);

  @override
  Future<app.User> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final authResponse = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': name},
      );

      if (authResponse.user == null) {
        throw Exception('Usuário não foi criado.');
      }

      return app.User(
        id: authResponse.user!.id,
        email: authResponse.user!.email!,
        name: authResponse.user!.userMetadata?['full_name'],
      );
    } on AuthApiException catch (e) {
      throw ServerFailure(message: e.message);
    }
  }

  @override
  Future<app.User> login({
    required String email,
    required String password,
  }) async {
    try {
      final authResponse = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (authResponse.user == null) {
        throw Exception('Usuário não encontrado.');
      }

      return app.User(
        id: authResponse.user!.id,
        email: authResponse.user!.email!,
        name: authResponse.user!.userMetadata?['full_name'],
      );
    } on AuthApiException catch (e) {
      throw ServerFailure(message: e.message);
    }
  }
}
