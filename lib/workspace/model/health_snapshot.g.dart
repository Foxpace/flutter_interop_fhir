// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthSnapshot _$HealthSnapshotFromJson(Map<String, dynamic> json) =>
    _HealthSnapshot(
      fhirVersion: json['fhirVersion'] as String,
      lastSyncedAt: DateTime.parse(json['lastSyncedAt'] as String),
      patients:
          (json['patients'] as List<dynamic>?)
              ?.map((e) => PatientSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PatientSummary>[],
      observations:
          (json['observations'] as List<dynamic>?)
              ?.map(
                (e) => ObservationSummary.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ObservationSummary>[],
    );

Map<String, dynamic> _$HealthSnapshotToJson(_HealthSnapshot instance) =>
    <String, dynamic>{
      'fhirVersion': instance.fhirVersion,
      'lastSyncedAt': instance.lastSyncedAt.toIso8601String(),
      'patients': instance.patients.map((e) => e.toJson()).toList(),
      'observations': instance.observations.map((e) => e.toJson()).toList(),
    };
