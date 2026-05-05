// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'observation_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ObservationSummary _$ObservationSummaryFromJson(
  Map<String, dynamic> json,
) => _ObservationSummary(
  id: json['id'] as String,
  title: json['title'] as String,
  value: json['value'] as String,
  kind: $enumDecode(_$ObservationKindEnumMap, json['kind']),
  unit: json['unit'] as String?,
  category: json['category'] as String?,
  status: json['status'] as String?,
  effectiveAt: json['effectiveAt'] == null
      ? null
      : DateTime.parse(json['effectiveAt'] as String),
  sourceId: json['sourceId'] as String?,
  fhirObservationJson: json['fhirObservationJson'] as String?,
  recordType: json['recordType'] as String?,
  recordId: json['recordId'] as String?,
  startAt: json['startAt'] == null
      ? null
      : DateTime.parse(json['startAt'] as String),
  endAt: json['endAt'] == null ? null : DateTime.parse(json['endAt'] as String),
  primaryNumericValue: (json['primaryNumericValue'] as num?)?.toDouble(),
  secondaryNumericValue: (json['secondaryNumericValue'] as num?)?.toDouble(),
  medicalResourceType: (json['medicalResourceType'] as num?)?.toInt(),
  medicalDataSourceId: json['medicalDataSourceId'] as String?,
);

Map<String, dynamic> _$ObservationSummaryToJson(_ObservationSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'value': instance.value,
      'kind': _$ObservationKindEnumMap[instance.kind]!,
      'unit': instance.unit,
      'category': instance.category,
      'status': instance.status,
      'effectiveAt': instance.effectiveAt?.toIso8601String(),
      'sourceId': instance.sourceId,
      'fhirObservationJson': instance.fhirObservationJson,
      'recordType': instance.recordType,
      'recordId': instance.recordId,
      'startAt': instance.startAt?.toIso8601String(),
      'endAt': instance.endAt?.toIso8601String(),
      'primaryNumericValue': instance.primaryNumericValue,
      'secondaryNumericValue': instance.secondaryNumericValue,
      'medicalResourceType': instance.medicalResourceType,
      'medicalDataSourceId': instance.medicalDataSourceId,
    };

const _$ObservationKindEnumMap = {
  ObservationKind.vitalSigns: 'vital-signs',
  ObservationKind.bodyMeasurement: 'body-measurement',
  ObservationKind.activity: 'activity',
  ObservationKind.laboratory: 'laboratory',
};
