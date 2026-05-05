import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/feedback/icon_circle_badge.dart';
import 'package:flutter_interop_fhir/app/ui/formatters/date_time_formatter.dart';
import 'package:flutter_interop_fhir/app/ui/layout/app_scroll_body.dart';
import 'package:flutter_interop_fhir/workspace/bloc/health_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class PatientLoadedScreen extends StatelessWidget {
  const PatientLoadedScreen({
    required this.snapshot,
    required this.patientSelection,
    required this.onSelectPatient,
    required this.onCreateProfile,
    required this.onEditProfile,
    required this.onDeleteProfile,
    super.key,
  });

  final HealthSnapshot? snapshot;
  final HealthPatientSelection patientSelection;
  final ValueChanged<String> onSelectPatient;
  final VoidCallback onCreateProfile;
  final ValueChanged<LocalPatientProfile> onEditProfile;
  final ValueChanged<LocalPatientProfile> onDeleteProfile;

  @override
  Widget build(BuildContext context) {
    final selectedPatient = patientSelection.selectedPatient;

    return AppScrollBody(
      children: [
        if (selectedPatient == null)
          _EmptyPatientView(onCreateProfile: onCreateProfile)
        else
          _PatientLoadedContent(
            patientSelection: patientSelection,
            selectedPatient: selectedPatient,
            snapshot: snapshot,
            onSelectPatient: onSelectPatient,
            onCreateProfile: onCreateProfile,
            onEditProfile: onEditProfile,
            onDeleteProfile: onDeleteProfile,
          ),
      ],
    );
  }
}

class _PatientLoadedContent extends StatelessWidget {
  const _PatientLoadedContent({
    required this.patientSelection,
    required this.selectedPatient,
    required this.snapshot,
    required this.onSelectPatient,
    required this.onCreateProfile,
    required this.onEditProfile,
    required this.onDeleteProfile,
  });

  final HealthPatientSelection patientSelection;
  final PatientSummary selectedPatient;
  final HealthSnapshot? snapshot;
  final ValueChanged<String> onSelectPatient;
  final VoidCallback onCreateProfile;
  final ValueChanged<LocalPatientProfile> onEditProfile;
  final ValueChanged<LocalPatientProfile> onDeleteProfile;

  @override
  Widget build(BuildContext context) {
    final displayProfile = patientSelection.displayProfile!;
    final selectedOwnedProfile = patientSelection.selectedOwnedProfile;

    return Column(
      children: [
        _PatientSelectorCard(
          patientOptions: patientSelection.patientOptions,
          selectedPatientId:
              patientSelection.selectedPatientId ?? selectedPatient.id,
          onSelectPatient: onSelectPatient,
          onCreateProfile: onCreateProfile,
        ),
        const SizedBox(height: 16),
        _PatientInfoSection(
          profile: displayProfile,
          snapshot: snapshot,
          isAppOwned: selectedOwnedProfile != null,
        ),
        const SizedBox(height: 16),
        _EditableFieldsCard(
          profile: displayProfile,
          isAppOwned: selectedOwnedProfile != null,
          onEdit: selectedOwnedProfile == null
              ? null
              : () => onEditProfile(selectedOwnedProfile),
          onDelete: selectedOwnedProfile == null
              ? null
              : () => onDeleteProfile(selectedOwnedProfile),
        ),
        if (displayProfile.allergies.isNotEmpty ||
            displayProfile.medications.isNotEmpty) ...[
          const SizedBox(height: 12),
          _HealthTagsCard(profile: displayProfile),
        ],
      ],
    );
  }
}

class _PatientSelectorCard extends StatelessWidget {
  const _PatientSelectorCard({
    required this.patientOptions,
    required this.selectedPatientId,
    required this.onSelectPatient,
    required this.onCreateProfile,
  });

  final List<PatientSummary> patientOptions;
  final String selectedPatientId;
  final ValueChanged<String> onSelectPatient;
  final VoidCallback onCreateProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                key: ValueKey(selectedPatientId),
                initialValue: selectedPatientId,
                decoration: const InputDecoration(
                  labelText: 'Active patient',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                items: patientOptions
                    .map(
                      (patient) => DropdownMenuItem<String>(
                        value: patient.id,
                        child: Text(patient.displayName),
                      ),
                    )
                    .toList(growable: false),
                onChanged: (value) {
                  if (value != null) {
                    onSelectPatient(value);
                  }
                },
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed: onCreateProfile,
              icon: const Icon(Icons.person_add_alt_1_rounded, size: 20),
              tooltip: 'New patient',
              style: IconButton.styleFrom(
                backgroundColor: theme.colorScheme.primaryContainer,
                foregroundColor: theme.colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PatientInfoSection extends StatelessWidget {
  const _PatientInfoSection({
    required this.profile,
    required this.snapshot,
    required this.isAppOwned,
  });

  final LocalPatientProfile profile;
  final HealthSnapshot? snapshot;
  final bool isAppOwned;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        const SizedBox(height: 8),
        IconCircleBadge(
          size: 72,
          backgroundColor: colorScheme.primaryContainer.withValues(alpha: 0.3),
          icon: Icons.person_rounded,
          iconSize: 36,
          iconColor: colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Text(
          profile.displayNameText,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        _PatientInfoText(
          text: isAppOwned
              ? 'Managed by this app'
              : 'Read only from another Health Connect source',
        ),
        _PatientInfoText(text: 'Patient/${profile.id}'),
        if (snapshot != null)
          _PatientInfoText(
            text: 'Last synced ${formatDateTime(snapshot!.lastSyncedAt)}',
            faded: true,
          ),
      ],
    );
  }
}

class _EditableFieldsCard extends StatelessWidget {
  const _EditableFieldsCard({
    required this.profile,
    required this.isAppOwned,
    required this.onEdit,
    required this.onDelete,
  });

  final LocalPatientProfile profile;
  final bool isAppOwned;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Details',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (onEdit != null)
                  IconButton(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    tooltip: 'Edit',
                  ),
                if (onDelete != null)
                  IconButton(
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline,
                      size: 18,
                      color: theme.colorScheme.error,
                    ),
                    tooltip: 'Delete',
                  ),
              ],
            ),
            const Divider(height: 16),
            if (!isAppOwned) ...[
              Text(
                'Read-only — imported from Health Connect.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
            ],
            _DetailRow(label: 'Name', value: profile.displayNameText),
            const SizedBox(height: 10),
            _DetailRow(label: 'Gender', value: profile.genderText),
            const SizedBox(height: 10),
            _DetailRow(label: 'Birth date', value: profile.birthDateText),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _HealthTagsCard extends StatelessWidget {
  const _HealthTagsCard({required this.profile});

  final LocalPatientProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (profile.allergies.isNotEmpty)
              _PatientTagSection(
                title: 'Allergies',
                items: profile.allergies,
                backgroundColor: colorScheme.errorContainer.withValues(
                  alpha: 0.3,
                ),
              ),
            if (profile.allergies.isNotEmpty && profile.medications.isNotEmpty)
              const SizedBox(height: 16),
            if (profile.medications.isNotEmpty)
              _PatientTagSection(
                title: 'Medications',
                items: profile.medications,
                backgroundColor: colorScheme.primaryContainer.withValues(
                  alpha: 0.3,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PatientTagSection extends StatelessWidget {
  const _PatientTagSection({
    required this.title,
    required this.items,
    required this.backgroundColor,
  });

  final String title;
  final List<String> items;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: items
              .map(
                (item) => Chip(
                  label: Text(item),
                  backgroundColor: backgroundColor,
                  side: BorderSide.none,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  labelStyle: theme.textTheme.bodySmall,
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }
}

class _EmptyPatientView extends StatelessWidget {
  const _EmptyPatientView({required this.onCreateProfile});

  final VoidCallback onCreateProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconCircleBadge(
              size: 80,
              backgroundColor: colorScheme.surfaceContainerHighest.withValues(
                alpha: 0.5,
              ),
              icon: Icons.person_add_outlined,
              iconSize: 36,
              iconColor: colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 20),
            Text(
              'No patients yet',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Create a patient to manage\ndemographics and health data.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onCreateProfile,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Create patient'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PatientInfoText extends StatelessWidget {
  const _PatientInfoText({required this.text, this.faded = false});

  final String text;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant.withValues(
            alpha: faded ? 0.7 : 1,
          ),
        ),
      ),
    );
  }
}
