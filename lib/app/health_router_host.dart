import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/app/health_app_coordinator.dart';
import 'package:flutter_interop_fhir/app/app_routes.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_bloc.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_state.dart';
import 'package:flutter_interop_fhir/onboarding/loading_root_screen.dart';
import 'package:flutter_interop_fhir/onboarding/onboarding_access_root_screen.dart';
import 'package:flutter_interop_fhir/onboarding/onboarding_welcome_root_screen.dart';
import 'package:flutter_interop_fhir/workspace/home_shell_root_screen.dart';
import 'package:flutter_interop_fhir/workspace/observations/observations_root_screen.dart';
import 'package:flutter_interop_fhir/workspace/patient/patient_root_screen.dart';
import 'package:flutter_interop_fhir/workspace/patient/ui/screens/patient_qr_code_screen.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';
import 'package:flutter_interop_fhir/app/ui/theme/app_theme.dart';

GoRouter _buildHealthRouter() => GoRouter(
  initialLocation: AppRoutes.loading,
  routes: [
    GoRoute(
      path: AppRoutes.loading,
      builder: (context, state) => const PreparingWorkspaceRootScreen(),
    ),
    GoRoute(
      path: AppRoutes.onboardingWelcome,
      builder: (context, state) => const OnboardingWelcomeRootScreen(),
    ),
    GoRoute(
      path: AppRoutes.onboardingAccess,
      builder: (context, state) => const OnboardingAccessRootScreen(),
    ),
    GoRoute(
      path: AppRoutes.qrCode,
      builder: (context, state) {
        final profile = state.extra as LocalPatientProfile?;
        return PatientQrCodeScreen(
          patientId: profile?.id ?? 'unknown',
          displayName: profile?.displayNameText ?? 'Patient',
        );
      },
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          HomeShellRootScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.observations,
              builder: (context, state) => const ObservationsRootScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.patient,
              builder: (context, state) => const PatientRootScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class HealthRouterHost extends StatefulWidget {
  const HealthRouterHost({super.key});

  @override
  State<HealthRouterHost> createState() => _HealthRouterHostState();
}

class _HealthRouterHostState extends State<HealthRouterHost>
    with WidgetsBindingObserver {
  late final _router = _buildHealthRouter();
  late final _coordinator = HealthAppCoordinator(router: _router);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      _coordinator.loadOnboarding(context);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      BlocListener<OnboardingBloc, OnboardingState>(
        listenWhen: (previous, current) => previous != current,
        listener: _coordinator.handleOnboardingStateChange,
        child: MaterialApp.router(
          title: 'Health Snapshot',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(),
          routerConfig: _router,
        ),
      );

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      _coordinator.handleAppResumed(context);
    }
  }
}
