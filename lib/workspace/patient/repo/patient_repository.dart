import 'package:injectable/injectable.dart';

import 'package:flutter_interop_fhir/workspace/repo/health_connect_repository.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

abstract interface class PatientRepository {
  Future<HealthWorkspace> readWorkspace();

  Future<void> saveProfile(LocalPatientProfile profile);

  Future<void> deleteProfile(LocalPatientProfile profile);

  Future<bool> openSettings();
}

@LazySingleton(as: PatientRepository)
final class HealthConnectPatientRepository implements PatientRepository {
  const HealthConnectPatientRepository(this._healthConnectRepository);

  final HealthConnectRepository _healthConnectRepository;

  @override
  Future<HealthWorkspace> readWorkspace() =>
      _healthConnectRepository.readPatientWorkspace();

  @override
  Future<void> saveProfile(LocalPatientProfile profile) =>
      _healthConnectRepository.upsertProfile(profile);

  @override
  Future<void> deleteProfile(LocalPatientProfile profile) =>
      _healthConnectRepository.deleteProfile(profile);

  @override
  Future<bool> openSettings() =>
      _healthConnectRepository.openProviderSettings();
}
