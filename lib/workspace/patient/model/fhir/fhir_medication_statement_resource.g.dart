// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fhir_medication_statement_resource.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FhirMedicationStatementResource _$FhirMedicationStatementResourceFromJson(
  Map<String, dynamic> json,
) => _FhirMedicationStatementResource(
  resourceType: json['resourceType'] as String,
  id: json['id'] as String,
  subject: FhirMedicationReference.fromJson(
    json['subject'] as Map<String, dynamic>,
  ),
  medicationCodeableConcept: FhirMedicationCodeableConcept.fromJson(
    json['medicationCodeableConcept'] as Map<String, dynamic>,
  ),
  status: json['status'] as String,
  dateAsserted: json['dateAsserted'] as String,
);

Map<String, dynamic> _$FhirMedicationStatementResourceToJson(
  _FhirMedicationStatementResource instance,
) => <String, dynamic>{
  'resourceType': instance.resourceType,
  'id': instance.id,
  'subject': instance.subject.toJson(),
  'medicationCodeableConcept': instance.medicationCodeableConcept.toJson(),
  'status': instance.status,
  'dateAsserted': instance.dateAsserted,
};

_FhirMedicationReference _$FhirMedicationReferenceFromJson(
  Map<String, dynamic> json,
) => _FhirMedicationReference(reference: json['reference'] as String);

Map<String, dynamic> _$FhirMedicationReferenceToJson(
  _FhirMedicationReference instance,
) => <String, dynamic>{'reference': instance.reference};

_FhirMedicationCodeableConcept _$FhirMedicationCodeableConceptFromJson(
  Map<String, dynamic> json,
) => _FhirMedicationCodeableConcept(text: json['text'] as String);

Map<String, dynamic> _$FhirMedicationCodeableConceptToJson(
  _FhirMedicationCodeableConcept instance,
) => <String, dynamic>{'text': instance.text};
