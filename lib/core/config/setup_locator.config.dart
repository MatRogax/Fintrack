// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

import '../../features/modules/auth/data/datasources/auth_remote_datasource.dart'
    as _i215;
import '../../features/modules/auth/data/repositories/auth_repository_impl.dart'
    as _i30;
import '../../features/modules/auth/domain/contracts/Iauth_datasource.dart'
    as _i321;
import '../../features/modules/auth/domain/contracts/Iauth_repository.dart'
    as _i357;
import '../../features/modules/auth/domain/usecases/login_usecase.dart'
    as _i1059;
import '../../features/modules/auth/domain/usecases/regiter_usecase.dart'
    as _i124;
import '../../features/modules/auth/login/presenters/controllers/login_controller.dart'
    as _i173;
import '../../features/modules/auth/register/presenters/controllers/register_controller.dart'
    as _i906;
import 'setup_locator.dart' as _i173;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i454.SupabaseClient>(() => registerModule.supabase);
    gh.lazySingleton<_i321.IAuthRemoteDataSource>(
      () => _i215.AuthRemoteDataSource(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i357.IAuthRepository>(
      () => _i30.AuthRepositoryImpl(gh<_i321.IAuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i1059.LoginUseCase>(
      () => _i1059.LoginUseCase(gh<_i357.IAuthRepository>()),
    );
    gh.lazySingleton<_i124.RegisterUseCase>(
      () => _i124.RegisterUseCase(gh<_i357.IAuthRepository>()),
    );
    gh.factory<_i906.RegisterController>(
      () => _i906.RegisterController(gh<_i124.RegisterUseCase>()),
    );
    gh.factory<_i173.LoginController>(
      () => _i173.LoginController(gh<_i1059.LoginUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i173.RegisterModule {}
