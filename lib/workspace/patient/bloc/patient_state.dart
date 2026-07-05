import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

part 'patient_state.freezed.dart';

@freezed
sealed class PatientState with _$PatientState {
  const PatientState._();

  PatientStateLoaded? get retainedLoadedState => switch (this) {
    final PatientStateLoaded loaded => loaded,
    PatientStateLoading(:final previous) => previous,
    PatientStateError(:final previous) => previous,
    _ => null,
  };

  bool get isLoading => this is PatientStateLoading;

  ErrorInfo? get transientError => switch (this) {
    PatientStateError(:final errorInfo) => errorInfo,
    _ => null,
  };

  String? get selectedPatientId =>
      retainedLoadedState?.patientSelection.selectedPatientId;

  const factory PatientState.initial() = PatientStateInitial;

  const factory PatientState.loading({PatientStateLoaded? previous}) =
      PatientStateLoading;

  const factory PatientState.loaded({
    required HealthAvailability availability,
    @Default(<LocalPatientProfile>[]) List<LocalPatientProfile> profiles,
    @Default(HealthPatientSelection()) HealthPatientSelection patientSelection,
    HealthSnapshot? snapshot,
  }) = PatientStateLoaded;

  const factory PatientState.error({
    required ErrorInfo errorInfo,
    PatientStateLoaded? previous,
  }) = PatientStateError;
}
