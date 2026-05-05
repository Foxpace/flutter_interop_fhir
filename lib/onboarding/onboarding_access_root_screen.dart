import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/app/app_routes.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_bloc.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_state.dart';
import 'package:flutter_interop_fhir/onboarding/ui/onboarding_access_screen.dart';

class OnboardingAccessRootScreen extends StatelessWidget {
  const OnboardingAccessRootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onboardingBloc = context.read<OnboardingBloc>();

    return BlocBuilder<OnboardingBloc, OnboardingState>(
      builder: (context, onboardingState) => OnboardingAccessScreen(
        isLoading: onboardingState.isLoading,
        isOnboarded: onboardingState.isOnboarded,
        onBack: context.pop,
        onContinue: () => context.go(AppRoutes.observations),
        onRequestPermissions: onboardingBloc.requestPermissions,
        onOpenHealthConnect: onboardingBloc.openHealthConnect,
      ),
    );
  }
}
