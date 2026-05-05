import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/app/ui/buttons/sheet_action_bar.dart';
import 'package:flutter_interop_fhir/app/ui/forms/app_date_time_picker_field.dart';
import 'package:flutter_interop_fhir/app/ui/forms/app_text_field.dart';
import 'package:flutter_interop_fhir/app/ui/forms/form_error_text.dart';
import 'package:flutter_interop_fhir/app/ui/layout/form_sheet_body.dart';
import 'package:flutter_interop_fhir/app/ui/layout/form_sheet_header.dart';
import 'package:flutter_interop_fhir/workspace/observations/bloc/observation_editor_cubit.dart';
import 'package:flutter_interop_fhir/workspace/observations/bloc/observation_editor_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class ObservationEditorSheet extends StatelessWidget {
  const ObservationEditorSheet({required this.input, super.key});

  final HealthObservationInput input;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ObservationEditorCubit(input),
    child: _ObservationEditorSheetView(input: input),
  );
}

class _ObservationEditorSheetView extends StatelessWidget {
  const _ObservationEditorSheetView({required this.input});

  final HealthObservationInput input;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ObservationEditorCubit>();

    return BlocBuilder<ObservationEditorCubit, ObservationEditorState>(
      builder: (context, state) => FormSheetBody(
        children: [
          FormSheetHeader(
            title: input.recordId == null
                ? 'Create Health Connect record'
                : 'Edit Health Connect record',
            subtitle:
                'Update app-owned fitness records directly in Health Connect.',
          ),
          const SizedBox(height: 16),
          _ObservationTypePicker(
            selectedType: state.selectedType,
            onChanged: cubit.selectType,
          ),
          const SizedBox(height: 16),
          _ObservationFormFields(
            type: state.selectedType,
            primaryController: cubit.primaryController,
            secondaryController: cubit.secondaryController,
            effectiveAt: state.effectiveAt,
            onPickEffectiveAt: cubit.setEffectiveAt,
            startAt: state.startAt,
            onPickStartAt: cubit.setStartAt,
            endAt: state.endAt,
            onPickEndAt: cubit.setEndAt,
            needsSecondaryValue: state.needsSecondaryValue,
            needsTimeRange: state.needsTimeRange,
          ),
          if (state.errorText != null) ...[
            const SizedBox(height: 12),
            FormErrorText(message: state.errorText!),
          ],
          const SizedBox(height: 16),
          SheetActionBar(
            onCancelPressed: () => Navigator.of(context).pop(),
            onPrimaryPressed: () => cubit.save(context),
            primaryLabel: 'Save',
          ),
        ],
      ),
    );
  }
}

class _ObservationTypePicker extends StatelessWidget {
  const _ObservationTypePicker({
    required this.selectedType,
    required this.onChanged,
  });

  final HealthObservationRecordType selectedType;
  final ValueChanged<HealthObservationRecordType> onChanged;

  @override
  Widget build(BuildContext context) =>
      DropdownButtonFormField<HealthObservationRecordType>(
        key: ValueKey(selectedType),
        initialValue: selectedType,
        decoration: const InputDecoration(
          labelText: 'Observation type',
          border: OutlineInputBorder(),
        ),
        items: HealthObservationRecordType.values
            .map(
              (type) => DropdownMenuItem(
                value: type,
                child: Text(_labelForType(type)),
              ),
            )
            .toList(growable: false),
        onChanged: (value) {
          if (value != null) {
            onChanged(value);
          }
        },
      );

  static String _labelForType(HealthObservationRecordType type) =>
      switch (type) {
        HealthObservationRecordType.steps => 'Steps',
        HealthObservationRecordType.weight => 'Weight',
        HealthObservationRecordType.height => 'Height',
        HealthObservationRecordType.bloodGlucose => 'Blood Glucose',
        HealthObservationRecordType.bloodPressure => 'Blood Pressure',
        HealthObservationRecordType.heartRate => 'Heart Rate',
      };
}

class _ObservationFormFields extends StatelessWidget {
  const _ObservationFormFields({
    required this.type,
    required this.primaryController,
    required this.secondaryController,
    required this.effectiveAt,
    required this.onPickEffectiveAt,
    required this.startAt,
    required this.onPickStartAt,
    required this.endAt,
    required this.onPickEndAt,
    required this.needsSecondaryValue,
    required this.needsTimeRange,
  });

  final HealthObservationRecordType type;
  final TextEditingController primaryController;
  final TextEditingController secondaryController;
  final DateTime effectiveAt;
  final ValueChanged<DateTime> onPickEffectiveAt;
  final DateTime startAt;
  final ValueChanged<DateTime> onPickStartAt;
  final DateTime endAt;
  final ValueChanged<DateTime> onPickEndAt;
  final bool needsSecondaryValue;
  final bool needsTimeRange;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AppTextField(
        controller: primaryController,
        labelText: _primaryLabel,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
      ),
      if (needsSecondaryValue) ...[
        const SizedBox(height: 12),
        AppTextField(
          controller: secondaryController,
          labelText: _secondaryLabel,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
      ],
      const SizedBox(height: 12),
      AppDateTimePickerField(
        labelText: 'Effective time',
        value: effectiveAt,
        onChanged: onPickEffectiveAt,
      ),
      if (needsTimeRange) ...[
        const SizedBox(height: 12),
        AppDateTimePickerField(
          labelText: 'Start time',
          value: startAt,
          onChanged: onPickStartAt,
        ),
        const SizedBox(height: 12),
        AppDateTimePickerField(
          labelText: 'End time',
          value: endAt,
          onChanged: onPickEndAt,
        ),
      ],
    ],
  );

  String get _primaryLabel => switch (type) {
    HealthObservationRecordType.steps => 'Step count',
    HealthObservationRecordType.weight => 'Weight (kg)',
    HealthObservationRecordType.height => 'Height (cm)',
    HealthObservationRecordType.bloodGlucose => 'Glucose (mmol/L)',
    HealthObservationRecordType.bloodPressure => 'Systolic (mmHg)',
    HealthObservationRecordType.heartRate => 'Heart rate (bpm)',
  };

  String get _secondaryLabel => switch (type) {
    HealthObservationRecordType.bloodPressure => 'Diastolic (mmHg)',
    _ => 'Secondary value',
  };
}
