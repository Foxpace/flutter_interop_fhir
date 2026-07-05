import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/workspace/patient/bloc/patient_bloc.dart';
import 'package:flutter_interop_fhir/workspace/patient/bloc/patient_state.dart';
import 'package:flutter_interop_fhir/workspace/patient/ui/screens/patient_loaded_screen.dart';
import 'package:flutter_interop_fhir/workspace/patient/ui/screens/patient_status_screen.dart';
import 'package:flutter_interop_fhir/workspace/patient/ui/screens/profile_editor_sheet.dart';
import 'package:flutter_interop_fhir/workspace/ui/retained_health_state_widget.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class PatientRootScreen extends StatelessWidget {
  const PatientRootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final patientBloc = context.read<PatientBloc>();

    return BlocBuilder<PatientBloc, PatientState>(
      builder: (context, patientState) {
        final retainedLoadedState = patientState.retainedLoadedState;

        return RefreshIndicator(
          onRefresh: patientBloc.refresh,
          child: retainedLoadedState == null
              ? switch (patientState) {
                  PatientStateInitial() => PatientInitialScreen(
                    onRefresh: patientBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                  PatientStateLoading() => PatientLoadingScreen(
                    onRefresh: patientBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                  PatientStateError(:final errorInfo) => PatientErrorScreen(
                    errorMessage: errorInfo.message,
                    onRefresh: patientBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                  PatientStateLoaded() => PatientLoadingScreen(
                    onRefresh: patientBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                }
              : RetainedHealthStateWidget(
                  isLoading: patientState.isLoading,
                  errorMessage: patientState.transientError?.message,
                  child: PatientLoadedScreen(
                    snapshot: retainedLoadedState.snapshot,
                    patientSelection: retainedLoadedState.patientSelection,
                    onSelectPatient: patientBloc.selectPatient,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                    onEditProfile: (profile) => _editProfile(context, profile),
                    onDeleteProfile: patientBloc.deleteProfile,
                  ),
                ),
        );
      },
    );
  }

  Future<void> _editProfile(
    BuildContext context,
    LocalPatientProfile profile,
  ) async {
    final patientBloc = context.read<PatientBloc>();
    final updatedProfile = await showModalBottomSheet<LocalPatientProfile>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => ProfileEditorSheet(profile: profile),
    );
    if (!context.mounted || updatedProfile == null) {
      return;
    }
    await patientBloc.saveProfile(updatedProfile);
  }
}
