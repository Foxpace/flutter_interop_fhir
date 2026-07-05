import 'dart:convert';
import 'dart:ffi';

// ignore_for_file: invalid_use_of_internal_member

import 'package:flutter/foundation.dart';
import 'package:jni/_internal.dart' as jni_internal;
import 'package:jni/jni.dart';
import 'package:jni_flutter/jni_flutter.dart';

import 'package:flutter_interop_fhir/di/logger_mixin.dart';
import 'package:flutter_interop_fhir/app/ui/formatters/number_formatter.dart';
import 'package:flutter_interop_fhir/native/health_connect_jni.dart' as gen;
import 'package:flutter_interop_fhir/native/health_connect_manual_jni.dart';

import 'package:flutter_interop_fhir/workspace/repo/health_connect_repository.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

part 'android_health_connect_jni_core.dart';
part 'android_health_connect_jni_permissions.dart';
part 'android_health_connect_jni_patient.dart';
part 'android_health_connect_jni_observations.dart';
part 'android_health_connect_jni_fit.dart';
part 'android_health_connect_jni_support.dart';

HealthConnectRepository createHealthConnectRepository() =>
    _AndroidHealthConnectJniRepository();

final class _AndroidHealthConnectJniRepository
    with LoggerMixin
    implements HealthConnectRepository {
  static const _healthConnectUnsupportedMessage =
      'Health Connect is only available on Android.';
  static const _appDataSourceDisplayName = 'Flutter Interop FHIR';
  static const _appFhirBaseUri = 'https://flutter-interop-fhir.example/app';
  static const _appFhirVersion = '4.0.1';
  static const _pageSize = 100;
  static const _syncWindowDays = 30;

  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static gen.Context _asContext(JObject value) => value.as(gen.Context.type);

  @override
  Future<HealthAvailability> getAvailability() => _runLogged(
    action: 'getAvailability',
    operation: () => _AndroidHealthConnectJniCore(this).getAvailability(),
    onSuccess: (availability) =>
        'HealthConnectRepository.getAvailability completed '
        'status=${availability.status.name} access=${availability.access.name}',
  );

  @override
  Future<HealthWorkspace> readWorkspace() => _runLogged(
    action: 'readWorkspace',
    operation: () => _AndroidHealthConnectJniCore(this).readWorkspace(),
    onSuccess: (workspace) =>
        'HealthConnectRepository.readWorkspace completed '
        'profiles=${workspace.profiles.length} '
        'observations=${workspace.snapshot?.observations.length ?? 0}',
  );

  @override
  Future<HealthWorkspace> readPatientWorkspace() => _runLogged(
    action: 'readPatientWorkspace',
    operation: () => _AndroidHealthConnectJniCore(this).readPatientWorkspace(),
    onSuccess: (workspace) =>
        'HealthConnectRepository.readPatientWorkspace completed '
        'profiles=${workspace.profiles.length} '
        'observations=${workspace.snapshot?.observations.length ?? 0}',
  );

  @override
  Future<HealthObservationPage> readObservationRange({
    required HealthObservationRange range,
    ObservationKind? kind,
  }) => _runLogged(
    action: 'readObservationRange',
    details: 'kind=${kind?.name ?? 'all'} range=${range.name}',
    operation: () => _AndroidHealthConnectJniCore(
      this,
    ).readObservationRange(kind: kind, range: range),
    onSuccess: (page) =>
        'HealthConnectRepository.readObservationRange completed '
        'items=${page.observations.length}',
  );

  @override
  Future<void> upsertProfile(LocalPatientProfile profile) => _runLoggedVoid(
    action: 'upsertProfile',
    details: 'profileId=${profile.id}',
    operation: () =>
        _AndroidHealthConnectJniPatient(this).upsertProfile(profile),
  );

  @override
  Future<void> deleteProfile(LocalPatientProfile profile) => _runLoggedVoid(
    action: 'deleteProfile',
    details: 'profileId=${profile.id}',
    operation: () =>
        _AndroidHealthConnectJniPatient(this).deleteProfile(profile),
  );

  @override
  Future<void> createObservation(HealthObservationInput input) =>
      _runLoggedVoid(
        action: 'createObservation',
        details: 'type=${input.type.name} recordId=${input.recordId ?? 'new'}',
        operation: () =>
            _AndroidHealthConnectJniObservations(this).createObservation(input),
      );

  @override
  Future<void> updateObservation(HealthObservationInput input) =>
      _runLoggedVoid(
        action: 'updateObservation',
        details:
            'type=${input.type.name} recordId=${input.recordId ?? 'missing'}',
        operation: () =>
            _AndroidHealthConnectJniObservations(this).updateObservation(input),
      );

  @override
  Future<void> deleteObservation(ObservationSummary observation) =>
      _runLoggedVoid(
        action: 'deleteObservation',
        details: 'observationId=${observation.id} kind=${observation.kind}',
        operation: () => _AndroidHealthConnectJniObservations(
          this,
        ).deleteObservation(observation),
      );

  @override
  Future<bool> requestPermissions() => _runLogged(
    action: 'requestPermissions',
    operation: () =>
        _AndroidHealthConnectJniPermissions(this).requestPermissions(),
    onSuccess: (opened) =>
        'HealthConnectRepository.requestPermissions completed opened=$opened',
  );

  @override
  Future<bool> openProviderSettings() => _runLogged(
    action: 'openProviderSettings',
    operation: () =>
        _AndroidHealthConnectJniPermissions(this).openProviderSettings(),
    onSuccess: (opened) =>
        'HealthConnectRepository.openProviderSettings completed opened=$opened',
  );

  Future<T> _runLogged<T>({
    required String action,
    required Future<T> Function() operation,
    String? details,
    String? Function(T result)? onSuccess,
  }) async {
    logger.d(
      'HealthConnectRepository.$action started${_formatLogDetails(details)}',
    );

    late final T result;

    try {
      result = await operation();
    } catch (error, stackTrace) {
      logger.e(
        'HealthConnectRepository.$action failed${_formatLogDetails(details)}',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }

    final successMessage = onSuccess?.call(result);

    if (successMessage == null || successMessage.isEmpty) {
      logger.i('HealthConnectRepository.$action completed');
    } else {
      logger.i(successMessage);
    }
    return result;
  }

  Future<void> _runLoggedVoid({
    required String action,
    required Future<void> Function() operation,
    String? details,
  }) async {
    logger.d(
      'HealthConnectRepository.$action started${_formatLogDetails(details)}',
    );

    try {
      await operation();
    } catch (error, stackTrace) {
      logger.e(
        'HealthConnectRepository.$action failed${_formatLogDetails(details)}',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }

    logger.i(
      'HealthConnectRepository.$action completed${_formatLogDetails(details)}',
    );
  }

  String _formatLogDetails(String? details) {
    if (details == null || details.isEmpty) {
      return '';
    }
    return ' [$details]';
  }
}

final class MedicalDataSource {
  MedicalDataSource(this.raw);

  final gen.MedicalDataSource raw;

  String get id => raw.id.toDartString(releaseOriginal: true);

  void release() => raw.release();
}

enum _RecordType {
  steps(
    javaClassName: 'androidx/health/connect/client/records/StepsRecord',
    recordTypeLabel: 'steps',
  ),
  weight(
    javaClassName: 'androidx/health/connect/client/records/WeightRecord',
    recordTypeLabel: 'weight',
  ),
  height(
    javaClassName: 'androidx/health/connect/client/records/HeightRecord',
    recordTypeLabel: 'height',
  ),
  bloodGlucose(
    javaClassName: 'androidx/health/connect/client/records/BloodGlucoseRecord',
    recordTypeLabel: 'blood-glucose',
  ),
  bloodPressure(
    javaClassName: 'androidx/health/connect/client/records/BloodPressureRecord',
    recordTypeLabel: 'blood-pressure',
  ),
  heartRate(
    javaClassName: 'androidx/health/connect/client/records/HeartRateRecord',
    recordTypeLabel: 'heart-rate',
  );

  const _RecordType({
    required this.javaClassName,
    required this.recordTypeLabel,
  });

  final String javaClassName;
  final String recordTypeLabel;

  JObject get kClass => HealthConnectPlatformJni.recordKClass(javaClassName);
}

String _numberString(double value) => formatNumericString(value);
