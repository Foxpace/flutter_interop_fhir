import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/onboarding/ui/components/onboarding_page_shell.dart';

class OnboardingAccessScreen extends StatelessWidget {
  const OnboardingAccessScreen({
    required this.isLoading,
    required this.isOnboarded,
    required this.onBack,
    required this.onContinue,
    required this.onRequestPermissions,
    required this.onOpenHealthConnect,
    super.key,
  });

  final bool isLoading;
  final bool isOnboarded;
  final VoidCallback onBack;
  final VoidCallback onContinue;
  final VoidCallback onRequestPermissions;
  final VoidCallback onOpenHealthConnect;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return OnboardingPageShell(
      hero: _OnboardingAccessHero(
        isLoading: isLoading,
        isOnboarded: isOnboarded,
        colorScheme: colorScheme,
      ),
      title: isOnboarded ? 'Access granted' : 'Health Connect access',
      subtitle: isOnboarded
          ? 'Health Connect permissions are ready.\nYou can continue to the app.'
          : 'Grant access to Health Connect\nto view and manage your health data.',
      actions: [
        _OnboardingAccessActions(
          isLoading: isLoading,
          isOnboarded: isOnboarded,
          onContinue: onContinue,
          onRequestPermissions: onRequestPermissions,
          onOpenHealthConnect: onOpenHealthConnect,
        ),
      ],
      footer: isOnboarded
          ? null
          : TextButton(
              onPressed: onBack,
              child: Text(
                'Back',
                style: TextStyle(color: colorScheme.onSurfaceVariant),
              ),
            ),
    );
  }
}

class _OnboardingAccessHero extends StatelessWidget {
  const _OnboardingAccessHero({
    required this.isLoading,
    required this.isOnboarded,
    required this.colorScheme,
  });

  final bool isLoading;
  final bool isOnboarded;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) => OnboardingHeroBadge(
    backgroundColor: isOnboarded
        ? colorScheme.primaryContainer.withValues(alpha: 0.3)
        : colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
    child: isLoading
        ? Padding(
            padding: const EdgeInsets.all(36),
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: colorScheme.primary,
            ),
          )
        : Icon(
            isOnboarded ? Icons.check_circle_rounded : Icons.shield_outlined,
            size: 56,
            color: isOnboarded
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
  );
}

class _OnboardingAccessActions extends StatelessWidget {
  const _OnboardingAccessActions({
    required this.isLoading,
    required this.isOnboarded,
    required this.onContinue,
    required this.onRequestPermissions,
    required this.onOpenHealthConnect,
  });

  final bool isLoading;
  final bool isOnboarded;
  final VoidCallback onContinue;
  final VoidCallback onRequestPermissions;
  final VoidCallback onOpenHealthConnect;

  @override
  Widget build(BuildContext context) {
    if (isOnboarded) {
      return SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: onContinue,
          child: const Text('Continue'),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: isLoading ? null : onRequestPermissions,
            child: const Text('Grant permissions'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: isLoading ? null : onOpenHealthConnect,
            child: const Text('Open Health Connect'),
          ),
        ),
      ],
    );
  }
}
