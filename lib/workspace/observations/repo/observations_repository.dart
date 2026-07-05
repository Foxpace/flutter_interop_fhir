import 'package:injectable/injectable.dart';

import 'package:flutter_interop_fhir/workspace/repo/health_connect_repository.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

abstract interface class ObservationsRepository {
  Future<HealthObservationPage> readObservationRange({
    required HealthObservationRange range,
    ObservationKind? kind,
  });

  Future<void> createObservation(HealthObservationInput input);

  Future<void> updateObservation(HealthObservationInput input);

  Future<void> deleteObservation(ObservationSummary observation);

  Future<bool> openSettings();
}

@LazySingleton(as: ObservationsRepository)
final class HealthConnectObservationsRepository
    implements ObservationsRepository {
  const HealthConnectObservationsRepository(this._healthConnectRepository);

  final HealthConnectRepository _healthConnectRepository;

  @override
  Future<HealthObservationPage> readObservationRange({
    required HealthObservationRange range,
    ObservationKind? kind,
  }) => _healthConnectRepository.readObservationRange(kind: kind, range: range);

  @override
  Future<void> createObservation(HealthObservationInput input) =>
      _healthConnectRepository.createObservation(input);

  @override
  Future<void> updateObservation(HealthObservationInput input) =>
      _healthConnectRepository.updateObservation(input);

  @override
  Future<void> deleteObservation(ObservationSummary observation) =>
      _healthConnectRepository.deleteObservation(observation);

  @override
  Future<bool> openSettings() =>
      _healthConnectRepository.openProviderSettings();
}
