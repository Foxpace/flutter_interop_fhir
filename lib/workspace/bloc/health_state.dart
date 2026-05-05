import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

part 'health_state.freezed.dart';

@freezed
abstract class HealthPatientSelection with _$HealthPatientSelection {
  const HealthPatientSelection._();

  const factory HealthPatientSelection({
    @Default(<PatientSummary>[]) List<PatientSummary> patientOptions,
    PatientSummary? selectedPatient,
    LocalPatientProfile? selectedOwnedProfile,
  }) = _HealthPatientSelection;

  String? get selectedPatientId => selectedPatient?.id;

  LocalPatientProfile? get displayProfile =>
      selectedOwnedProfile ??
      (selectedPatient == null
          ? null
          : LocalPatientProfile.fromPatientSummary(selectedPatient!));
}

@freezed
abstract class HealthObservationSelection with _$HealthObservationSelection {
  const HealthObservationSelection._();

  const factory HealthObservationSelection({
    ObservationKind? selectedKind,
    @Default(<ObservationSummary>[])
    List<ObservationSummary> filteredObservations,
  }) = _HealthObservationSelection;

  bool get hasActiveFilter => selectedKind != null;
}

@freezed
sealed class HealthState with _$HealthState {
  const HealthState._();

  HealthStateLoaded? get retainedLoadedState => switch (this) {
    final HealthStateLoaded loaded => loaded,
    HealthStateLoading(:final previous) => previous,
    HealthStateError(:final previous) => previous,
    _ => null,
  };

  bool get isLoading => this is HealthStateLoading;

  ErrorInfo? get transientError => switch (this) {
    HealthStateError(:final errorInfo) => errorInfo,
    _ => null,
  };

  String? get selectedPatientId =>
      retainedLoadedState?.patientSelection.selectedPatientId;

  ObservationKind? get selectedObservationKind =>
      retainedLoadedState?.observationSelection.selectedKind;

  const factory HealthState.initial() = HealthStateInitial;

  const factory HealthState.loading({HealthStateLoaded? previous}) =
      HealthStateLoading;

  const factory HealthState.loaded({
    required HealthAvailability availability,
    @Default(<LocalPatientProfile>[]) List<LocalPatientProfile> profiles,
    @Default(HealthPatientSelection()) HealthPatientSelection patientSelection,
    @Default(HealthObservationSelection())
    HealthObservationSelection observationSelection,
    HealthSnapshot? snapshot,
  }) = HealthStateLoaded;

  const factory HealthState.error({
    required ErrorInfo errorInfo,
    HealthStateLoaded? previous,
  }) = HealthStateError;
}
