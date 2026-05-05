// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_availability.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthAvailability {

 HealthRuntimeStatus get status; HealthAccessLevel get access; String get platformMessage;
/// Create a copy of HealthAvailability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<HealthAvailability> get copyWith => _$HealthAvailabilityCopyWithImpl<HealthAvailability>(this as HealthAvailability, _$identity);

  /// Serializes this HealthAvailability to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthAvailability&&(identical(other.status, status) || other.status == status)&&(identical(other.access, access) || other.access == access)&&(identical(other.platformMessage, platformMessage) || other.platformMessage == platformMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,access,platformMessage);

@override
String toString() {
  return 'HealthAvailability(status: $status, access: $access, platformMessage: $platformMessage)';
}


}

/// @nodoc
abstract mixin class $HealthAvailabilityCopyWith<$Res>  {
  factory $HealthAvailabilityCopyWith(HealthAvailability value, $Res Function(HealthAvailability) _then) = _$HealthAvailabilityCopyWithImpl;
@useResult
$Res call({
 HealthRuntimeStatus status, HealthAccessLevel access, String platformMessage
});




}
/// @nodoc
class _$HealthAvailabilityCopyWithImpl<$Res>
    implements $HealthAvailabilityCopyWith<$Res> {
  _$HealthAvailabilityCopyWithImpl(this._self, this._then);

  final HealthAvailability _self;
  final $Res Function(HealthAvailability) _then;

/// Create a copy of HealthAvailability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? access = null,Object? platformMessage = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HealthRuntimeStatus,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as HealthAccessLevel,platformMessage: null == platformMessage ? _self.platformMessage : platformMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _HealthAvailability extends HealthAvailability {
  const _HealthAvailability({this.status = HealthRuntimeStatus.unsupported, this.access = HealthAccessLevel.none, this.platformMessage = ''}): super._();
  factory _HealthAvailability.fromJson(Map<String, dynamic> json) => _$HealthAvailabilityFromJson(json);

@override@JsonKey() final  HealthRuntimeStatus status;
@override@JsonKey() final  HealthAccessLevel access;
@override@JsonKey() final  String platformMessage;

/// Create a copy of HealthAvailability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthAvailabilityCopyWith<_HealthAvailability> get copyWith => __$HealthAvailabilityCopyWithImpl<_HealthAvailability>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthAvailabilityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthAvailability&&(identical(other.status, status) || other.status == status)&&(identical(other.access, access) || other.access == access)&&(identical(other.platformMessage, platformMessage) || other.platformMessage == platformMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,access,platformMessage);

@override
String toString() {
  return 'HealthAvailability(status: $status, access: $access, platformMessage: $platformMessage)';
}


}

/// @nodoc
abstract mixin class _$HealthAvailabilityCopyWith<$Res> implements $HealthAvailabilityCopyWith<$Res> {
  factory _$HealthAvailabilityCopyWith(_HealthAvailability value, $Res Function(_HealthAvailability) _then) = __$HealthAvailabilityCopyWithImpl;
@override @useResult
$Res call({
 HealthRuntimeStatus status, HealthAccessLevel access, String platformMessage
});




}
/// @nodoc
class __$HealthAvailabilityCopyWithImpl<$Res>
    implements _$HealthAvailabilityCopyWith<$Res> {
  __$HealthAvailabilityCopyWithImpl(this._self, this._then);

  final _HealthAvailability _self;
  final $Res Function(_HealthAvailability) _then;

/// Create a copy of HealthAvailability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? access = null,Object? platformMessage = null,}) {
  return _then(_HealthAvailability(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as HealthRuntimeStatus,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as HealthAccessLevel,platformMessage: null == platformMessage ? _self.platformMessage : platformMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
