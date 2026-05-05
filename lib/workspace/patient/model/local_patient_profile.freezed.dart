// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_patient_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocalPatientProfile {

 String get id; String get displayName; DateTime get updatedAt; String? get dataSourceId; String? get patientResourceId; String? get gender; String? get birthDate; List<String> get allergyResourceIds; List<String> get medicationResourceIds; List<String> get allergies; List<String> get medications;
/// Create a copy of LocalPatientProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalPatientProfileCopyWith<LocalPatientProfile> get copyWith => _$LocalPatientProfileCopyWithImpl<LocalPatientProfile>(this as LocalPatientProfile, _$identity);

  /// Serializes this LocalPatientProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalPatientProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.dataSourceId, dataSourceId) || other.dataSourceId == dataSourceId)&&(identical(other.patientResourceId, patientResourceId) || other.patientResourceId == patientResourceId)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other.allergyResourceIds, allergyResourceIds)&&const DeepCollectionEquality().equals(other.medicationResourceIds, medicationResourceIds)&&const DeepCollectionEquality().equals(other.allergies, allergies)&&const DeepCollectionEquality().equals(other.medications, medications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,updatedAt,dataSourceId,patientResourceId,gender,birthDate,const DeepCollectionEquality().hash(allergyResourceIds),const DeepCollectionEquality().hash(medicationResourceIds),const DeepCollectionEquality().hash(allergies),const DeepCollectionEquality().hash(medications));

@override
String toString() {
  return 'LocalPatientProfile(id: $id, displayName: $displayName, updatedAt: $updatedAt, dataSourceId: $dataSourceId, patientResourceId: $patientResourceId, gender: $gender, birthDate: $birthDate, allergyResourceIds: $allergyResourceIds, medicationResourceIds: $medicationResourceIds, allergies: $allergies, medications: $medications)';
}


}

/// @nodoc
abstract mixin class $LocalPatientProfileCopyWith<$Res>  {
  factory $LocalPatientProfileCopyWith(LocalPatientProfile value, $Res Function(LocalPatientProfile) _then) = _$LocalPatientProfileCopyWithImpl;
@useResult
$Res call({
 String id, String displayName, DateTime updatedAt, String? dataSourceId, String? patientResourceId, String? gender, String? birthDate, List<String> allergyResourceIds, List<String> medicationResourceIds, List<String> allergies, List<String> medications
});




}
/// @nodoc
class _$LocalPatientProfileCopyWithImpl<$Res>
    implements $LocalPatientProfileCopyWith<$Res> {
  _$LocalPatientProfileCopyWithImpl(this._self, this._then);

  final LocalPatientProfile _self;
  final $Res Function(LocalPatientProfile) _then;

/// Create a copy of LocalPatientProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = null,Object? updatedAt = null,Object? dataSourceId = freezed,Object? patientResourceId = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? allergyResourceIds = null,Object? medicationResourceIds = null,Object? allergies = null,Object? medications = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,dataSourceId: freezed == dataSourceId ? _self.dataSourceId : dataSourceId // ignore: cast_nullable_to_non_nullable
as String?,patientResourceId: freezed == patientResourceId ? _self.patientResourceId : patientResourceId // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,allergyResourceIds: null == allergyResourceIds ? _self.allergyResourceIds : allergyResourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,medicationResourceIds: null == medicationResourceIds ? _self.medicationResourceIds : medicationResourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,allergies: null == allergies ? _self.allergies : allergies // ignore: cast_nullable_to_non_nullable
as List<String>,medications: null == medications ? _self.medications : medications // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _LocalPatientProfile extends LocalPatientProfile {
  const _LocalPatientProfile({required this.id, required this.displayName, required this.updatedAt, this.dataSourceId, this.patientResourceId, this.gender, this.birthDate, final  List<String> allergyResourceIds = const <String>[], final  List<String> medicationResourceIds = const <String>[], final  List<String> allergies = const <String>[], final  List<String> medications = const <String>[]}): _allergyResourceIds = allergyResourceIds,_medicationResourceIds = medicationResourceIds,_allergies = allergies,_medications = medications,super._();
  factory _LocalPatientProfile.fromJson(Map<String, dynamic> json) => _$LocalPatientProfileFromJson(json);

@override final  String id;
@override final  String displayName;
@override final  DateTime updatedAt;
@override final  String? dataSourceId;
@override final  String? patientResourceId;
@override final  String? gender;
@override final  String? birthDate;
 final  List<String> _allergyResourceIds;
@override@JsonKey() List<String> get allergyResourceIds {
  if (_allergyResourceIds is EqualUnmodifiableListView) return _allergyResourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allergyResourceIds);
}

 final  List<String> _medicationResourceIds;
@override@JsonKey() List<String> get medicationResourceIds {
  if (_medicationResourceIds is EqualUnmodifiableListView) return _medicationResourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_medicationResourceIds);
}

 final  List<String> _allergies;
@override@JsonKey() List<String> get allergies {
  if (_allergies is EqualUnmodifiableListView) return _allergies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allergies);
}

 final  List<String> _medications;
@override@JsonKey() List<String> get medications {
  if (_medications is EqualUnmodifiableListView) return _medications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_medications);
}


/// Create a copy of LocalPatientProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalPatientProfileCopyWith<_LocalPatientProfile> get copyWith => __$LocalPatientProfileCopyWithImpl<_LocalPatientProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocalPatientProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalPatientProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.dataSourceId, dataSourceId) || other.dataSourceId == dataSourceId)&&(identical(other.patientResourceId, patientResourceId) || other.patientResourceId == patientResourceId)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&const DeepCollectionEquality().equals(other._allergyResourceIds, _allergyResourceIds)&&const DeepCollectionEquality().equals(other._medicationResourceIds, _medicationResourceIds)&&const DeepCollectionEquality().equals(other._allergies, _allergies)&&const DeepCollectionEquality().equals(other._medications, _medications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,updatedAt,dataSourceId,patientResourceId,gender,birthDate,const DeepCollectionEquality().hash(_allergyResourceIds),const DeepCollectionEquality().hash(_medicationResourceIds),const DeepCollectionEquality().hash(_allergies),const DeepCollectionEquality().hash(_medications));

@override
String toString() {
  return 'LocalPatientProfile(id: $id, displayName: $displayName, updatedAt: $updatedAt, dataSourceId: $dataSourceId, patientResourceId: $patientResourceId, gender: $gender, birthDate: $birthDate, allergyResourceIds: $allergyResourceIds, medicationResourceIds: $medicationResourceIds, allergies: $allergies, medications: $medications)';
}


}

/// @nodoc
abstract mixin class _$LocalPatientProfileCopyWith<$Res> implements $LocalPatientProfileCopyWith<$Res> {
  factory _$LocalPatientProfileCopyWith(_LocalPatientProfile value, $Res Function(_LocalPatientProfile) _then) = __$LocalPatientProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String displayName, DateTime updatedAt, String? dataSourceId, String? patientResourceId, String? gender, String? birthDate, List<String> allergyResourceIds, List<String> medicationResourceIds, List<String> allergies, List<String> medications
});




}
/// @nodoc
class __$LocalPatientProfileCopyWithImpl<$Res>
    implements _$LocalPatientProfileCopyWith<$Res> {
  __$LocalPatientProfileCopyWithImpl(this._self, this._then);

  final _LocalPatientProfile _self;
  final $Res Function(_LocalPatientProfile) _then;

/// Create a copy of LocalPatientProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = null,Object? updatedAt = null,Object? dataSourceId = freezed,Object? patientResourceId = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? allergyResourceIds = null,Object? medicationResourceIds = null,Object? allergies = null,Object? medications = null,}) {
  return _then(_LocalPatientProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,dataSourceId: freezed == dataSourceId ? _self.dataSourceId : dataSourceId // ignore: cast_nullable_to_non_nullable
as String?,patientResourceId: freezed == patientResourceId ? _self.patientResourceId : patientResourceId // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,allergyResourceIds: null == allergyResourceIds ? _self._allergyResourceIds : allergyResourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,medicationResourceIds: null == medicationResourceIds ? _self._medicationResourceIds : medicationResourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,allergies: null == allergies ? _self._allergies : allergies // ignore: cast_nullable_to_non_nullable
as List<String>,medications: null == medications ? _self._medications : medications // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
