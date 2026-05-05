// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patient_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PatientSummary _$PatientSummaryFromJson(Map<String, dynamic> json) =>
    _PatientSummary(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      gender: json['gender'] as String?,
      birthDate: json['birthDate'] as String?,
    );

Map<String, dynamic> _$PatientSummaryToJson(_PatientSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
      'gender': instance.gender,
      'birthDate': instance.birthDate,
    };
