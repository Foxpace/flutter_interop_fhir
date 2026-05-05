import 'package:flutter_interop_fhir/workspace/bloc/health_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

extension ObservationSelectionListX on List<ObservationSummary>? {
  HealthObservationSelection toHealthObservationSelection({
    required ObservationKind? selectedKind,
  }) => HealthObservationSelection(
    selectedKind: selectedKind,
    filteredObservations: filteredByKind(kind: selectedKind),
  );

  List<ObservationSummary> filteredByKind({required ObservationKind? kind}) {
    final source = this ?? const <ObservationSummary>[];
    if (kind == null) {
      return source;
    }
    return source
        .where((observation) => observation.kind == kind)
        .toList(growable: false);
  }
}

extension PatientSelectionProfileListX on List<LocalPatientProfile> {
  HealthPatientSelection toHealthPatientSelection({
    required HealthSnapshot? snapshot,
    required String? selectedPatientId,
  }) {
    final patientOptions = toPatientOptions(snapshot: snapshot);
    return HealthPatientSelection(
      patientOptions: patientOptions,
      selectedPatient: patientOptions.resolveSelectedPatient(selectedPatientId),
      selectedOwnedProfile: resolveSelectedOwnedProfile(selectedPatientId),
    );
  }

  List<PatientSummary> toPatientOptions({required HealthSnapshot? snapshot}) {
    final patientsById = <String, PatientSummary>{
      for (final patient in snapshot?.patients ?? const <PatientSummary>[])
        patient.id: patient,
      for (final profile in this) profile.id: profile.toPatientSummary(),
    };
    return patientsById.values.toList(growable: false)
      ..sort((left, right) => left.displayName.compareTo(right.displayName));
  }

  LocalPatientProfile? resolveSelectedOwnedProfile(String? selectedPatientId) {
    if (selectedPatientId == null) {
      return null;
    }
    return where((profile) => profile.id == selectedPatientId).firstOrNull;
  }
}

extension PatientSelectionSummaryListX on List<PatientSummary> {
  PatientSummary? resolveSelectedPatient(String? selectedPatientId) {
    if (selectedPatientId == null) {
      return firstOrNull;
    }
    return where((patient) => patient.id == selectedPatientId).firstOrNull ??
        firstOrNull;
  }
}
