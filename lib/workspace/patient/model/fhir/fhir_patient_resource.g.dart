// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fhir_patient_resource.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FhirPatientResource _$FhirPatientResourceFromJson(Map<String, dynamic> json) =>
    _FhirPatientResource(
      resourceType: json['resourceType'] as String,
      id: json['id'] as String?,
      gender: json['gender'] as String?,
      birthDate: json['birthDate'] as String?,
      name:
          (json['name'] as List<dynamic>?)
              ?.map((e) => FhirHumanName.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FhirHumanName>[],
    );

Map<String, dynamic> _$FhirPatientResourceToJson(
  _FhirPatientResource instance,
) => <String, dynamic>{
  'resourceType': instance.resourceType,
  'id': instance.id,
  'gender': instance.gender,
  'birthDate': instance.birthDate,
  'name': instance.name.map((e) => e.toJson()).toList(),
};

_FhirHumanName _$FhirHumanNameFromJson(Map<String, dynamic> json) =>
    _FhirHumanName(
      text: json['text'] as String?,
      given:
          (json['given'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      family: json['family'] as String?,
    );

Map<String, dynamic> _$FhirHumanNameToJson(_FhirHumanName instance) =>
    <String, dynamic>{
      'text': instance.text,
      'given': instance.given,
      'family': instance.family,
    };
