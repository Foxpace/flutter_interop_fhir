import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/app/app_routes.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_bloc.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_state.dart';

class HealthAppCoordinator {
  const HealthAppCoordinator({required GoRouter router}) : _router = router;

  final GoRouter _router;

  void loadOnboarding(BuildContext context) {
    context.read<OnboardingBloc>().load();
  }

  void handleOnboardingStateChange(
    BuildContext context,
    OnboardingState state,
  ) {
    if (state.isLoading || state is OnboardingStateInit) {
      return;
    }

    final location = _router.routeInformationProvider.value.uri.path;
    if (location == AppRoutes.loading) {
      _router.go(
        state.isOnboarded
            ? AppRoutes.observations
            : AppRoutes.onboardingWelcome,
      );
      return;
    }

    if (location == AppRoutes.onboardingAccess && state.isOnboarded) {
      _router.go(AppRoutes.observations);
    }
  }

  void handleAppResumed(BuildContext context) {
    final onboardingBloc = context.read<OnboardingBloc>();
    onboardingBloc.sync();
  }
}
