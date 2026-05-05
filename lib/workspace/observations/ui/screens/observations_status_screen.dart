import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/feedback/centered_status_view.dart';
import 'package:flutter_interop_fhir/app/ui/feedback/icon_circle_badge.dart';

class ObservationsInitialScreen extends StatelessWidget {
  const ObservationsInitialScreen({super.key});

  @override
  Widget build(BuildContext context) => const _ObservationsStatusFrame(
    leading: _ObservationsStatusIcon(icon: Icons.monitor_heart_outlined),
    title: 'Preparing',
    message: 'Setting up Health Connect data.\nRefresh after setup completes.',
  );
}

class ObservationsLoadingScreen extends StatelessWidget {
  const ObservationsLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) => const _ObservationsStatusFrame(
    leading: _ObservationsLoadingIndicator(),
    title: 'Loading',
    message: 'Refreshing observations from Health Connect.',
  );
}

class ObservationsErrorScreen extends StatelessWidget {
  const ObservationsErrorScreen({required this.errorMessage, super.key});

  final String? errorMessage;

  @override
  Widget build(BuildContext context) => _ObservationsStatusFrame(
    leading: const _ObservationsStatusIcon(icon: Icons.error_outline_rounded),
    title: 'Error',
    message: errorMessage ?? 'Could not load observations.',
  );
}

class _ObservationsStatusFrame extends StatelessWidget {
  const _ObservationsStatusFrame({
    required this.leading,
    required this.title,
    required this.message,
  });

  final Widget leading;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) =>
      CenteredStatusView(leading: leading, title: title, message: message);
}

class _ObservationsStatusIcon extends StatelessWidget {
  const _ObservationsStatusIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconCircleBadge(
      size: 80,
      padding: const EdgeInsets.all(24),
      backgroundColor: colorScheme.surfaceContainerHighest.withValues(
        alpha: 0.5,
      ),
      child: Icon(icon, size: 36, color: colorScheme.onSurfaceVariant),
    );
  }
}

class _ObservationsLoadingIndicator extends StatelessWidget {
  const _ObservationsLoadingIndicator();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconCircleBadge(
      size: 80,
      padding: const EdgeInsets.all(24),
      backgroundColor: colorScheme.surfaceContainerHighest.withValues(
        alpha: 0.5,
      ),
      child: CircularProgressIndicator(
        strokeWidth: 3,
        color: colorScheme.primary,
      ),
    );
  }
}
