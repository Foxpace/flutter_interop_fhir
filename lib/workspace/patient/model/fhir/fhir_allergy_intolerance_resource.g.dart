// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fhir_allergy_intolerance_resource.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FhirAllergyIntoleranceResource _$FhirAllergyIntoleranceResourceFromJson(
  Map<String, dynamic> json,
) => _FhirAllergyIntoleranceResource(
  resourceType: json['resourceType'] as String,
  id: json['id'] as String,
  patient: FhirPatientReference.fromJson(
    json['patient'] as Map<String, dynamic>,
  ),
  code: FhirPlainCodeableConcept.fromJson(json['code'] as Map<String, dynamic>),
  recordedDate: json['recordedDate'] as String,
);

Map<String, dynamic> _$FhirAllergyIntoleranceResourceToJson(
  _FhirAllergyIntoleranceResource instance,
) => <String, dynamic>{
  'resourceType': instance.resourceType,
  'id': instance.id,
  'patient': instance.patient.toJson(),
  'code': instance.code.toJson(),
  'recordedDate': instance.recordedDate,
};

_FhirPatientReference _$FhirPatientReferenceFromJson(
  Map<String, dynamic> json,
) => _FhirPatientReference(reference: json['reference'] as String);

Map<String, dynamic> _$FhirPatientReferenceToJson(
  _FhirPatientReference instance,
) => <String, dynamic>{'reference': instance.reference};

_FhirPlainCodeableConcept _$FhirPlainCodeableConceptFromJson(
  Map<String, dynamic> json,
) => _FhirPlainCodeableConcept(text: json['text'] as String);

Map<String, dynamic> _$FhirPlainCodeableConceptToJson(
  _FhirPlainCodeableConcept instance,
) => <String, dynamic>{'text': instance.text};
