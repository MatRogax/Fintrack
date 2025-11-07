import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:person_finances/core/config/setup_locator.config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  await getIt.init();
}

@module
abstract class RegisterModule {
  @lazySingleton
  SupabaseClient get supabase => Supabase.instance.client;
}
