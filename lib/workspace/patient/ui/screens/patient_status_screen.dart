import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/feedback/centered_status_view.dart';
import 'package:flutter_interop_fhir/app/ui/feedback/icon_circle_badge.dart';

class PatientInitialScreen extends StatelessWidget {
  const PatientInitialScreen({
    required this.onRefresh,
    required this.onCreateProfile,
    super.key,
  });

  final VoidCallback onRefresh;
  final VoidCallback onCreateProfile;

  @override
  Widget build(BuildContext context) => _PatientStatusScreenFrame(
    leading: const _PatientStatusIcon(icon: Icons.person_outline_rounded),
    title: 'Preparing',
    message: 'Setting up Health Connect data.\nRefresh after setup completes.',
    onCreateProfile: onCreateProfile,
    onRefresh: onRefresh,
  );
}

class PatientLoadingScreen extends StatelessWidget {
  const PatientLoadingScreen({
    required this.onRefresh,
    required this.onCreateProfile,
    super.key,
  });

  final VoidCallback onRefresh;
  final VoidCallback onCreateProfile;

  @override
  Widget build(BuildContext context) => _PatientStatusScreenFrame(
    leading: const _PatientLoadingIndicator(),
    title: 'Loading patient data',
    message: 'Refreshing Health Connect status\nand patient resources.',
    onCreateProfile: onCreateProfile,
    onRefresh: onRefresh,
  );
}

class PatientErrorScreen extends StatelessWidget {
  const PatientErrorScreen({
    required this.errorMessage,
    required this.onRefresh,
    required this.onCreateProfile,
    super.key,
  });

  final String? errorMessage;
  final VoidCallback onRefresh;
  final VoidCallback onCreateProfile;

  @override
  Widget build(BuildContext context) => _PatientStatusScreenFrame(
    leading: const _PatientStatusIcon(icon: Icons.error_outline_rounded),
    title: 'Error',
    message: errorMessage ?? 'Could not load patient data.',
    onCreateProfile: onCreateProfile,
    onRefresh: onRefresh,
  );
}

class _PatientStatusScreenFrame extends StatelessWidget {
  const _PatientStatusScreenFrame({
    required this.leading,
    required this.title,
    required this.message,
    required this.onCreateProfile,
    required this.onRefresh,
  });

  final Widget leading;
  final String title;
  final String message;
  final VoidCallback onCreateProfile;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => CenteredStatusView(
    leading: leading,
    title: title,
    message: message,
    actions: [
      _PatientStatusActions(
        onCreateProfile: onCreateProfile,
        onRefresh: onRefresh,
      ),
    ],
  );
}

class _PatientStatusIcon extends StatelessWidget {
  const _PatientStatusIcon({required this.icon});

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

class _PatientLoadingIndicator extends StatelessWidget {
  const _PatientLoadingIndicator();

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

class _PatientStatusActions extends StatelessWidget {
  const _PatientStatusActions({
    required this.onCreateProfile,
    required this.onRefresh,
  });

  final VoidCallback onCreateProfile;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      FilledButton.icon(
        onPressed: onCreateProfile,
        icon: const Icon(Icons.person_add_outlined, size: 18),
        label: const Text('Create patient'),
      ),
      const SizedBox(width: 12),
      IconButton.outlined(
        onPressed: onRefresh,
        icon: const Icon(Icons.refresh_rounded, size: 20),
        tooltip: 'Refresh',
      ),
    ],
  );
}
