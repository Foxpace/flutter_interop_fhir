import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/app/app_routes.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_bloc.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_bloc.dart';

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

    if (state.isOnboarded) {
      syncHealthWorkspace(context, initialIfNeeded: true);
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
    if (onboardingBloc.state.isOnboarded) {
      syncHealthWorkspace(context, initialIfNeeded: false);
    }
  }

  void syncHealthWorkspace(
    BuildContext context, {
    required bool initialIfNeeded,
  }) {
    final healthBloc = context.read<HealthBloc>();
    if (initialIfNeeded && healthBloc.state is HealthStateInitial) {
      healthBloc.initialLoad();
      return;
    }

    healthBloc.refresh();
  }
}
