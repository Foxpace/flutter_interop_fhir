// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fhir_observation_resource.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FhirObservationResource {

 String get resourceType; String? get id; String? get status; FhirCodeableConcept? get code; List<FhirCodeableConcept> get category; String? get effectiveDateTime; String? get issued; String? get effectiveInstant; FhirQuantity? get valueQuantity; List<FhirObservationComponent> get component; String? get valueString; int? get valueInteger; bool? get valueBoolean; FhirCodeableConcept? get valueCodeableConcept; List<FhirNote> get note; FhirReference? get subject;
/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirObservationResourceCopyWith<FhirObservationResource> get copyWith => _$FhirObservationResourceCopyWithImpl<FhirObservationResource>(this as FhirObservationResource, _$identity);

  /// Serializes this FhirObservationResource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirObservationResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.category, category)&&(identical(other.effectiveDateTime, effectiveDateTime) || other.effectiveDateTime == effectiveDateTime)&&(identical(other.issued, issued) || other.issued == issued)&&(identical(other.effectiveInstant, effectiveInstant) || other.effectiveInstant == effectiveInstant)&&(identical(other.valueQuantity, valueQuantity) || other.valueQuantity == valueQuantity)&&const DeepCollectionEquality().equals(other.component, component)&&(identical(other.valueString, valueString) || other.valueString == valueString)&&(identical(other.valueInteger, valueInteger) || other.valueInteger == valueInteger)&&(identical(other.valueBoolean, valueBoolean) || other.valueBoolean == valueBoolean)&&(identical(other.valueCodeableConcept, valueCodeableConcept) || other.valueCodeableConcept == valueCodeableConcept)&&const DeepCollectionEquality().equals(other.note, note)&&(identical(other.subject, subject) || other.subject == subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,status,code,const DeepCollectionEquality().hash(category),effectiveDateTime,issued,effectiveInstant,valueQuantity,const DeepCollectionEquality().hash(component),valueString,valueInteger,valueBoolean,valueCodeableConcept,const DeepCollectionEquality().hash(note),subject);

@override
String toString() {
  return 'FhirObservationResource(resourceType: $resourceType, id: $id, status: $status, code: $code, category: $category, effectiveDateTime: $effectiveDateTime, issued: $issued, effectiveInstant: $effectiveInstant, valueQuantity: $valueQuantity, component: $component, valueString: $valueString, valueInteger: $valueInteger, valueBoolean: $valueBoolean, valueCodeableConcept: $valueCodeableConcept, note: $note, subject: $subject)';
}


}

/// @nodoc
abstract mixin class $FhirObservationResourceCopyWith<$Res>  {
  factory $FhirObservationResourceCopyWith(FhirObservationResource value, $Res Function(FhirObservationResource) _then) = _$FhirObservationResourceCopyWithImpl;
@useResult
$Res call({
 String resourceType, String? id, String? status, FhirCodeableConcept? code, List<FhirCodeableConcept> category, String? effectiveDateTime, String? issued, String? effectiveInstant, FhirQuantity? valueQuantity, List<FhirObservationComponent> component, String? valueString, int? valueInteger, bool? valueBoolean, FhirCodeableConcept? valueCodeableConcept, List<FhirNote> note, FhirReference? subject
});


$FhirCodeableConceptCopyWith<$Res>? get code;$FhirQuantityCopyWith<$Res>? get valueQuantity;$FhirCodeableConceptCopyWith<$Res>? get valueCodeableConcept;$FhirReferenceCopyWith<$Res>? get subject;

}
/// @nodoc
class _$FhirObservationResourceCopyWithImpl<$Res>
    implements $FhirObservationResourceCopyWith<$Res> {
  _$FhirObservationResourceCopyWithImpl(this._self, this._then);

  final FhirObservationResource _self;
  final $Res Function(FhirObservationResource) _then;

/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resourceType = null,Object? id = freezed,Object? status = freezed,Object? code = freezed,Object? category = null,Object? effectiveDateTime = freezed,Object? issued = freezed,Object? effectiveInstant = freezed,Object? valueQuantity = freezed,Object? component = null,Object? valueString = freezed,Object? valueInteger = freezed,Object? valueBoolean = freezed,Object? valueCodeableConcept = freezed,Object? note = null,Object? subject = freezed,}) {
  return _then(_self.copyWith(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as FhirCodeableConcept?,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as List<FhirCodeableConcept>,effectiveDateTime: freezed == effectiveDateTime ? _self.effectiveDateTime : effectiveDateTime // ignore: cast_nullable_to_non_nullable
as String?,issued: freezed == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as String?,effectiveInstant: freezed == effectiveInstant ? _self.effectiveInstant : effectiveInstant // ignore: cast_nullable_to_non_nullable
as String?,valueQuantity: freezed == valueQuantity ? _self.valueQuantity : valueQuantity // ignore: cast_nullable_to_non_nullable
as FhirQuantity?,component: null == component ? _self.component : component // ignore: cast_nullable_to_non_nullable
as List<FhirObservationComponent>,valueString: freezed == valueString ? _self.valueString : valueString // ignore: cast_nullable_to_non_nullable
as String?,valueInteger: freezed == valueInteger ? _self.valueInteger : valueInteger // ignore: cast_nullable_to_non_nullable
as int?,valueBoolean: freezed == valueBoolean ? _self.valueBoolean : valueBoolean // ignore: cast_nullable_to_non_nullable
as bool?,valueCodeableConcept: freezed == valueCodeableConcept ? _self.valueCodeableConcept : valueCodeableConcept // ignore: cast_nullable_to_non_nullable
as FhirCodeableConcept?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as List<FhirNote>,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as FhirReference?,
  ));
}
/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirCodeableConceptCopyWith<$Res>? get code {
    if (_self.code == null) {
    return null;
  }

  return $FhirCodeableConceptCopyWith<$Res>(_self.code!, (value) {
    return _then(_self.copyWith(code: value));
  });
}/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirQuantityCopyWith<$Res>? get valueQuantity {
    if (_self.valueQuantity == null) {
    return null;
  }

  return $FhirQuantityCopyWith<$Res>(_self.valueQuantity!, (value) {
    return _then(_self.copyWith(valueQuantity: value));
  });
}/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirCodeableConceptCopyWith<$Res>? get valueCodeableConcept {
    if (_self.valueCodeableConcept == null) {
    return null;
  }

  return $FhirCodeableConceptCopyWith<$Res>(_self.valueCodeableConcept!, (value) {
    return _then(_self.copyWith(valueCodeableConcept: value));
  });
}/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirReferenceCopyWith<$Res>? get subject {
    if (_self.subject == null) {
    return null;
  }

  return $FhirReferenceCopyWith<$Res>(_self.subject!, (value) {
    return _then(_self.copyWith(subject: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _FhirObservationResource extends FhirObservationResource {
  const _FhirObservationResource({required this.resourceType, this.id, this.status, this.code, final  List<FhirCodeableConcept> category = const <FhirCodeableConcept>[], this.effectiveDateTime, this.issued, this.effectiveInstant, this.valueQuantity, final  List<FhirObservationComponent> component = const <FhirObservationComponent>[], this.valueString, this.valueInteger, this.valueBoolean, this.valueCodeableConcept, final  List<FhirNote> note = const <FhirNote>[], this.subject}): _category = category,_component = component,_note = note,super._();
  factory _FhirObservationResource.fromJson(Map<String, dynamic> json) => _$FhirObservationResourceFromJson(json);

@override final  String resourceType;
@override final  String? id;
@override final  String? status;
@override final  FhirCodeableConcept? code;
 final  List<FhirCodeableConcept> _category;
@override@JsonKey() List<FhirCodeableConcept> get category {
  if (_category is EqualUnmodifiableListView) return _category;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_category);
}

@override final  String? effectiveDateTime;
@override final  String? issued;
@override final  String? effectiveInstant;
@override final  FhirQuantity? valueQuantity;
 final  List<FhirObservationComponent> _component;
@override@JsonKey() List<FhirObservationComponent> get component {
  if (_component is EqualUnmodifiableListView) return _component;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_component);
}

@override final  String? valueString;
@override final  int? valueInteger;
@override final  bool? valueBoolean;
@override final  FhirCodeableConcept? valueCodeableConcept;
 final  List<FhirNote> _note;
@override@JsonKey() List<FhirNote> get note {
  if (_note is EqualUnmodifiableListView) return _note;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_note);
}

@override final  FhirReference? subject;

/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirObservationResourceCopyWith<_FhirObservationResource> get copyWith => __$FhirObservationResourceCopyWithImpl<_FhirObservationResource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirObservationResourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirObservationResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other._category, _category)&&(identical(other.effectiveDateTime, effectiveDateTime) || other.effectiveDateTime == effectiveDateTime)&&(identical(other.issued, issued) || other.issued == issued)&&(identical(other.effectiveInstant, effectiveInstant) || other.effectiveInstant == effectiveInstant)&&(identical(other.valueQuantity, valueQuantity) || other.valueQuantity == valueQuantity)&&const DeepCollectionEquality().equals(other._component, _component)&&(identical(other.valueString, valueString) || other.valueString == valueString)&&(identical(other.valueInteger, valueInteger) || other.valueInteger == valueInteger)&&(identical(other.valueBoolean, valueBoolean) || other.valueBoolean == valueBoolean)&&(identical(other.valueCodeableConcept, valueCodeableConcept) || other.valueCodeableConcept == valueCodeableConcept)&&const DeepCollectionEquality().equals(other._note, _note)&&(identical(other.subject, subject) || other.subject == subject));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,status,code,const DeepCollectionEquality().hash(_category),effectiveDateTime,issued,effectiveInstant,valueQuantity,const DeepCollectionEquality().hash(_component),valueString,valueInteger,valueBoolean,valueCodeableConcept,const DeepCollectionEquality().hash(_note),subject);

@override
String toString() {
  return 'FhirObservationResource(resourceType: $resourceType, id: $id, status: $status, code: $code, category: $category, effectiveDateTime: $effectiveDateTime, issued: $issued, effectiveInstant: $effectiveInstant, valueQuantity: $valueQuantity, component: $component, valueString: $valueString, valueInteger: $valueInteger, valueBoolean: $valueBoolean, valueCodeableConcept: $valueCodeableConcept, note: $note, subject: $subject)';
}


}

/// @nodoc
abstract mixin class _$FhirObservationResourceCopyWith<$Res> implements $FhirObservationResourceCopyWith<$Res> {
  factory _$FhirObservationResourceCopyWith(_FhirObservationResource value, $Res Function(_FhirObservationResource) _then) = __$FhirObservationResourceCopyWithImpl;
@override @useResult
$Res call({
 String resourceType, String? id, String? status, FhirCodeableConcept? code, List<FhirCodeableConcept> category, String? effectiveDateTime, String? issued, String? effectiveInstant, FhirQuantity? valueQuantity, List<FhirObservationComponent> component, String? valueString, int? valueInteger, bool? valueBoolean, FhirCodeableConcept? valueCodeableConcept, List<FhirNote> note, FhirReference? subject
});


@override $FhirCodeableConceptCopyWith<$Res>? get code;@override $FhirQuantityCopyWith<$Res>? get valueQuantity;@override $FhirCodeableConceptCopyWith<$Res>? get valueCodeableConcept;@override $FhirReferenceCopyWith<$Res>? get subject;

}
/// @nodoc
class __$FhirObservationResourceCopyWithImpl<$Res>
    implements _$FhirObservationResourceCopyWith<$Res> {
  __$FhirObservationResourceCopyWithImpl(this._self, this._then);

  final _FhirObservationResource _self;
  final $Res Function(_FhirObservationResource) _then;

/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resourceType = null,Object? id = freezed,Object? status = freezed,Object? code = freezed,Object? category = null,Object? effectiveDateTime = freezed,Object? issued = freezed,Object? effectiveInstant = freezed,Object? valueQuantity = freezed,Object? component = null,Object? valueString = freezed,Object? valueInteger = freezed,Object? valueBoolean = freezed,Object? valueCodeableConcept = freezed,Object? note = null,Object? subject = freezed,}) {
  return _then(_FhirObservationResource(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as FhirCodeableConcept?,category: null == category ? _self._category : category // ignore: cast_nullable_to_non_nullable
as List<FhirCodeableConcept>,effectiveDateTime: freezed == effectiveDateTime ? _self.effectiveDateTime : effectiveDateTime // ignore: cast_nullable_to_non_nullable
as String?,issued: freezed == issued ? _self.issued : issued // ignore: cast_nullable_to_non_nullable
as String?,effectiveInstant: freezed == effectiveInstant ? _self.effectiveInstant : effectiveInstant // ignore: cast_nullable_to_non_nullable
as String?,valueQuantity: freezed == valueQuantity ? _self.valueQuantity : valueQuantity // ignore: cast_nullable_to_non_nullable
as FhirQuantity?,component: null == component ? _self._component : component // ignore: cast_nullable_to_non_nullable
as List<FhirObservationComponent>,valueString: freezed == valueString ? _self.valueString : valueString // ignore: cast_nullable_to_non_nullable
as String?,valueInteger: freezed == valueInteger ? _self.valueInteger : valueInteger // ignore: cast_nullable_to_non_nullable
as int?,valueBoolean: freezed == valueBoolean ? _self.valueBoolean : valueBoolean // ignore: cast_nullable_to_non_nullable
as bool?,valueCodeableConcept: freezed == valueCodeableConcept ? _self.valueCodeableConcept : valueCodeableConcept // ignore: cast_nullable_to_non_nullable
as FhirCodeableConcept?,note: null == note ? _self._note : note // ignore: cast_nullable_to_non_nullable
as List<FhirNote>,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as FhirReference?,
  ));
}

/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirCodeableConceptCopyWith<$Res>? get code {
    if (_self.code == null) {
    return null;
  }

  return $FhirCodeableConceptCopyWith<$Res>(_self.code!, (value) {
    return _then(_self.copyWith(code: value));
  });
}/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirQuantityCopyWith<$Res>? get valueQuantity {
    if (_self.valueQuantity == null) {
    return null;
  }

  return $FhirQuantityCopyWith<$Res>(_self.valueQuantity!, (value) {
    return _then(_self.copyWith(valueQuantity: value));
  });
}/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirCodeableConceptCopyWith<$Res>? get valueCodeableConcept {
    if (_self.valueCodeableConcept == null) {
    return null;
  }

  return $FhirCodeableConceptCopyWith<$Res>(_self.valueCodeableConcept!, (value) {
    return _then(_self.copyWith(valueCodeableConcept: value));
  });
}/// Create a copy of FhirObservationResource
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirReferenceCopyWith<$Res>? get subject {
    if (_self.subject == null) {
    return null;
  }

  return $FhirReferenceCopyWith<$Res>(_self.subject!, (value) {
    return _then(_self.copyWith(subject: value));
  });
}
}


/// @nodoc
mixin _$FhirCodeableConcept {

 String? get text; List<FhirCoding> get coding;
/// Create a copy of FhirCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirCodeableConceptCopyWith<FhirCodeableConcept> get copyWith => _$FhirCodeableConceptCopyWithImpl<FhirCodeableConcept>(this as FhirCodeableConcept, _$identity);

  /// Serializes this FhirCodeableConcept to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirCodeableConcept&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.coding, coding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,const DeepCollectionEquality().hash(coding));

@override
String toString() {
  return 'FhirCodeableConcept(text: $text, coding: $coding)';
}


}

/// @nodoc
abstract mixin class $FhirCodeableConceptCopyWith<$Res>  {
  factory $FhirCodeableConceptCopyWith(FhirCodeableConcept value, $Res Function(FhirCodeableConcept) _then) = _$FhirCodeableConceptCopyWithImpl;
@useResult
$Res call({
 String? text, List<FhirCoding> coding
});




}
/// @nodoc
class _$FhirCodeableConceptCopyWithImpl<$Res>
    implements $FhirCodeableConceptCopyWith<$Res> {
  _$FhirCodeableConceptCopyWithImpl(this._self, this._then);

  final FhirCodeableConcept _self;
  final $Res Function(FhirCodeableConcept) _then;

/// Create a copy of FhirCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = freezed,Object? coding = null,}) {
  return _then(_self.copyWith(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,coding: null == coding ? _self.coding : coding // ignore: cast_nullable_to_non_nullable
as List<FhirCoding>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _FhirCodeableConcept extends FhirCodeableConcept {
  const _FhirCodeableConcept({this.text, final  List<FhirCoding> coding = const <FhirCoding>[]}): _coding = coding,super._();
  factory _FhirCodeableConcept.fromJson(Map<String, dynamic> json) => _$FhirCodeableConceptFromJson(json);

@override final  String? text;
 final  List<FhirCoding> _coding;
@override@JsonKey() List<FhirCoding> get coding {
  if (_coding is EqualUnmodifiableListView) return _coding;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coding);
}


/// Create a copy of FhirCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirCodeableConceptCopyWith<_FhirCodeableConcept> get copyWith => __$FhirCodeableConceptCopyWithImpl<_FhirCodeableConcept>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirCodeableConceptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirCodeableConcept&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other._coding, _coding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,const DeepCollectionEquality().hash(_coding));

@override
String toString() {
  return 'FhirCodeableConcept(text: $text, coding: $coding)';
}


}

/// @nodoc
abstract mixin class _$FhirCodeableConceptCopyWith<$Res> implements $FhirCodeableConceptCopyWith<$Res> {
  factory _$FhirCodeableConceptCopyWith(_FhirCodeableConcept value, $Res Function(_FhirCodeableConcept) _then) = __$FhirCodeableConceptCopyWithImpl;
@override @useResult
$Res call({
 String? text, List<FhirCoding> coding
});




}
/// @nodoc
class __$FhirCodeableConceptCopyWithImpl<$Res>
    implements _$FhirCodeableConceptCopyWith<$Res> {
  __$FhirCodeableConceptCopyWithImpl(this._self, this._then);

  final _FhirCodeableConcept _self;
  final $Res Function(_FhirCodeableConcept) _then;

/// Create a copy of FhirCodeableConcept
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = freezed,Object? coding = null,}) {
  return _then(_FhirCodeableConcept(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,coding: null == coding ? _self._coding : coding // ignore: cast_nullable_to_non_nullable
as List<FhirCoding>,
  ));
}


}


/// @nodoc
mixin _$FhirCoding {

 String? get display; String? get code;
/// Create a copy of FhirCoding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirCodingCopyWith<FhirCoding> get copyWith => _$FhirCodingCopyWithImpl<FhirCoding>(this as FhirCoding, _$identity);

  /// Serializes this FhirCoding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirCoding&&(identical(other.display, display) || other.display == display)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,display,code);

@override
String toString() {
  return 'FhirCoding(display: $display, code: $code)';
}


}

/// @nodoc
abstract mixin class $FhirCodingCopyWith<$Res>  {
  factory $FhirCodingCopyWith(FhirCoding value, $Res Function(FhirCoding) _then) = _$FhirCodingCopyWithImpl;
@useResult
$Res call({
 String? display, String? code
});




}
/// @nodoc
class _$FhirCodingCopyWithImpl<$Res>
    implements $FhirCodingCopyWith<$Res> {
  _$FhirCodingCopyWithImpl(this._self, this._then);

  final FhirCoding _self;
  final $Res Function(FhirCoding) _then;

/// Create a copy of FhirCoding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? display = freezed,Object? code = freezed,}) {
  return _then(_self.copyWith(
display: freezed == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _FhirCoding implements FhirCoding {
  const _FhirCoding({this.display, this.code});
  factory _FhirCoding.fromJson(Map<String, dynamic> json) => _$FhirCodingFromJson(json);

@override final  String? display;
@override final  String? code;

/// Create a copy of FhirCoding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirCodingCopyWith<_FhirCoding> get copyWith => __$FhirCodingCopyWithImpl<_FhirCoding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirCodingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirCoding&&(identical(other.display, display) || other.display == display)&&(identical(other.code, code) || other.code == code));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,display,code);

@override
String toString() {
  return 'FhirCoding(display: $display, code: $code)';
}


}

/// @nodoc
abstract mixin class _$FhirCodingCopyWith<$Res> implements $FhirCodingCopyWith<$Res> {
  factory _$FhirCodingCopyWith(_FhirCoding value, $Res Function(_FhirCoding) _then) = __$FhirCodingCopyWithImpl;
@override @useResult
$Res call({
 String? display, String? code
});




}
/// @nodoc
class __$FhirCodingCopyWithImpl<$Res>
    implements _$FhirCodingCopyWith<$Res> {
  __$FhirCodingCopyWithImpl(this._self, this._then);

  final _FhirCoding _self;
  final $Res Function(_FhirCoding) _then;

/// Create a copy of FhirCoding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? display = freezed,Object? code = freezed,}) {
  return _then(_FhirCoding(
display: freezed == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FhirQuantity {

 double? get value; String? get unit;
/// Create a copy of FhirQuantity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirQuantityCopyWith<FhirQuantity> get copyWith => _$FhirQuantityCopyWithImpl<FhirQuantity>(this as FhirQuantity, _$identity);

  /// Serializes this FhirQuantity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirQuantity&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,unit);

@override
String toString() {
  return 'FhirQuantity(value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $FhirQuantityCopyWith<$Res>  {
  factory $FhirQuantityCopyWith(FhirQuantity value, $Res Function(FhirQuantity) _then) = _$FhirQuantityCopyWithImpl;
@useResult
$Res call({
 double? value, String? unit
});




}
/// @nodoc
class _$FhirQuantityCopyWithImpl<$Res>
    implements $FhirQuantityCopyWith<$Res> {
  _$FhirQuantityCopyWithImpl(this._self, this._then);

  final FhirQuantity _self;
  final $Res Function(FhirQuantity) _then;

/// Create a copy of FhirQuantity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? unit = freezed,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _FhirQuantity implements FhirQuantity {
  const _FhirQuantity({this.value, this.unit});
  factory _FhirQuantity.fromJson(Map<String, dynamic> json) => _$FhirQuantityFromJson(json);

@override final  double? value;
@override final  String? unit;

/// Create a copy of FhirQuantity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirQuantityCopyWith<_FhirQuantity> get copyWith => __$FhirQuantityCopyWithImpl<_FhirQuantity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirQuantityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirQuantity&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,unit);

@override
String toString() {
  return 'FhirQuantity(value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$FhirQuantityCopyWith<$Res> implements $FhirQuantityCopyWith<$Res> {
  factory _$FhirQuantityCopyWith(_FhirQuantity value, $Res Function(_FhirQuantity) _then) = __$FhirQuantityCopyWithImpl;
@override @useResult
$Res call({
 double? value, String? unit
});




}
/// @nodoc
class __$FhirQuantityCopyWithImpl<$Res>
    implements _$FhirQuantityCopyWith<$Res> {
  __$FhirQuantityCopyWithImpl(this._self, this._then);

  final _FhirQuantity _self;
  final $Res Function(_FhirQuantity) _then;

/// Create a copy of FhirQuantity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? unit = freezed,}) {
  return _then(_FhirQuantity(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FhirObservationComponent {

 FhirQuantity? get valueQuantity;
/// Create a copy of FhirObservationComponent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirObservationComponentCopyWith<FhirObservationComponent> get copyWith => _$FhirObservationComponentCopyWithImpl<FhirObservationComponent>(this as FhirObservationComponent, _$identity);

  /// Serializes this FhirObservationComponent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirObservationComponent&&(identical(other.valueQuantity, valueQuantity) || other.valueQuantity == valueQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valueQuantity);

@override
String toString() {
  return 'FhirObservationComponent(valueQuantity: $valueQuantity)';
}


}

/// @nodoc
abstract mixin class $FhirObservationComponentCopyWith<$Res>  {
  factory $FhirObservationComponentCopyWith(FhirObservationComponent value, $Res Function(FhirObservationComponent) _then) = _$FhirObservationComponentCopyWithImpl;
@useResult
$Res call({
 FhirQuantity? valueQuantity
});


$FhirQuantityCopyWith<$Res>? get valueQuantity;

}
/// @nodoc
class _$FhirObservationComponentCopyWithImpl<$Res>
    implements $FhirObservationComponentCopyWith<$Res> {
  _$FhirObservationComponentCopyWithImpl(this._self, this._then);

  final FhirObservationComponent _self;
  final $Res Function(FhirObservationComponent) _then;

/// Create a copy of FhirObservationComponent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? valueQuantity = freezed,}) {
  return _then(_self.copyWith(
valueQuantity: freezed == valueQuantity ? _self.valueQuantity : valueQuantity // ignore: cast_nullable_to_non_nullable
as FhirQuantity?,
  ));
}
/// Create a copy of FhirObservationComponent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirQuantityCopyWith<$Res>? get valueQuantity {
    if (_self.valueQuantity == null) {
    return null;
  }

  return $FhirQuantityCopyWith<$Res>(_self.valueQuantity!, (value) {
    return _then(_self.copyWith(valueQuantity: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _FhirObservationComponent implements FhirObservationComponent {
  const _FhirObservationComponent({this.valueQuantity});
  factory _FhirObservationComponent.fromJson(Map<String, dynamic> json) => _$FhirObservationComponentFromJson(json);

@override final  FhirQuantity? valueQuantity;

/// Create a copy of FhirObservationComponent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirObservationComponentCopyWith<_FhirObservationComponent> get copyWith => __$FhirObservationComponentCopyWithImpl<_FhirObservationComponent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirObservationComponentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirObservationComponent&&(identical(other.valueQuantity, valueQuantity) || other.valueQuantity == valueQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,valueQuantity);

@override
String toString() {
  return 'FhirObservationComponent(valueQuantity: $valueQuantity)';
}


}

/// @nodoc
abstract mixin class _$FhirObservationComponentCopyWith<$Res> implements $FhirObservationComponentCopyWith<$Res> {
  factory _$FhirObservationComponentCopyWith(_FhirObservationComponent value, $Res Function(_FhirObservationComponent) _then) = __$FhirObservationComponentCopyWithImpl;
@override @useResult
$Res call({
 FhirQuantity? valueQuantity
});


@override $FhirQuantityCopyWith<$Res>? get valueQuantity;

}
/// @nodoc
class __$FhirObservationComponentCopyWithImpl<$Res>
    implements _$FhirObservationComponentCopyWith<$Res> {
  __$FhirObservationComponentCopyWithImpl(this._self, this._then);

  final _FhirObservationComponent _self;
  final $Res Function(_FhirObservationComponent) _then;

/// Create a copy of FhirObservationComponent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? valueQuantity = freezed,}) {
  return _then(_FhirObservationComponent(
valueQuantity: freezed == valueQuantity ? _self.valueQuantity : valueQuantity // ignore: cast_nullable_to_non_nullable
as FhirQuantity?,
  ));
}

/// Create a copy of FhirObservationComponent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FhirQuantityCopyWith<$Res>? get valueQuantity {
    if (_self.valueQuantity == null) {
    return null;
  }

  return $FhirQuantityCopyWith<$Res>(_self.valueQuantity!, (value) {
    return _then(_self.copyWith(valueQuantity: value));
  });
}
}


/// @nodoc
mixin _$FhirNote {

 String get text;
/// Create a copy of FhirNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirNoteCopyWith<FhirNote> get copyWith => _$FhirNoteCopyWithImpl<FhirNote>(this as FhirNote, _$identity);

  /// Serializes this FhirNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirNote&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FhirNote(text: $text)';
}


}

/// @nodoc
abstract mixin class $FhirNoteCopyWith<$Res>  {
  factory $FhirNoteCopyWith(FhirNote value, $Res Function(FhirNote) _then) = _$FhirNoteCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$FhirNoteCopyWithImpl<$Res>
    implements $FhirNoteCopyWith<$Res> {
  _$FhirNoteCopyWithImpl(this._self, this._then);

  final FhirNote _self;
  final $Res Function(FhirNote) _then;

/// Create a copy of FhirNote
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

class _FhirNote implements FhirNote {
  const _FhirNote({required this.text});
  factory _FhirNote.fromJson(Map<String, dynamic> json) => _$FhirNoteFromJson(json);

@override final  String text;

/// Create a copy of FhirNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirNoteCopyWith<_FhirNote> get copyWith => __$FhirNoteCopyWithImpl<_FhirNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirNoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirNote&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FhirNote(text: $text)';
}


}

/// @nodoc
abstract mixin class _$FhirNoteCopyWith<$Res> implements $FhirNoteCopyWith<$Res> {
  factory _$FhirNoteCopyWith(_FhirNote value, $Res Function(_FhirNote) _then) = __$FhirNoteCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$FhirNoteCopyWithImpl<$Res>
    implements _$FhirNoteCopyWith<$Res> {
  __$FhirNoteCopyWithImpl(this._self, this._then);

  final _FhirNote _self;
  final $Res Function(_FhirNote) _then;

/// Create a copy of FhirNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_FhirNote(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FhirReference {

 String get reference;
/// Create a copy of FhirReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirReferenceCopyWith<FhirReference> get copyWith => _$FhirReferenceCopyWithImpl<FhirReference>(this as FhirReference, _$identity);

  /// Serializes this FhirReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirReference&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reference);

@override
String toString() {
  return 'FhirReference(reference: $reference)';
}


}

/// @nodoc
abstract mixin class $FhirReferenceCopyWith<$Res>  {
  factory $FhirReferenceCopyWith(FhirReference value, $Res Function(FhirReference) _then) = _$FhirReferenceCopyWithImpl;
@useResult
$Res call({
 String reference
});




}
/// @nodoc
class _$FhirReferenceCopyWithImpl<$Res>
    implements $FhirReferenceCopyWith<$Res> {
  _$FhirReferenceCopyWithImpl(this._self, this._then);

  final FhirReference _self;
  final $Res Function(FhirReference) _then;

/// Create a copy of FhirReference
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

class _FhirReference implements FhirReference {
  const _FhirReference({required this.reference});
  factory _FhirReference.fromJson(Map<String, dynamic> json) => _$FhirReferenceFromJson(json);

@override final  String reference;

/// Create a copy of FhirReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirReferenceCopyWith<_FhirReference> get copyWith => __$FhirReferenceCopyWithImpl<_FhirReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirReference&&(identical(other.reference, reference) || other.reference == reference));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reference);

@override
String toString() {
  return 'FhirReference(reference: $reference)';
}


}

/// @nodoc
abstract mixin class _$FhirReferenceCopyWith<$Res> implements $FhirReferenceCopyWith<$Res> {
  factory _$FhirReferenceCopyWith(_FhirReference value, $Res Function(_FhirReference) _then) = __$FhirReferenceCopyWithImpl;
@override @useResult
$Res call({
 String reference
});




}
/// @nodoc
class __$FhirReferenceCopyWithImpl<$Res>
    implements _$FhirReferenceCopyWith<$Res> {
  __$FhirReferenceCopyWithImpl(this._self, this._then);

  final _FhirReference _self;
  final $Res Function(_FhirReference) _then;

/// Create a copy of FhirReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reference = null,}) {
  return _then(_FhirReference(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
