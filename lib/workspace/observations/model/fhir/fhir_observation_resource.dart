import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/app/ui/formatters/number_formatter.dart';
import 'package:flutter_interop_fhir/workspace/observations/model/observation_summary.dart';

part 'fhir_observation_resource.freezed.dart';
part 'fhir_observation_resource.g.dart';

@freezed
abstract class FhirObservationResource with _$FhirObservationResource {
  const FhirObservationResource._();

  const factory FhirObservationResource({
    required String resourceType,
    String? id,
    String? status,
    FhirCodeableConcept? code,
    @Default(<FhirCodeableConcept>[]) List<FhirCodeableConcept> category,
    String? effectiveDateTime,
    String? issued,
    String? effectiveInstant,
    FhirQuantity? valueQuantity,
    @Default(<FhirObservationComponent>[])
    List<FhirObservationComponent> component,
    String? valueString,
    int? valueInteger,
    bool? valueBoolean,
    FhirCodeableConcept? valueCodeableConcept,
    @Default(<FhirNote>[]) List<FhirNote> note,
    FhirReference? subject,
  }) = _FhirObservationResource;

  factory FhirObservationResource.fromJson(Map<String, dynamic> json) =>
      _$FhirObservationResourceFromJson(json);

  factory FhirObservationResource.fromSummary({
    required ObservationSummary summary,
    required String? patientId,
  }) {
    final numericValue = num.tryParse(summary.value);
    return FhirObservationResource(
      resourceType: 'Observation',
      id: summary.id,
      status: summary.status ?? 'final',
      code: FhirCodeableConcept(text: summary.title),
      category: [
        FhirCodeableConcept(text: summary.category ?? summary.kind.wireValue),
      ],
      effectiveDateTime: summary.effectiveAt?.toIso8601String(),
      note: summary.sourceId == null
          ? const []
          : [FhirNote(text: 'Source: ${summary.sourceId}')],
      subject: patientId == null || patientId.isEmpty
          ? null
          : FhirReference(reference: 'Patient/$patientId'),
      valueQuantity: numericValue == null
          ? null
          : FhirQuantity(value: numericValue.toDouble(), unit: summary.unit),
      valueString: numericValue == null ? summary.displayValue : null,
    );
  }

  String get title => code?.label ?? 'Observation';

  String? get categoryLabel => category.isEmpty ? null : category.first.label;

  DateTime? get effectiveAt {
    final text = effectiveDateTime ?? issued ?? effectiveInstant;
    if (text == null || text.isEmpty) {
      return null;
    }
    return DateTime.tryParse(text);
  }

  (String, String?)? get observationValue {
    if (valueQuantity?.value != null) {
      return (formatNumericString(valueQuantity!.value!), valueQuantity?.unit);
    }
    if (component.isNotEmpty) {
      final values = component
          .map((item) => item.valueQuantity)
          .whereType<FhirQuantity>()
          .where((item) => item.value != null)
          .toList(growable: false);
      if (values.isNotEmpty) {
        return (
          values.map((item) => formatNumericString(item.value!)).join('/'),
          values.first.unit,
        );
      }
    }
    if (valueString != null && valueString!.isNotEmpty) {
      return (valueString!, null);
    }
    if (valueInteger != null) {
      return (valueInteger.toString(), null);
    }
    if (valueBoolean != null) {
      return (valueBoolean.toString(), null);
    }
    final label = valueCodeableConcept?.label;
    if (label != null && label.isNotEmpty) {
      return (label, null);
    }
    return null;
  }

  (double?, double?) get numericValues {
    if (valueQuantity?.value != null) {
      return (valueQuantity!.value, null);
    }
    if (component.isNotEmpty) {
      final values = component
          .map((item) => item.valueQuantity?.value)
          .whereType<double>()
          .toList(growable: false);
      if (values.isNotEmpty) {
        return (values.first, values.length > 1 ? values[1] : null);
      }
    }
    if (valueInteger != null) {
      return (valueInteger!.toDouble(), null);
    }
    return (null, null);
  }
}

@freezed
abstract class FhirCodeableConcept with _$FhirCodeableConcept {
  const FhirCodeableConcept._();

  const factory FhirCodeableConcept({
    String? text,
    @Default(<FhirCoding>[]) List<FhirCoding> coding,
  }) = _FhirCodeableConcept;

  factory FhirCodeableConcept.fromJson(Map<String, dynamic> json) =>
      _$FhirCodeableConceptFromJson(json);

  String? get label {
    if (text != null && text!.isNotEmpty) {
      return text;
    }
    if (coding.isEmpty) {
      return null;
    }
    return coding.first.display ?? coding.first.code;
  }
}

@freezed
abstract class FhirCoding with _$FhirCoding {
  const factory FhirCoding({String? display, String? code}) = _FhirCoding;

  factory FhirCoding.fromJson(Map<String, dynamic> json) =>
      _$FhirCodingFromJson(json);
}

@freezed
abstract class FhirQuantity with _$FhirQuantity {
  const factory FhirQuantity({double? value, String? unit}) = _FhirQuantity;

  factory FhirQuantity.fromJson(Map<String, dynamic> json) =>
      _$FhirQuantityFromJson(json);
}

@freezed
abstract class FhirObservationComponent with _$FhirObservationComponent {
  const factory FhirObservationComponent({FhirQuantity? valueQuantity}) =
      _FhirObservationComponent;

  factory FhirObservationComponent.fromJson(Map<String, dynamic> json) =>
      _$FhirObservationComponentFromJson(json);
}

@freezed
abstract class FhirNote with _$FhirNote {
  const factory FhirNote({required String text}) = _FhirNote;

  factory FhirNote.fromJson(Map<String, dynamic> json) =>
      _$FhirNoteFromJson(json);
}

@freezed
abstract class FhirReference with _$FhirReference {
  const factory FhirReference({required String reference}) = _FhirReference;

  factory FhirReference.fromJson(Map<String, dynamic> json) =>
      _$FhirReferenceFromJson(json);
}
