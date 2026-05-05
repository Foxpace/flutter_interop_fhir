import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/main_app.dart';
import 'package:flutter_interop_fhir/di/injector.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MainApp());
}
