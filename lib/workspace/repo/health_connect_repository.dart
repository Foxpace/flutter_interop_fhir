import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

abstract interface class HealthConnectRepository {
  Future<HealthAvailability> getAvailability();

  Future<HealthWorkspace> readWorkspace();

  Future<HealthWorkspace> readPatientWorkspace();

  Future<HealthObservationPage> readObservationRange({
    required HealthObservationRange range,
    ObservationKind? kind,
  });

  Future<void> upsertProfile(LocalPatientProfile profile);

  Future<void> deleteProfile(LocalPatientProfile profile);

  Future<void> createObservation(HealthObservationInput input);

  Future<void> updateObservation(HealthObservationInput input);

  Future<void> deleteObservation(ObservationSummary observation);

  Future<bool> requestPermissions();

  Future<bool> openProviderSettings();
}
