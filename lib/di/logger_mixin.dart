import 'package:logger/logger.dart';

import 'package:flutter_interop_fhir/di/injector.dart';

mixin LoggerMixin {
  Logger get logger => getIt<Logger>();
}
