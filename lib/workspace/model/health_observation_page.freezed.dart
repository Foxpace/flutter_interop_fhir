// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_observation_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthObservationPage {

 HealthAvailability get availability; String get fhirVersion; DateTime get lastSyncedAt; List<ObservationSummary> get observations;
/// Create a copy of HealthObservationPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthObservationPageCopyWith<HealthObservationPage> get copyWith => _$HealthObservationPageCopyWithImpl<HealthObservationPage>(this as HealthObservationPage, _$identity);

  /// Serializes this HealthObservationPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthObservationPage&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.fhirVersion, fhirVersion) || other.fhirVersion == fhirVersion)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&const DeepCollectionEquality().equals(other.observations, observations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,availability,fhirVersion,lastSyncedAt,const DeepCollectionEquality().hash(observations));

@override
String toString() {
  return 'HealthObservationPage(availability: $availability, fhirVersion: $fhirVersion, lastSyncedAt: $lastSyncedAt, observations: $observations)';
}


}

/// @nodoc
abstract mixin class $HealthObservationPageCopyWith<$Res>  {
  factory $HealthObservationPageCopyWith(HealthObservationPage value, $Res Function(HealthObservationPage) _then) = _$HealthObservationPageCopyWithImpl;
@useResult
$Res call({
 HealthAvailability availability, String fhirVersion, DateTime lastSyncedAt, List<ObservationSummary> observations
});


$HealthAvailabilityCopyWith<$Res> get availability;

}
/// @nodoc
class _$HealthObservationPageCopyWithImpl<$Res>
    implements $HealthObservationPageCopyWith<$Res> {
  _$HealthObservationPageCopyWithImpl(this._self, this._then);

  final HealthObservationPage _self;
  final $Res Function(HealthObservationPage) _then;

/// Create a copy of HealthObservationPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? availability = null,Object? fhirVersion = null,Object? lastSyncedAt = null,Object? observations = null,}) {
  return _then(_self.copyWith(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as HealthAvailability,fhirVersion: null == fhirVersion ? _self.fhirVersion : fhirVersion // ignore: cast_nullable_to_non_nullable
as String,lastSyncedAt: null == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime,observations: null == observations ? _self.observations : observations // ignore: cast_nullable_to_non_nullable
as List<ObservationSummary>,
  ));
}
/// Create a copy of HealthObservationPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<$Res> get availability {
  
  return $HealthAvailabilityCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _HealthObservationPage implements HealthObservationPage {
  const _HealthObservationPage({required this.availability, required this.fhirVersion, required this.lastSyncedAt, final  List<ObservationSummary> observations = const <ObservationSummary>[]}): _observations = observations;
  factory _HealthObservationPage.fromJson(Map<String, dynamic> json) => _$HealthObservationPageFromJson(json);

@override final  HealthAvailability availability;
@override final  String fhirVersion;
@override final  DateTime lastSyncedAt;
 final  List<ObservationSummary> _observations;
@override@JsonKey() List<ObservationSummary> get observations {
  if (_observations is EqualUnmodifiableListView) return _observations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_observations);
}


/// Create a copy of HealthObservationPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthObservationPageCopyWith<_HealthObservationPage> get copyWith => __$HealthObservationPageCopyWithImpl<_HealthObservationPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthObservationPageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthObservationPage&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.fhirVersion, fhirVersion) || other.fhirVersion == fhirVersion)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&const DeepCollectionEquality().equals(other._observations, _observations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,availability,fhirVersion,lastSyncedAt,const DeepCollectionEquality().hash(_observations));

@override
String toString() {
  return 'HealthObservationPage(availability: $availability, fhirVersion: $fhirVersion, lastSyncedAt: $lastSyncedAt, observations: $observations)';
}


}

/// @nodoc
abstract mixin class _$HealthObservationPageCopyWith<$Res> implements $HealthObservationPageCopyWith<$Res> {
  factory _$HealthObservationPageCopyWith(_HealthObservationPage value, $Res Function(_HealthObservationPage) _then) = __$HealthObservationPageCopyWithImpl;
@override @useResult
$Res call({
 HealthAvailability availability, String fhirVersion, DateTime lastSyncedAt, List<ObservationSummary> observations
});


@override $HealthAvailabilityCopyWith<$Res> get availability;

}
/// @nodoc
class __$HealthObservationPageCopyWithImpl<$Res>
    implements _$HealthObservationPageCopyWith<$Res> {
  __$HealthObservationPageCopyWithImpl(this._self, this._then);

  final _HealthObservationPage _self;
  final $Res Function(_HealthObservationPage) _then;

/// Create a copy of HealthObservationPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? availability = null,Object? fhirVersion = null,Object? lastSyncedAt = null,Object? observations = null,}) {
  return _then(_HealthObservationPage(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as HealthAvailability,fhirVersion: null == fhirVersion ? _self.fhirVersion : fhirVersion // ignore: cast_nullable_to_non_nullable
as String,lastSyncedAt: null == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime,observations: null == observations ? _self._observations : observations // ignore: cast_nullable_to_non_nullable
as List<ObservationSummary>,
  ));
}

/// Create a copy of HealthObservationPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<$Res> get availability {
  
  return $HealthAvailabilityCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}
}

// dart format on
