// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fhir_medication_statement_resource.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FhirMedicationStatementResource {

 String get resourceType; String get id; FhirMedicationReference get subject; FhirMedicationCodeableConcept get medicationCodeableConcept; String get status; String get dateAsserted;
/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirMedicationStatementResourceCopyWith<FhirMedicationStatementResource> get copyWith => _$FhirMedicationStatementResourceCopyWithImpl<FhirMedicationStatementResource>(this as FhirMedicationStatementResource, _$identity);

  /// Serializes this FhirMedicationStatementResource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirMedicationStatementResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.medicationCodeableConcept, medicationCodeableConcept) || other.medicationCodeableConcept == medicationCodeableConcept)&&(identical(other.status, status) || other.status == status)&&(identical(other.dateAsserted, dateAsserted) || other.dateAsserted == dateAsserted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,subject,medicationCodeableConcept,status,dateAsserted);

@override
String toString() {
  return 'FhirMedicationStatementResource(resourceType: $resourceType, id: $id, subject: $subject, medicationCodeableConcept: $medicationCodeableConcept, status: $status, dateAsserted: $dateAsserted)';
}


}

/// @nodoc
abstract mixin class $FhirMedicationStatementResourceCopyWith<$Res>  {
  factory $FhirMedicationStatementResourceCopyWith(FhirMedicationStatementResource value, $Res Function(FhirMedicationStatementResource) _then) = _$FhirMedicationStatementResourceCopyWithImpl;
@useResult
$Res call({
 String resourceType, String id, FhirMedicationReference subject, FhirMedicationCodeableConcept medicationCodeableConcept, String status, String dateAsserted
});


$FhirMedicationReferenceCopyWith<$Res> get subject;$FhirMedicationCodeableConceptCopyWith<$Res> get medicationCodeableConcept;

}
/// @nodoc
class _$FhirMedicationStatementResourceCopyWithImpl<$Res>
    implements $FhirMedicationStatementResourceCopyWith<$Res> {
  _$FhirMedicationStatementResourceCopyWithImpl(this._self, this._then);

  final FhirMedicationStatementResource _self;
  final $Res Function(FhirMedicationStatementResource) _then;

/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resourceType = null,Object? id = null,Object? subject = null,Object? medicationCodeableConcept = null,Object? status = null,Object? dateAsserted = null,}) {
  return _then(_self.copyWith(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as FhirMedicationReference,medicationCodeableConcept: null == medicationCodeableConcept ? _self.medicationCodeableConcept : medicationCodeableConcept // ignore: cast_nullable_to_non_nullable
as FhirMedicationCodeableConcept,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dateAsserted: null == dateAsserted ? _self.dateAsserted : dateAsserted // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirMedicationReferenceCopyWith<$Res> get subject {
  
  return $FhirMedicationReferenceCopyWith<$Res>(_self.subject, (value) {
    return _then(_self.copyWith(subject: value));
  });
}/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirMedicationCodeableConceptCopyWith<$Res> get medicationCodeableConcept {
  
  return $FhirMedicationCodeableConceptCopyWith<$Res>(_self.medicationCodeableConcept, (value) {
    return _then(_self.copyWith(medicationCodeableConcept: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _FhirMedicationStatementResource implements FhirMedicationStatementResource {
  const _FhirMedicationStatementResource({required this.resourceType, required this.id, required this.subject, required this.medicationCodeableConcept, required this.status, required this.dateAsserted});
  factory _FhirMedicationStatementResource.fromJson(Map<String, dynamic> json) => _$FhirMedicationStatementResourceFromJson(json);

@override final  String resourceType;
@override final  String id;
@override final  FhirMedicationReference subject;
@override final  FhirMedicationCodeableConcept medicationCodeableConcept;
@override final  String status;
@override final  String dateAsserted;

/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirMedicationStatementResourceCopyWith<_FhirMedicationStatementResource> get copyWith => __$FhirMedicationStatementResourceCopyWithImpl<_FhirMedicationStatementResource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirMedicationStatementResourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirMedicationStatementResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.medicationCodeableConcept, medicationCodeableConcept) || other.medicationCodeableConcept == medicationCodeableConcept)&&(identical(other.status, status) || other.status == status)&&(identical(other.dateAsserted, dateAsserted) || other.dateAsserted == dateAsserted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,subject,medicationCodeableConcept,status,dateAsserted);

@override
String toString() {
  return 'FhirMedicationStatementResource(resourceType: $resourceType, id: $id, subject: $subject, medicationCodeableConcept: $medicationCodeableConcept, status: $status, dateAsserted: $dateAsserted)';
}


}

/// @nodoc
abstract mixin class _$FhirMedicationStatementResourceCopyWith<$Res> implements $FhirMedicationStatementResourceCopyWith<$Res> {
  factory _$FhirMedicationStatementResourceCopyWith(_FhirMedicationStatementResource value, $Res Function(_FhirMedicationStatementResource) _then) = __$FhirMedicationStatementResourceCopyWithImpl;
@override @useResult
$Res call({
 String resourceType, String id, FhirMedicationReference subject, FhirMedicationCodeableConcept medicationCodeableConcept, String status, String dateAsserted
});


@override $FhirMedicationReferenceCopyWith<$Res> get subject;@override $FhirMedicationCodeableConceptCopyWith<$Res> get medicationCodeableConcept;

}
/// @nodoc
class __$FhirMedicationStatementResourceCopyWithImpl<$Res>
    implements _$FhirMedicationStatementResourceCopyWith<$Res> {
  __$FhirMedicationStatementResourceCopyWithImpl(this._self, this._then);

  final _FhirMedicationStatementResource _self;
  final $Res Function(_FhirMedicationStatementResource) _then;

/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resourceType = null,Object? id = null,Object? subject = null,Object? medicationCodeableConcept = null,Object? status = null,Object? dateAsserted = null,}) {
  return _then(_FhirMedicationStatementResource(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as FhirMedicationReference,medicationCodeableConcept: null == medicationCodeableConcept ? _self.medicationCodeableConcept : medicationCodeableConcept // ignore: cast_nullable_to_non_nullable
as FhirMedicationCodeableConcept,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dateAsserted: null == dateAsserted ? _self.dateAsserted : dateAsserted // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirMedicationReferenceCopyWith<$Res> get subject {
  
  return $FhirMedicationReferenceCopyWith<$Res>(_self.subject, (value) {
    return _then(_self.copyWith(subject: value));
  });
}/// Create a copy of FhirMedicationStatementResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirMedicationCodeableConceptCopyWith<$Res> get medicationCodeableConcept {
  
  return $FhirMedicationCodeableConceptCopyWith<$Res>(_self.medicationCodeableConcept, (value) {
    return _then(_self.copyWith(medicationCodeableConcept: value));
  });
}
}


/// @nodoc
mixin _$FhirMedicationReference {

 String get reference;
/// Create a copy of FhirMedicationReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirMedicationReferenceCopyWith<FhirMedicationReference> get copyWith => _$FhirMedicationReferenceCopyWithImpl<FhirMedicationReference>(this as FhirMedicationReference, _$identity);

  /// Serializes this FhirMedicationReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirMedicationReference&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reference);

@override
String toString() {
  return 'FhirMedicationReference(reference: $reference)';
}


}

/// @nodoc
abstract mixin class $FhirMedicationReferenceCopyWith<$Res>  {
  factory $FhirMedicationReferenceCopyWith(FhirMedicationReference value, $Res Function(FhirMedicationReference) _then) = _$FhirMedicationReferenceCopyWithImpl;
@useResult
$Res call({
 String reference
});




}
/// @nodoc
class _$FhirMedicationReferenceCopyWithImpl<$Res>
    implements $FhirMedicationReferenceCopyWith<$Res> {
  _$FhirMedicationReferenceCopyWithImpl(this._self, this._then);

  final FhirMedicationReference _self;
  final $Res Function(FhirMedicationReference) _then;

/// Create a copy of FhirMedicationReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reference = null,}) {
  return _then(_self.copyWith(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _FhirMedicationReference implements FhirMedicationReference {
  const _FhirMedicationReference({required this.reference});
  factory _FhirMedicationReference.fromJson(Map<String, dynamic> json) => _$FhirMedicationReferenceFromJson(json);

@override final  String reference;

/// Create a copy of FhirMedicationReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirMedicationReferenceCopyWith<_FhirMedicationReference> get copyWith => __$FhirMedicationReferenceCopyWithImpl<_FhirMedicationReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirMedicationReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirMedicationReference&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reference);

@override
String toString() {
  return 'FhirMedicationReference(reference: $reference)';
}


}

/// @nodoc
abstract mixin class _$FhirMedicationReferenceCopyWith<$Res> implements $FhirMedicationReferenceCopyWith<$Res> {
  factory _$FhirMedicationReferenceCopyWith(_FhirMedicationReference value, $Res Function(_FhirMedicationReference) _then) = __$FhirMedicationReferenceCopyWithImpl;
@override @useResult
$Res call({
 String reference
});




}
/// @nodoc
class __$FhirMedicationReferenceCopyWithImpl<$Res>
    implements _$FhirMedicationReferenceCopyWith<$Res> {
  __$FhirMedicationReferenceCopyWithImpl(this._self, this._then);

  final _FhirMedicationReference _self;
  final $Res Function(_FhirMedicationReference) _then;

/// Create a copy of FhirMedicationReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reference = null,}) {
  return _then(_FhirMedicationReference(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FhirMedicationCodeableConcept {

 String get text;
/// Create a copy of FhirMedicationCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirMedicationCodeableConceptCopyWith<FhirMedicationCodeableConcept> get copyWith => _$FhirMedicationCodeableConceptCopyWithImpl<FhirMedicationCodeableConcept>(this as FhirMedicationCodeableConcept, _$identity);

  /// Serializes this FhirMedicationCodeableConcept to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirMedicationCodeableConcept&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FhirMedicationCodeableConcept(text: $text)';
}


}

/// @nodoc
abstract mixin class $FhirMedicationCodeableConceptCopyWith<$Res>  {
  factory $FhirMedicationCodeableConceptCopyWith(FhirMedicationCodeableConcept value, $Res Function(FhirMedicationCodeableConcept) _then) = _$FhirMedicationCodeableConceptCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$FhirMedicationCodeableConceptCopyWithImpl<$Res>
    implements $FhirMedicationCodeableConceptCopyWith<$Res> {
  _$FhirMedicationCodeableConceptCopyWithImpl(this._self, this._then);

  final FhirMedicationCodeableConcept _self;
  final $Res Function(FhirMedicationCodeableConcept) _then;

/// Create a copy of FhirMedicationCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _FhirMedicationCodeableConcept implements FhirMedicationCodeableConcept {
  const _FhirMedicationCodeableConcept({required this.text});
  factory _FhirMedicationCodeableConcept.fromJson(Map<String, dynamic> json) => _$FhirMedicationCodeableConceptFromJson(json);

@override final  String text;

/// Create a copy of FhirMedicationCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirMedicationCodeableConceptCopyWith<_FhirMedicationCodeableConcept> get copyWith => __$FhirMedicationCodeableConceptCopyWithImpl<_FhirMedicationCodeableConcept>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirMedicationCodeableConceptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirMedicationCodeableConcept&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FhirMedicationCodeableConcept(text: $text)';
}


}

/// @nodoc
abstract mixin class _$FhirMedicationCodeableConceptCopyWith<$Res> implements $FhirMedicationCodeableConceptCopyWith<$Res> {
  factory _$FhirMedicationCodeableConceptCopyWith(_FhirMedicationCodeableConcept value, $Res Function(_FhirMedicationCodeableConcept) _then) = __$FhirMedicationCodeableConceptCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$FhirMedicationCodeableConceptCopyWithImpl<$Res>
    implements _$FhirMedicationCodeableConceptCopyWith<$Res> {
  __$FhirMedicationCodeableConceptCopyWithImpl(this._self, this._then);

  final _FhirMedicationCodeableConcept _self;
  final $Res Function(_FhirMedicationCodeableConcept) _then;

/// Create a copy of FhirMedicationCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_FhirMedicationCodeableConcept(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
