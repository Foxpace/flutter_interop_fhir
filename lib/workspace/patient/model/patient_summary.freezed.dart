// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patient_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PatientSummary {

 String get id; String get displayName; String? get gender; String? get birthDate;
/// Create a copy of PatientSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatientSummaryCopyWith<PatientSummary> get copyWith => _$PatientSummaryCopyWithImpl<PatientSummary>(this as PatientSummary, _$identity);

  /// Serializes this PatientSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,gender,birthDate);

@override
String toString() {
  return 'PatientSummary(id: $id, displayName: $displayName, gender: $gender, birthDate: $birthDate)';
}


}

/// @nodoc
abstract mixin class $PatientSummaryCopyWith<$Res>  {
  factory $PatientSummaryCopyWith(PatientSummary value, $Res Function(PatientSummary) _then) = _$PatientSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String displayName, String? gender, String? birthDate
});




}
/// @nodoc
class _$PatientSummaryCopyWithImpl<$Res>
    implements $PatientSummaryCopyWith<$Res> {
  _$PatientSummaryCopyWithImpl(this._self, this._then);

  final PatientSummary _self;
  final $Res Function(PatientSummary) _then;

/// Create a copy of PatientSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = null,Object? gender = freezed,Object? birthDate = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PatientSummary extends PatientSummary {
  const _PatientSummary({required this.id, required this.displayName, this.gender, this.birthDate}): super._();
  factory _PatientSummary.fromJson(Map<String, dynamic> json) => _$PatientSummaryFromJson(json);

@override final  String id;
@override final  String displayName;
@override final  String? gender;
@override final  String? birthDate;

/// Create a copy of PatientSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PatientSummaryCopyWith<_PatientSummary> get copyWith => __$PatientSummaryCopyWithImpl<_PatientSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PatientSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PatientSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,gender,birthDate);

@override
String toString() {
  return 'PatientSummary(id: $id, displayName: $displayName, gender: $gender, birthDate: $birthDate)';
}


}

/// @nodoc
abstract mixin class _$PatientSummaryCopyWith<$Res> implements $PatientSummaryCopyWith<$Res> {
  factory _$PatientSummaryCopyWith(_PatientSummary value, $Res Function(_PatientSummary) _then) = __$PatientSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String displayName, String? gender, String? birthDate
});




}
/// @nodoc
class __$PatientSummaryCopyWithImpl<$Res>
    implements _$PatientSummaryCopyWith<$Res> {
  __$PatientSummaryCopyWithImpl(this._self, this._then);

  final _PatientSummary _self;
  final $Res Function(_PatientSummary) _then;

/// Create a copy of PatientSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = null,Object? gender = freezed,Object? birthDate = freezed,}) {
  return _then(_PatientSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
