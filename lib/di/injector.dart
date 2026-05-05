import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_interop_fhir/di/injector.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  asExtension: true,
  preferRelativeImports: false,
)
Future<void> configureDependencies() async {
  getIt.init();
}
