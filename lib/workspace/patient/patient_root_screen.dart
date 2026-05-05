import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/workspace/patient/ui/screens/patient_loaded_screen.dart';
import 'package:flutter_interop_fhir/workspace/patient/ui/screens/patient_status_screen.dart';
import 'package:flutter_interop_fhir/workspace/patient/ui/screens/profile_editor_sheet.dart';
import 'package:flutter_interop_fhir/workspace/ui/retained_health_state_widget.dart';
import 'package:flutter_interop_fhir/workspace/workspace_bloc.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class PatientRootScreen extends StatelessWidget {
  const PatientRootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final healthBloc = context.read<HealthBloc>();

    return BlocBuilder<HealthBloc, HealthState>(
      builder: (context, healthState) {
        final retainedLoadedState = healthState.retainedLoadedState;

        return RefreshIndicator(
          onRefresh: healthBloc.refresh,
          child: retainedLoadedState == null
              ? switch (healthState) {
                  HealthStateInitial() => PatientInitialScreen(
                    onRefresh: healthBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                  HealthStateLoading() => PatientLoadingScreen(
                    onRefresh: healthBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                  HealthStateError(:final errorInfo) => PatientErrorScreen(
                    errorMessage: errorInfo.message,
                    onRefresh: healthBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                  HealthStateLoaded() => PatientLoadingScreen(
                    onRefresh: healthBloc.refresh,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                  ),
                }
              : RetainedHealthStateWidget(
                  state: healthState,
                  child: PatientLoadedScreen(
                    snapshot: retainedLoadedState.snapshot,
                    patientSelection: retainedLoadedState.patientSelection,
                    onSelectPatient: healthBloc.selectPatient,
                    onCreateProfile: () =>
                        _editProfile(context, LocalPatientProfile.empty()),
                    onEditProfile: (profile) => _editProfile(context, profile),
                    onDeleteProfile: healthBloc.deleteProfile,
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
    final healthBloc = context.read<HealthBloc>();
    final updatedProfile = await showModalBottomSheet<LocalPatientProfile>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => ProfileEditorSheet(profile: profile),
    );
    if (!context.mounted || updatedProfile == null) {
      return;
    }
    await healthBloc.saveProfile(updatedProfile);
  }
}
