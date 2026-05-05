import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/workspace/patient/bloc/profile_editor_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class ProfileEditorCubit extends Cubit<ProfileEditorState> {
  ProfileEditorCubit(this._profile)
    : nameController = TextEditingController(text: _profile.displayName),
      birthDateController = TextEditingController(
        text: _profile.birthDate ?? '',
      ),
      allergiesController = TextEditingController(
        text: _profile.allergies.join(', '),
      ),
      medicationsController = TextEditingController(
        text: _profile.medications.join(', '),
      ),
      super(ProfileEditorState(selectedGender: _profile.gender)) {
    nameController.addListener(_clearErrorText);
    birthDateController.addListener(_clearErrorText);
    allergiesController.addListener(_clearErrorText);
    medicationsController.addListener(_clearErrorText);
  }

  final LocalPatientProfile _profile;
  final TextEditingController nameController;
  final TextEditingController birthDateController;
  final TextEditingController allergiesController;
  final TextEditingController medicationsController;

  void selectGender(String? value) {
    emit(state.copyWith(selectedGender: value, errorText: null));
  }

  void setBirthDate(DateTime value) {
    birthDateController.text = value.toIso8601String().split('T').first;
    if (state.errorText != null) {
      emit(state.copyWith(errorText: null));
    }
  }

  void save(BuildContext context) {
    final displayName = nameController.text.trim();
    final birthDate = birthDateController.text.trim();
    if (displayName.isEmpty) {
      emit(state.copyWith(errorText: 'Patient name is required.'));
      return;
    }
    if (birthDate.isNotEmpty && DateTime.tryParse(birthDate) == null) {
      emit(
        state.copyWith(
          errorText: 'Birth date must use the YYYY-MM-DD format.',
        ),
      );
      return;
    }

    Navigator.of(context).pop(
      _profile.copyWith(
        displayName: displayName,
        gender: state.selectedGender,
        birthDate: birthDate.isEmpty ? null : birthDate,
        allergies: _splitEntries(allergiesController.text),
        medications: _splitEntries(medicationsController.text),
      ),
    );
  }

  List<String> _splitEntries(String source) => source
      .split(',')
      .map((item) => item.trim())
      .where((item) => item.isNotEmpty)
      .toSet()
      .toList(growable: false);

  void _clearErrorText() {
    if (state.errorText == null) {
      return;
    }

    emit(state.copyWith(errorText: null));
  }

  @override
  Future<void> close() {
    nameController.dispose();
    birthDateController.dispose();
    allergiesController.dispose();
    medicationsController.dispose();
    return super.close();
  }
}