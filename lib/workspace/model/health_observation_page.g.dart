// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_observation_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthObservationPage _$HealthObservationPageFromJson(
  Map<String, dynamic> json,
) => _HealthObservationPage(
  availability: HealthAvailability.fromJson(
    json['availability'] as Map<String, dynamic>,
  ),
  fhirVersion: json['fhirVersion'] as String,
  lastSyncedAt: DateTime.parse(json['lastSyncedAt'] as String),
  observations:
      (json['observations'] as List<dynamic>?)
          ?.map((e) => ObservationSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ObservationSummary>[],
);

Map<String, dynamic> _$HealthObservationPageToJson(
  _HealthObservationPage instance,
) => <String, dynamic>{
  'availability': instance.availability.toJson(),
  'fhirVersion': instance.fhirVersion,
  'lastSyncedAt': instance.lastSyncedAt.toIso8601String(),
  'observations': instance.observations.map((e) => e.toJson()).toList(),
};
