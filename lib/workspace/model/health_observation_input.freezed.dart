// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_observation_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthObservationInput {

 HealthObservationRecordType get type; DateTime get effectiveAt; double get primaryValue; String? get recordId; DateTime? get startAt; DateTime? get endAt; double? get secondaryValue;
/// Create a copy of HealthObservationInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthObservationInputCopyWith<HealthObservationInput> get copyWith => _$HealthObservationInputCopyWithImpl<HealthObservationInput>(this as HealthObservationInput, _$identity);

  /// Serializes this HealthObservationInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthObservationInput&&(identical(other.type, type) || other.type == type)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.primaryValue, primaryValue) || other.primaryValue == primaryValue)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.secondaryValue, secondaryValue) || other.secondaryValue == secondaryValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,effectiveAt,primaryValue,recordId,startAt,endAt,secondaryValue);

@override
String toString() {
  return 'HealthObservationInput(type: $type, effectiveAt: $effectiveAt, primaryValue: $primaryValue, recordId: $recordId, startAt: $startAt, endAt: $endAt, secondaryValue: $secondaryValue)';
}


}

/// @nodoc
abstract mixin class $HealthObservationInputCopyWith<$Res>  {
  factory $HealthObservationInputCopyWith(HealthObservationInput value, $Res Function(HealthObservationInput) _then) = _$HealthObservationInputCopyWithImpl;
@useResult
$Res call({
 HealthObservationRecordType type, DateTime effectiveAt, double primaryValue, String? recordId, DateTime? startAt, DateTime? endAt, double? secondaryValue
});




}
/// @nodoc
class _$HealthObservationInputCopyWithImpl<$Res>
    implements $HealthObservationInputCopyWith<$Res> {
  _$HealthObservationInputCopyWithImpl(this._self, this._then);

  final HealthObservationInput _self;
  final $Res Function(HealthObservationInput) _then;

/// Create a copy of HealthObservationInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? effectiveAt = null,Object? primaryValue = null,Object? recordId = freezed,Object? startAt = freezed,Object? endAt = freezed,Object? secondaryValue = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as HealthObservationRecordType,effectiveAt: null == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as DateTime,primaryValue: null == primaryValue ? _self.primaryValue : primaryValue // ignore: cast_nullable_to_non_nullable
as double,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime?,secondaryValue: freezed == secondaryValue ? _self.secondaryValue : secondaryValue // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _HealthObservationInput extends HealthObservationInput {
  const _HealthObservationInput({required this.type, required this.effectiveAt, required this.primaryValue, this.recordId, this.startAt, this.endAt, this.secondaryValue}): super._();
  factory _HealthObservationInput.fromJson(Map<String, dynamic> json) => _$HealthObservationInputFromJson(json);

@override final  HealthObservationRecordType type;
@override final  DateTime effectiveAt;
@override final  double primaryValue;
@override final  String? recordId;
@override final  DateTime? startAt;
@override final  DateTime? endAt;
@override final  double? secondaryValue;

/// Create a copy of HealthObservationInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthObservationInputCopyWith<_HealthObservationInput> get copyWith => __$HealthObservationInputCopyWithImpl<_HealthObservationInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthObservationInputToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthObservationInput&&(identical(other.type, type) || other.type == type)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.primaryValue, primaryValue) || other.primaryValue == primaryValue)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.secondaryValue, secondaryValue) || other.secondaryValue == secondaryValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,effectiveAt,primaryValue,recordId,startAt,endAt,secondaryValue);

@override
String toString() {
  return 'HealthObservationInput(type: $type, effectiveAt: $effectiveAt, primaryValue: $primaryValue, recordId: $recordId, startAt: $startAt, endAt: $endAt, secondaryValue: $secondaryValue)';
}


}

/// @nodoc
abstract mixin class _$HealthObservationInputCopyWith<$Res> implements $HealthObservationInputCopyWith<$Res> {
  factory _$HealthObservationInputCopyWith(_HealthObservationInput value, $Res Function(_HealthObservationInput) _then) = __$HealthObservationInputCopyWithImpl;
@override @useResult
$Res call({
 HealthObservationRecordType type, DateTime effectiveAt, double primaryValue, String? recordId, DateTime? startAt, DateTime? endAt, double? secondaryValue
});




}
/// @nodoc
class __$HealthObservationInputCopyWithImpl<$Res>
    implements _$HealthObservationInputCopyWith<$Res> {
  __$HealthObservationInputCopyWithImpl(this._self, this._then);

  final _HealthObservationInput _self;
  final $Res Function(_HealthObservationInput) _then;

/// Create a copy of HealthObservationInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? effectiveAt = null,Object? primaryValue = null,Object? recordId = freezed,Object? startAt = freezed,Object? endAt = freezed,Object? secondaryValue = freezed,}) {
  return _then(_HealthObservationInput(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as HealthObservationRecordType,effectiveAt: null == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as DateTime,primaryValue: null == primaryValue ? _self.primaryValue : primaryValue // ignore: cast_nullable_to_non_nullable
as double,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime?,secondaryValue: freezed == secondaryValue ? _self.secondaryValue : secondaryValue // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
