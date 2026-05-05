import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/observations/model/observation_summary.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/patient_summary.dart';

part 'health_snapshot.freezed.dart';
part 'health_snapshot.g.dart';

@freezed
abstract class HealthSnapshot with _$HealthSnapshot {
  const HealthSnapshot._();

  const factory HealthSnapshot({
    required String fhirVersion,
    required DateTime lastSyncedAt,
    @Default(<PatientSummary>[]) List<PatientSummary> patients,
    @Default(<ObservationSummary>[]) List<ObservationSummary> observations,
  }) = _HealthSnapshot;

  factory HealthSnapshot.fromJson(Map<String, dynamic> json) =>
      _$HealthSnapshotFromJson(json);

  PatientSummary? get primaryPatient =>
      patients.isEmpty ? null : patients.first;

  int get fhirObservationCount =>
      observations.where((item) => item.hasFhirObservation).length;

  HealthSnapshot ensureFhirObservations({String? patientId}) => copyWith(
    observations: observations
        .map((item) => item.ensureFhirObservation(patientId: patientId))
        .toList(growable: false),
  );
}
