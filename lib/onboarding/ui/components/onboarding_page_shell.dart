import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/feedback/icon_circle_badge.dart';

class OnboardingPageShell extends StatelessWidget {
  const OnboardingPageShell({
    required this.hero,
    required this.title,
    required this.subtitle,
    required this.actions,
    this.footer,
    super.key,
  });

  final Widget hero;
  final String title;
  final String subtitle;
  final List<Widget> actions;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            children: [
              const Spacer(flex: 2),
              hero,
              const SizedBox(height: 32),
              Text(
                title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const Spacer(flex: 3),
              ...actions,
              if (footer != null) ...[const SizedBox(height: 12), footer!],
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingHeroBadge extends StatelessWidget {
  const OnboardingHeroBadge({
    required this.backgroundColor,
    required this.child,
    super.key,
  });

  final Color backgroundColor;
  final Widget child;

  @override
  Widget build(BuildContext context) => IconCircleBadge(
    size: 120,
    backgroundColor: backgroundColor,
    child: child,
  );
}
