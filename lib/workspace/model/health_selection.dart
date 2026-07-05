import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/observations/model/observation_summary.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/local_patient_profile.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/patient_summary.dart';

part 'health_selection.freezed.dart';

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
