import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

import 'package:flutter_interop_fhir/workspace/repo/android_health_connect_jni.dart';
import 'package:flutter_interop_fhir/workspace/repo/health_connect_repository.dart';

@module
abstract class AppModule {
  @lazySingleton
  Logger get logger => Logger();

  @lazySingleton
  HealthConnectRepository get healthConnectRepository =>
      createHealthConnectRepository();
}
