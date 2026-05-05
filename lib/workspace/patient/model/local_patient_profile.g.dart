// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_patient_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocalPatientProfile _$LocalPatientProfileFromJson(Map<String, dynamic> json) =>
    _LocalPatientProfile(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      dataSourceId: json['dataSourceId'] as String?,
      patientResourceId: json['patientResourceId'] as String?,
      gender: json['gender'] as String?,
      birthDate: json['birthDate'] as String?,
      allergyResourceIds:
          (json['allergyResourceIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      medicationResourceIds:
          (json['medicationResourceIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      allergies:
          (json['allergies'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      medications:
          (json['medications'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$LocalPatientProfileToJson(
  _LocalPatientProfile instance,
) => <String, dynamic>{
  'id': instance.id,
  'displayName': instance.displayName,
  'updatedAt': instance.updatedAt.toIso8601String(),
  'dataSourceId': instance.dataSourceId,
  'patientResourceId': instance.patientResourceId,
  'gender': instance.gender,
  'birthDate': instance.birthDate,
  'allergyResourceIds': instance.allergyResourceIds,
  'medicationResourceIds': instance.medicationResourceIds,
  'allergies': instance.allergies,
  'medications': instance.medications,
};
