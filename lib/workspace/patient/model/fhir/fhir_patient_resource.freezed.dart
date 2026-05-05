// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fhir_patient_resource.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FhirPatientResource {

 String get resourceType; String? get id; String? get gender; String? get birthDate; List<FhirHumanName> get name;
/// Create a copy of FhirPatientResource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirPatientResourceCopyWith<FhirPatientResource> get copyWith => _$FhirPatientResourceCopyWithImpl<FhirPatientResource>(this as FhirPatientResource, _$identity);

  /// Serializes this FhirPatientResource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirPatientResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other.name, name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,gender,birthDate,const DeepCollectionEquality().hash(name));

@override
String toString() {
  return 'FhirPatientResource(resourceType: $resourceType, id: $id, gender: $gender, birthDate: $birthDate, name: $name)';
}


}

/// @nodoc
abstract mixin class $FhirPatientResourceCopyWith<$Res>  {
  factory $FhirPatientResourceCopyWith(FhirPatientResource value, $Res Function(FhirPatientResource) _then) = _$FhirPatientResourceCopyWithImpl;
@useResult
$Res call({
 String resourceType, String? id, String? gender, String? birthDate, List<FhirHumanName> name
});




}
/// @nodoc
class _$FhirPatientResourceCopyWithImpl<$Res>
    implements $FhirPatientResourceCopyWith<$Res> {
  _$FhirPatientResourceCopyWithImpl(this._self, this._then);

  final FhirPatientResource _self;
  final $Res Function(FhirPatientResource) _then;

/// Create a copy of FhirPatientResource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resourceType = null,Object? id = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? name = null,}) {
  return _then(_self.copyWith(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as List<FhirHumanName>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _FhirPatientResource extends FhirPatientResource {
  const _FhirPatientResource({required this.resourceType, this.id, this.gender, this.birthDate, final  List<FhirHumanName> name = const <FhirHumanName>[]}): _name = name,super._();
  factory _FhirPatientResource.fromJson(Map<String, dynamic> json) => _$FhirPatientResourceFromJson(json);

@override final  String resourceType;
@override final  String? id;
@override final  String? gender;
@override final  String? birthDate;
 final  List<FhirHumanName> _name;
@override@JsonKey() List<FhirHumanName> get name {
  if (_name is EqualUnmodifiableListView) return _name;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_name);
}


/// Create a copy of FhirPatientResource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirPatientResourceCopyWith<_FhirPatientResource> get copyWith => __$FhirPatientResourceCopyWithImpl<_FhirPatientResource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirPatientResourceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirPatientResource&&(identical(other.resourceType, resourceType) || other.resourceType == resourceType)&&(identical(other.id, id) || other.id == id)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other._name, _name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,resourceType,id,gender,birthDate,const DeepCollectionEquality().hash(_name));

@override
String toString() {
  return 'FhirPatientResource(resourceType: $resourceType, id: $id, gender: $gender, birthDate: $birthDate, name: $name)';
}


}

/// @nodoc
abstract mixin class _$FhirPatientResourceCopyWith<$Res> implements $FhirPatientResourceCopyWith<$Res> {
  factory _$FhirPatientResourceCopyWith(_FhirPatientResource value, $Res Function(_FhirPatientResource) _then) = __$FhirPatientResourceCopyWithImpl;
@override @useResult
$Res call({
 String resourceType, String? id, String? gender, String? birthDate, List<FhirHumanName> name
});




}
/// @nodoc
class __$FhirPatientResourceCopyWithImpl<$Res>
    implements _$FhirPatientResourceCopyWith<$Res> {
  __$FhirPatientResourceCopyWithImpl(this._self, this._then);

  final _FhirPatientResource _self;
  final $Res Function(_FhirPatientResource) _then;

/// Create a copy of FhirPatientResource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resourceType = null,Object? id = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? name = null,}) {
  return _then(_FhirPatientResource(
resourceType: null == resourceType ? _self.resourceType : resourceType // ignore: cast_nullable_to_non_nullable
as String,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self._name : name // ignore: cast_nullable_to_non_nullable
as List<FhirHumanName>,
  ));
}


}


/// @nodoc
mixin _$FhirHumanName {

 String? get text; List<String> get given; String? get family;
/// Create a copy of FhirHumanName
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FhirHumanNameCopyWith<FhirHumanName> get copyWith => _$FhirHumanNameCopyWithImpl<FhirHumanName>(this as FhirHumanName, _$identity);

  /// Serializes this FhirHumanName to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FhirHumanName&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other.given, given)&&(identical(other.family, family) || other.family == family));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,const DeepCollectionEquality().hash(given),family);

@override
String toString() {
  return 'FhirHumanName(text: $text, given: $given, family: $family)';
}


}

/// @nodoc
abstract mixin class $FhirHumanNameCopyWith<$Res>  {
  factory $FhirHumanNameCopyWith(FhirHumanName value, $Res Function(FhirHumanName) _then) = _$FhirHumanNameCopyWithImpl;
@useResult
$Res call({
 String? text, List<String> given, String? family
});




}
/// @nodoc
class _$FhirHumanNameCopyWithImpl<$Res>
    implements $FhirHumanNameCopyWith<$Res> {
  _$FhirHumanNameCopyWithImpl(this._self, this._then);

  final FhirHumanName _self;
  final $Res Function(FhirHumanName) _then;

/// Create a copy of FhirHumanName
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = freezed,Object? given = null,Object? family = freezed,}) {
  return _then(_self.copyWith(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,given: null == given ? _self.given : given // ignore: cast_nullable_to_non_nullable
as List<String>,family: freezed == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _FhirHumanName implements FhirHumanName {
  const _FhirHumanName({this.text, final  List<String> given = const <String>[], this.family}): _given = given;
  factory _FhirHumanName.fromJson(Map<String, dynamic> json) => _$FhirHumanNameFromJson(json);

@override final  String? text;
 final  List<String> _given;
@override@JsonKey() List<String> get given {
  if (_given is EqualUnmodifiableListView) return _given;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_given);
}

@override final  String? family;

/// Create a copy of FhirHumanName
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FhirHumanNameCopyWith<_FhirHumanName> get copyWith => __$FhirHumanNameCopyWithImpl<_FhirHumanName>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FhirHumanNameToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FhirHumanName&&(identical(other.text, text) || other.text == text)&&const DeepCollectionEquality().equals(other._given, _given)&&(identical(other.family, family) || other.family == family));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,const DeepCollectionEquality().hash(_given),family);

@override
String toString() {
  return 'FhirHumanName(text: $text, given: $given, family: $family)';
}


}

/// @nodoc
abstract mixin class _$FhirHumanNameCopyWith<$Res> implements $FhirHumanNameCopyWith<$Res> {
  factory _$FhirHumanNameCopyWith(_FhirHumanName value, $Res Function(_FhirHumanName) _then) = __$FhirHumanNameCopyWithImpl;
@override @useResult
$Res call({
 String? text, List<String> given, String? family
});




}
/// @nodoc
class __$FhirHumanNameCopyWithImpl<$Res>
    implements _$FhirHumanNameCopyWith<$Res> {
  __$FhirHumanNameCopyWithImpl(this._self, this._then);

  final _FhirHumanName _self;
  final $Res Function(_FhirHumanName) _then;

/// Create a copy of FhirHumanName
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = freezed,Object? given = null,Object? family = freezed,}) {
  return _then(_FhirHumanName(
text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,given: null == given ? _self._given : given // ignore: cast_nullable_to_non_nullable
as List<String>,family: freezed == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
