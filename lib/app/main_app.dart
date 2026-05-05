import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/app/health_router_host.dart';
import 'package:flutter_interop_fhir/di/injector.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_bloc.dart';
import 'package:flutter_interop_fhir/workspace/workspace_bloc.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<HealthBloc>(create: (_) => getIt<HealthBloc>()),
      BlocProvider<OnboardingBloc>(create: (_) => getIt<OnboardingBloc>()),
    ],
    child: const HealthRouterHost(),
  );
}
