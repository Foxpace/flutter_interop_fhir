// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fhir_allergy_intolerance_resource.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FhirAllergyIntoleranceResource {

 String get resourceType; String get id; FhirPatientReference get patient; FhirPlainCodeableConcept get code; String get recordedDate;
/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirAllergyIntoleranceResourceCopyWith<FhirAllergyIntoleranceResource> get copyWith => _$FhirAllergyIntoleranceResourceCopyWithImpl<FhirAllergyIntoleranceResource>(this as FhirAllergyIntoleranceResource, _$identity);

  /// Serializes this FhirAllergyIntoleranceResource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirAllergyIntoleranceResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.patient, patient) || other.patient == patient)&&(identical(other.code, code) || other.code == code)&&(identical(other.recordedDate, recordedDate) || other.recordedDate == recordedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,patient,code,recordedDate);

@override
String toString() {
  return 'FhirAllergyIntoleranceResource(resourceType: $resourceType, id: $id, patient: $patient, code: $code, recordedDate: $recordedDate)';
}


}

/// @nodoc
abstract mixin class $FhirAllergyIntoleranceResourceCopyWith<$Res>  {
  factory $FhirAllergyIntoleranceResourceCopyWith(FhirAllergyIntoleranceResource value, $Res Function(FhirAllergyIntoleranceResource) _then) = _$FhirAllergyIntoleranceResourceCopyWithImpl;
@useResult
$Res call({
 String resourceType, String id, FhirPatientReference patient, FhirPlainCodeableConcept code, String recordedDate
});


$FhirPatientReferenceCopyWith<$Res> get patient;$FhirPlainCodeableConceptCopyWith<$Res> get code;

}
/// @nodoc
class _$FhirAllergyIntoleranceResourceCopyWithImpl<$Res>
    implements $FhirAllergyIntoleranceResourceCopyWith<$Res> {
  _$FhirAllergyIntoleranceResourceCopyWithImpl(this._self, this._then);

  final FhirAllergyIntoleranceResource _self;
  final $Res Function(FhirAllergyIntoleranceResource) _then;

/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resourceType = null,Object? id = null,Object? patient = null,Object? code = null,Object? recordedDate = null,}) {
  return _then(_self.copyWith(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,patient: null == patient ? _self.patient : patient // ignore: cast_nullable_to_non_nullable
as FhirPatientReference,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as FhirPlainCodeableConcept,recordedDate: null == recordedDate ? _self.recordedDate : recordedDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirPatientReferenceCopyWith<$Res> get patient {
  
  return $FhirPatientReferenceCopyWith<$Res>(_self.patient, (value) {
    return _then(_self.copyWith(patient: value));
  });
}/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirPlainCodeableConceptCopyWith<$Res> get code {
  
  return $FhirPlainCodeableConceptCopyWith<$Res>(_self.code, (value) {
    return _then(_self.copyWith(code: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _FhirAllergyIntoleranceResource implements FhirAllergyIntoleranceResource {
  const _FhirAllergyIntoleranceResource({required this.resourceType, required this.id, required this.patient, required this.code, required this.recordedDate});
  factory _FhirAllergyIntoleranceResource.fromJson(Map<String, dynamic> json) => _$FhirAllergyIntoleranceResourceFromJson(json);

@override final  String resourceType;
@override final  String id;
@override final  FhirPatientReference patient;
@override final  FhirPlainCodeableConcept code;
@override final  String recordedDate;

/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirAllergyIntoleranceResourceCopyWith<_FhirAllergyIntoleranceResource> get copyWith => __$FhirAllergyIntoleranceResourceCopyWithImpl<_FhirAllergyIntoleranceResource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirAllergyIntoleranceResourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirAllergyIntoleranceResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.patient, patient) || other.patient == patient)&&(identical(other.code, code) || other.code == code)&&(identical(other.recordedDate, recordedDate) || other.recordedDate == recordedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,patient,code,recordedDate);

@override
String toString() {
  return 'FhirAllergyIntoleranceResource(resourceType: $resourceType, id: $id, patient: $patient, code: $code, recordedDate: $recordedDate)';
}


}

/// @nodoc
abstract mixin class _$FhirAllergyIntoleranceResourceCopyWith<$Res> implements $FhirAllergyIntoleranceResourceCopyWith<$Res> {
  factory _$FhirAllergyIntoleranceResourceCopyWith(_FhirAllergyIntoleranceResource value, $Res Function(_FhirAllergyIntoleranceResource) _then) = __$FhirAllergyIntoleranceResourceCopyWithImpl;
@override @useResult
$Res call({
 String resourceType, String id, FhirPatientReference patient, FhirPlainCodeableConcept code, String recordedDate
});


@override $FhirPatientReferenceCopyWith<$Res> get patient;@override $FhirPlainCodeableConceptCopyWith<$Res> get code;

}
/// @nodoc
class __$FhirAllergyIntoleranceResourceCopyWithImpl<$Res>
    implements _$FhirAllergyIntoleranceResourceCopyWith<$Res> {
  __$FhirAllergyIntoleranceResourceCopyWithImpl(this._self, this._then);

  final _FhirAllergyIntoleranceResource _self;
  final $Res Function(_FhirAllergyIntoleranceResource) _then;

/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resourceType = null,Object? id = null,Object? patient = null,Object? code = null,Object? recordedDate = null,}) {
  return _then(_FhirAllergyIntoleranceResource(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,patient: null == patient ? _self.patient : patient // ignore: cast_nullable_to_non_nullable
as FhirPatientReference,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as FhirPlainCodeableConcept,recordedDate: null == recordedDate ? _self.recordedDate : recordedDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirPatientReferenceCopyWith<$Res> get patient {
  
  return $FhirPatientReferenceCopyWith<$Res>(_self.patient, (value) {
    return _then(_self.copyWith(patient: value));
  });
}/// Create a copy of FhirAllergyIntoleranceResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirPlainCodeableConceptCopyWith<$Res> get code {
  
  return $FhirPlainCodeableConceptCopyWith<$Res>(_self.code, (value) {
    return _then(_self.copyWith(code: value));
  });
}
}


/// @nodoc
mixin _$FhirPatientReference {

 String get reference;
/// Create a copy of FhirPatientReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirPatientReferenceCopyWith<FhirPatientReference> get copyWith => _$FhirPatientReferenceCopyWithImpl<FhirPatientReference>(this as FhirPatientReference, _$identity);

  /// Serializes this FhirPatientReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirPatientReference&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reference);

@override
String toString() {
  return 'FhirPatientReference(reference: $reference)';
}


}

/// @nodoc
abstract mixin class $FhirPatientReferenceCopyWith<$Res>  {
  factory $FhirPatientReferenceCopyWith(FhirPatientReference value, $Res Function(FhirPatientReference) _then) = _$FhirPatientReferenceCopyWithImpl;
@useResult
$Res call({
 String reference
});




}
/// @nodoc
class _$FhirPatientReferenceCopyWithImpl<$Res>
    implements $FhirPatientReferenceCopyWith<$Res> {
  _$FhirPatientReferenceCopyWithImpl(this._self, this._then);

  final FhirPatientReference _self;
  final $Res Function(FhirPatientReference) _then;

/// Create a copy of FhirPatientReference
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

class _FhirPatientReference implements FhirPatientReference {
  const _FhirPatientReference({required this.reference});
  factory _FhirPatientReference.fromJson(Map<String, dynamic> json) => _$FhirPatientReferenceFromJson(json);

@override final  String reference;

/// Create a copy of FhirPatientReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirPatientReferenceCopyWith<_FhirPatientReference> get copyWith => __$FhirPatientReferenceCopyWithImpl<_FhirPatientReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirPatientReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirPatientReference&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reference);

@override
String toString() {
  return 'FhirPatientReference(reference: $reference)';
}


}

/// @nodoc
abstract mixin class _$FhirPatientReferenceCopyWith<$Res> implements $FhirPatientReferenceCopyWith<$Res> {
  factory _$FhirPatientReferenceCopyWith(_FhirPatientReference value, $Res Function(_FhirPatientReference) _then) = __$FhirPatientReferenceCopyWithImpl;
@override @useResult
$Res call({
 String reference
});




}
/// @nodoc
class __$FhirPatientReferenceCopyWithImpl<$Res>
    implements _$FhirPatientReferenceCopyWith<$Res> {
  __$FhirPatientReferenceCopyWithImpl(this._self, this._then);

  final _FhirPatientReference _self;
  final $Res Function(_FhirPatientReference) _then;

/// Create a copy of FhirPatientReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reference = null,}) {
  return _then(_FhirPatientReference(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FhirPlainCodeableConcept {

 String get text;
/// Create a copy of FhirPlainCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirPlainCodeableConceptCopyWith<FhirPlainCodeableConcept> get copyWith => _$FhirPlainCodeableConceptCopyWithImpl<FhirPlainCodeableConcept>(this as FhirPlainCodeableConcept, _$identity);

  /// Serializes this FhirPlainCodeableConcept to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirPlainCodeableConcept&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FhirPlainCodeableConcept(text: $text)';
}


}

/// @nodoc
abstract mixin class $FhirPlainCodeableConceptCopyWith<$Res>  {
  factory $FhirPlainCodeableConceptCopyWith(FhirPlainCodeableConcept value, $Res Function(FhirPlainCodeableConcept) _then) = _$FhirPlainCodeableConceptCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$FhirPlainCodeableConceptCopyWithImpl<$Res>
    implements $FhirPlainCodeableConceptCopyWith<$Res> {
  _$FhirPlainCodeableConceptCopyWithImpl(this._self, this._then);

  final FhirPlainCodeableConcept _self;
  final $Res Function(FhirPlainCodeableConcept) _then;

/// Create a copy of FhirPlainCodeableConcept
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

class _FhirPlainCodeableConcept implements FhirPlainCodeableConcept {
  const _FhirPlainCodeableConcept({required this.text});
  factory _FhirPlainCodeableConcept.fromJson(Map<String, dynamic> json) => _$FhirPlainCodeableConceptFromJson(json);

@override final  String text;

/// Create a copy of FhirPlainCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirPlainCodeableConceptCopyWith<_FhirPlainCodeableConcept> get copyWith => __$FhirPlainCodeableConceptCopyWithImpl<_FhirPlainCodeableConcept>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirPlainCodeableConceptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirPlainCodeableConcept&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FhirPlainCodeableConcept(text: $text)';
}


}

/// @nodoc
abstract mixin class _$FhirPlainCodeableConceptCopyWith<$Res> implements $FhirPlainCodeableConceptCopyWith<$Res> {
  factory _$FhirPlainCodeableConceptCopyWith(_FhirPlainCodeableConcept value, $Res Function(_FhirPlainCodeableConcept) _then) = __$FhirPlainCodeableConceptCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$FhirPlainCodeableConceptCopyWithImpl<$Res>
    implements _$FhirPlainCodeableConceptCopyWith<$Res> {
  __$FhirPlainCodeableConceptCopyWithImpl(this._self, this._then);

  final _FhirPlainCodeableConcept _self;
  final $Res Function(_FhirPlainCodeableConcept) _then;

/// Create a copy of FhirPlainCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_FhirPlainCodeableConcept(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
