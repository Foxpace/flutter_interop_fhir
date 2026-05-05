import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/onboarding/ui/components/onboarding_page_shell.dart';

class OnboardingWelcomeScreen extends StatelessWidget {
  const OnboardingWelcomeScreen({required this.onContinue, super.key});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return OnboardingPageShell(
      hero: OnboardingHeroBadge(
        backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.3),
        child: Icon(
          Icons.local_hospital_rounded,
          size: 56,
          color: colorScheme.primary,
        ),
      ),
      title: 'Health Snapshot',
      subtitle: 'View and manage your health records\nin one secure place.',
      actions: [
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: onContinue,
            child: const Text('Get started'),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
