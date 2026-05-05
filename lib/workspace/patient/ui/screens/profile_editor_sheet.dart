import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/app/ui/buttons/sheet_action_bar.dart';
import 'package:flutter_interop_fhir/app/ui/forms/app_text_field.dart';
import 'package:flutter_interop_fhir/app/ui/forms/form_error_text.dart';
import 'package:flutter_interop_fhir/app/ui/layout/form_sheet_body.dart';
import 'package:flutter_interop_fhir/app/ui/layout/form_sheet_header.dart';
import 'package:flutter_interop_fhir/workspace/patient/bloc/profile_editor_cubit.dart';
import 'package:flutter_interop_fhir/workspace/patient/bloc/profile_editor_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class ProfileEditorSheet extends StatelessWidget {
  const ProfileEditorSheet({required this.profile, super.key});

  final LocalPatientProfile profile;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ProfileEditorCubit(profile),
    child: _ProfileEditorSheetView(profile: profile),
  );
}

class _ProfileEditorSheetView extends StatelessWidget {
  const _ProfileEditorSheetView({required this.profile});

  final LocalPatientProfile profile;

  bool get _isNewProfile => !profile.hasStoredResources;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileEditorCubit>();

    return BlocBuilder<ProfileEditorCubit, ProfileEditorState>(
      builder: (context, state) => FormSheetBody(
        children: [
          FormSheetHeader(
            title: _isNewProfile ? 'Create patient' : 'Edit patient profile',
            subtitle:
                'Store a local Patient profile with allergy and drug lists, then keep observations tied to that profile as FHIR resources.',
          ),
          const SizedBox(height: 16),
          _ProfileFormFields(
            nameController: cubit.nameController,
            birthDateController: cubit.birthDateController,
            allergiesController: cubit.allergiesController,
            medicationsController: cubit.medicationsController,
            selectedGender: state.selectedGender,
            onGenderChanged: cubit.selectGender,
            onPickBirthDate: () => _pickBirthDate(context, cubit),
          ),
          if (state.errorText != null) ...[
            const SizedBox(height: 12),
            FormErrorText(message: state.errorText!),
          ],
          const SizedBox(height: 16),
          SheetActionBar(
            onCancelPressed: () => Navigator.of(context).pop(),
            onPrimaryPressed: () => cubit.save(context),
            primaryLabel: _isNewProfile ? 'Create patient' : 'Save profile',
          ),
        ],
      ),
    );
  }

  Future<void> _pickBirthDate(
    BuildContext context,
    ProfileEditorCubit cubit,
  ) async {
    final initialDate =
        DateTime.tryParse(cubit.birthDateController.text) ??
        DateTime(1990, 1, 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime.now(),
    );
    if (picked == null || !context.mounted) {
      return;
    }

    cubit.setBirthDate(picked);
  }
}

class _ProfileFormFields extends StatelessWidget {
  const _ProfileFormFields({
    required this.nameController,
    required this.birthDateController,
    required this.allergiesController,
    required this.medicationsController,
    required this.selectedGender,
    required this.onGenderChanged,
    required this.onPickBirthDate,
  });

  final TextEditingController nameController;
  final TextEditingController birthDateController;
  final TextEditingController allergiesController;
  final TextEditingController medicationsController;
  final String? selectedGender;
  final ValueChanged<String?> onGenderChanged;
  final VoidCallback onPickBirthDate;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      AppTextField(controller: nameController, labelText: 'Patient name'),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(
        key: ValueKey(selectedGender ?? 'unknown'),
        initialValue: selectedGender,
        items: const [
          DropdownMenuItem(value: 'female', child: Text('Female')),
          DropdownMenuItem(value: 'male', child: Text('Male')),
          DropdownMenuItem(value: 'other', child: Text('Other')),
          DropdownMenuItem(value: 'unknown', child: Text('Unknown')),
        ],
        onChanged: onGenderChanged,
        decoration: const InputDecoration(
          labelText: 'Gender',
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 12),
      AppTextField(
        controller: birthDateController,
        labelText: 'Birth date',
        hintText: 'YYYY-MM-DD',
        readOnly: true,
        onTap: onPickBirthDate,
        suffixIcon: IconButton(
          onPressed: onPickBirthDate,
          icon: const Icon(Icons.calendar_today_outlined),
        ),
      ),
      const SizedBox(height: 12),
      AppTextField(
        controller: allergiesController,
        labelText: 'Allergies',
        hintText: 'Peanuts, Penicillin, Latex',
        maxLines: 3,
      ),
      const SizedBox(height: 12),
      AppTextField(
        controller: medicationsController,
        labelText: 'Drugs',
        hintText: 'Metformin, Atorvastatin',
        maxLines: 3,
      ),
    ],
  );
}
