// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_observation_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthObservationInput _$HealthObservationInputFromJson(
  Map<String, dynamic> json,
) => _HealthObservationInput(
  type: $enumDecode(_$HealthObservationRecordTypeEnumMap, json['type']),
  effectiveAt: DateTime.parse(json['effectiveAt'] as String),
  primaryValue: (json['primaryValue'] as num).toDouble(),
  recordId: json['recordId'] as String?,
  startAt: json['startAt'] == null
      ? null
      : DateTime.parse(json['startAt'] as String),
  endAt: json['endAt'] == null ? null : DateTime.parse(json['endAt'] as String),
  secondaryValue: (json['secondaryValue'] as num?)?.toDouble(),
);

Map<String, dynamic> _$HealthObservationInputToJson(
  _HealthObservationInput instance,
) => <String, dynamic>{
  'type': _$HealthObservationRecordTypeEnumMap[instance.type]!,
  'effectiveAt': instance.effectiveAt.toIso8601String(),
  'primaryValue': instance.primaryValue,
  'recordId': instance.recordId,
  'startAt': instance.startAt?.toIso8601String(),
  'endAt': instance.endAt?.toIso8601String(),
  'secondaryValue': instance.secondaryValue,
};

const _$HealthObservationRecordTypeEnumMap = {
  HealthObservationRecordType.steps: 'steps',
  HealthObservationRecordType.weight: 'weight',
  HealthObservationRecordType.height: 'height',
  HealthObservationRecordType.bloodGlucose: 'bloodGlucose',
  HealthObservationRecordType.bloodPressure: 'bloodPressure',
  HealthObservationRecordType.heartRate: 'heartRate',
};
