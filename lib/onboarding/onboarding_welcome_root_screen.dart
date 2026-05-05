import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/app/app_routes.dart';
import 'package:flutter_interop_fhir/onboarding/ui/onboarding_welcome_screen.dart';

class OnboardingWelcomeRootScreen extends StatelessWidget {
  const OnboardingWelcomeRootScreen({super.key});

  @override
  Widget build(BuildContext context) => OnboardingWelcomeScreen(
    onContinue: () => context.push(AppRoutes.onboardingAccess),
  );
}
