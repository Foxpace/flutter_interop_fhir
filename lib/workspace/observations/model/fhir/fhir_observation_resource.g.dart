// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fhir_observation_resource.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FhirObservationResource _$FhirObservationResourceFromJson(
  Map<String, dynamic> json,
) => _FhirObservationResource(
  resourceType: json['resourceType'] as String,
  id: json['id'] as String?,
  status: json['status'] as String?,
  code: json['code'] == null
      ? null
      : FhirCodeableConcept.fromJson(json['code'] as Map<String, dynamic>),
  category:
      (json['category'] as List<dynamic>?)
          ?.map((e) => FhirCodeableConcept.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FhirCodeableConcept>[],
  effectiveDateTime: json['effectiveDateTime'] as String?,
  issued: json['issued'] as String?,
  effectiveInstant: json['effectiveInstant'] as String?,
  valueQuantity: json['valueQuantity'] == null
      ? null
      : FhirQuantity.fromJson(json['valueQuantity'] as Map<String, dynamic>),
  component:
      (json['component'] as List<dynamic>?)
          ?.map(
            (e) => FhirObservationComponent.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <FhirObservationComponent>[],
  valueString: json['valueString'] as String?,
  valueInteger: (json['valueInteger'] as num?)?.toInt(),
  valueBoolean: json['valueBoolean'] as bool?,
  valueCodeableConcept: json['valueCodeableConcept'] == null
      ? null
      : FhirCodeableConcept.fromJson(
          json['valueCodeableConcept'] as Map<String, dynamic>,
        ),
  note:
      (json['note'] as List<dynamic>?)
          ?.map((e) => FhirNote.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FhirNote>[],
  subject: json['subject'] == null
      ? null
      : FhirReference.fromJson(json['subject'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FhirObservationResourceToJson(
  _FhirObservationResource instance,
) => <String, dynamic>{
  'resourceType': instance.resourceType,
  'id': instance.id,
  'status': instance.status,
  'code': instance.code?.toJson(),
  'category': instance.category.map((e) => e.toJson()).toList(),
  'effectiveDateTime': instance.effectiveDateTime,
  'issued': instance.issued,
  'effectiveInstant': instance.effectiveInstant,
  'valueQuantity': instance.valueQuantity?.toJson(),
  'component': instance.component.map((e) => e.toJson()).toList(),
  'valueString': instance.valueString,
  'valueInteger': instance.valueInteger,
  'valueBoolean': instance.valueBoolean,
  'valueCodeableConcept': instance.valueCodeableConcept?.toJson(),
  'note': instance.note.map((e) => e.toJson()).toList(),
  'subject': instance.subject?.toJson(),
};

_FhirCodeableConcept _$FhirCodeableConceptFromJson(Map<String, dynamic> json) =>
    _FhirCodeableConcept(
      text: json['text'] as String?,
      coding:
          (json['coding'] as List<dynamic>?)
              ?.map((e) => FhirCoding.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FhirCoding>[],
    );

Map<String, dynamic> _$FhirCodeableConceptToJson(
  _FhirCodeableConcept instance,
) => <String, dynamic>{
  'text': instance.text,
  'coding': instance.coding.map((e) => e.toJson()).toList(),
};

_FhirCoding _$FhirCodingFromJson(Map<String, dynamic> json) => _FhirCoding(
  display: json['display'] as String?,
  code: json['code'] as String?,
);

Map<String, dynamic> _$FhirCodingToJson(_FhirCoding instance) =>
    <String, dynamic>{'display': instance.display, 'code': instance.code};

_FhirQuantity _$FhirQuantityFromJson(Map<String, dynamic> json) =>
    _FhirQuantity(
      value: (json['value'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
    );

Map<String, dynamic> _$FhirQuantityToJson(_FhirQuantity instance) =>
    <String, dynamic>{'value': instance.value, 'unit': instance.unit};

_FhirObservationComponent _$FhirObservationComponentFromJson(
  Map<String, dynamic> json,
) => _FhirObservationComponent(
  valueQuantity: json['valueQuantity'] == null
      ? null
      : FhirQuantity.fromJson(json['valueQuantity'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FhirObservationComponentToJson(
  _FhirObservationComponent instance,
) => <String, dynamic>{'valueQuantity': instance.valueQuantity?.toJson()};

_FhirNote _$FhirNoteFromJson(Map<String, dynamic> json) =>
    _FhirNote(text: json['text'] as String);

Map<String, dynamic> _$FhirNoteToJson(_FhirNote instance) => <String, dynamic>{
  'text': instance.text,
};

_FhirReference _$FhirReferenceFromJson(Map<String, dynamic> json) =>
    _FhirReference(reference: json['reference'] as String);

Map<String, dynamic> _$FhirReferenceToJson(_FhirReference instance) =>
    <String, dynamic>{'reference': instance.reference};
