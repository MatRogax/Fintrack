import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:person_finances/app/core/config/setup_locator.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  await getIt.init();
}
