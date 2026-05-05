import 'package:freezed_annotation/freezed_annotation.dart';

part 'fhir_allergy_intolerance_resource.freezed.dart';
part 'fhir_allergy_intolerance_resource.g.dart';

@freezed
abstract class FhirAllergyIntoleranceResource
    with _$FhirAllergyIntoleranceResource {
  const factory FhirAllergyIntoleranceResource({
    required String resourceType,
    required String id,
    required FhirPatientReference patient,
    required FhirPlainCodeableConcept code,
    required String recordedDate,
  }) = _FhirAllergyIntoleranceResource;

  factory FhirAllergyIntoleranceResource.fromJson(Map<String, dynamic> json) =>
      _$FhirAllergyIntoleranceResourceFromJson(json);
}

@freezed
abstract class FhirPatientReference with _$FhirPatientReference {
  const factory FhirPatientReference({required String reference}) =
      _FhirPatientReference;

  factory FhirPatientReference.fromJson(Map<String, dynamic> json) =>
      _$FhirPatientReferenceFromJson(json);
}

@freezed
abstract class FhirPlainCodeableConcept with _$FhirPlainCodeableConcept {
  const factory FhirPlainCodeableConcept({required String text}) =
      _FhirPlainCodeableConcept;

  factory FhirPlainCodeableConcept.fromJson(Map<String, dynamic> json) =>
      _$FhirPlainCodeableConceptFromJson(json);
}
