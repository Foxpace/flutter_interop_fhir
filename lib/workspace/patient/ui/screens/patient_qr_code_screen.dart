import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PatientQrCodeScreen extends StatelessWidget {
  const PatientQrCodeScreen({
    required this.patientId,
    required this.displayName,
    super.key,
  });

  final String patientId;
  final String displayName;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const _PatientQrTitle()),
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PatientQrCard(patientId: patientId),
              const SizedBox(height: 28),
              _PatientQrDetails(patientId: patientId, displayName: displayName),
            ],
          ),
        ),
      ),
    ),
  );
}

class _PatientQrTitle extends StatelessWidget {
  const _PatientQrTitle();

  @override
  Widget build(BuildContext context) => Text(
    'Patient QR Code',
    style: Theme.of(
      context,
    ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
  );
}

class _PatientQrCard extends StatelessWidget {
  const _PatientQrCard({required this.patientId});

  final String patientId;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: QrImageView(
        data: patientId,
        version: QrVersions.auto,
        size: 200,
        eyeStyle: QrEyeStyle(
          eyeShape: QrEyeShape.circle,
          color: colorScheme.primary,
        ),
        dataModuleStyle: QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.circle,
          color: colorScheme.onSurface,
        ),
      ),
    );
  }
}

class _PatientQrDetails extends StatelessWidget {
  const _PatientQrDetails({required this.patientId, required this.displayName});

  final String patientId;
  final String displayName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        Text(
          displayName,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Patient/$patientId',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Scan to identify this patient',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}
