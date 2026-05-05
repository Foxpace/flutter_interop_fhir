import 'package:freezed_annotation/freezed_annotation.dart';

part 'fhir_medication_statement_resource.freezed.dart';
part 'fhir_medication_statement_resource.g.dart';

@freezed
abstract class FhirMedicationStatementResource
    with _$FhirMedicationStatementResource {
  const factory FhirMedicationStatementResource({
    required String resourceType,
    required String id,
    required FhirMedicationReference subject,
    required FhirMedicationCodeableConcept medicationCodeableConcept,
    required String status,
    required String dateAsserted,
  }) = _FhirMedicationStatementResource;

  factory FhirMedicationStatementResource.fromJson(Map<String, dynamic> json) =>
      _$FhirMedicationStatementResourceFromJson(json);
}

@freezed
abstract class FhirMedicationReference with _$FhirMedicationReference {
  const factory FhirMedicationReference({required String reference}) =
      _FhirMedicationReference;

  factory FhirMedicationReference.fromJson(Map<String, dynamic> json) =>
      _$FhirMedicationReferenceFromJson(json);
}

@freezed
abstract class FhirMedicationCodeableConcept
    with _$FhirMedicationCodeableConcept {
  const factory FhirMedicationCodeableConcept({required String text}) =
      _FhirMedicationCodeableConcept;

  factory FhirMedicationCodeableConcept.fromJson(Map<String, dynamic> json) =>
      _$FhirMedicationCodeableConceptFromJson(json);
}
