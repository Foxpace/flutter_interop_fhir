// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthSnapshot {

 String get fhirVersion; DateTime get lastSyncedAt; List<PatientSummary> get patients; List<ObservationSummary> get observations;
/// Create a copy of HealthSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthSnapshotCopyWith<HealthSnapshot> get copyWith => _$HealthSnapshotCopyWithImpl<HealthSnapshot>(this as HealthSnapshot, _$identity);

  /// Serializes this HealthSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthSnapshot&&(identical(other.fhirVersion, fhirVersion) || other.fhirVersion == fhirVersion)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&const DeepCollectionEquality().equals(other.patients, patients)&&const DeepCollectionEquality().equals(other.observations, observations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fhirVersion,lastSyncedAt,const DeepCollectionEquality().hash(patients),const DeepCollectionEquality().hash(observations));

@override
String toString() {
  return 'HealthSnapshot(fhirVersion: $fhirVersion, lastSyncedAt: $lastSyncedAt, patients: $patients, observations: $observations)';
}


}

/// @nodoc
abstract mixin class $HealthSnapshotCopyWith<$Res>  {
  factory $HealthSnapshotCopyWith(HealthSnapshot value, $Res Function(HealthSnapshot) _then) = _$HealthSnapshotCopyWithImpl;
@useResult
$Res call({
 String fhirVersion, DateTime lastSyncedAt, List<PatientSummary> patients, List<ObservationSummary> observations
});




}
/// @nodoc
class _$HealthSnapshotCopyWithImpl<$Res>
    implements $HealthSnapshotCopyWith<$Res> {
  _$HealthSnapshotCopyWithImpl(this._self, this._then);

  final HealthSnapshot _self;
  final $Res Function(HealthSnapshot) _then;

/// Create a copy of HealthSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fhirVersion = null,Object? lastSyncedAt = null,Object? patients = null,Object? observations = null,}) {
  return _then(_self.copyWith(
fhirVersion: null == fhirVersion ? _self.fhirVersion : fhirVersion // ignore: cast_nullable_to_non_nullable
as String,lastSyncedAt: null == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime,patients: null == patients ? _self.patients : patients // ignore: cast_nullable_to_non_nullable
as List<PatientSummary>,observations: null == observations ? _self.observations : observations // ignore: cast_nullable_to_non_nullable
as List<ObservationSummary>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _HealthSnapshot extends HealthSnapshot {
  const _HealthSnapshot({required this.fhirVersion, required this.lastSyncedAt, final  List<PatientSummary> patients = const <PatientSummary>[], final  List<ObservationSummary> observations = const <ObservationSummary>[]}): _patients = patients,_observations = observations,super._();
  factory _HealthSnapshot.fromJson(Map<String, dynamic> json) => _$HealthSnapshotFromJson(json);

@override final  String fhirVersion;
@override final  DateTime lastSyncedAt;
 final  List<PatientSummary> _patients;
@override@JsonKey() List<PatientSummary> get patients {
  if (_patients is EqualUnmodifiableListView) return _patients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_patients);
}

 final  List<ObservationSummary> _observations;
@override@JsonKey() List<ObservationSummary> get observations {
  if (_observations is EqualUnmodifiableListView) return _observations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_observations);
}


/// Create a copy of HealthSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthSnapshotCopyWith<_HealthSnapshot> get copyWith => __$HealthSnapshotCopyWithImpl<_HealthSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthSnapshot&&(identical(other.fhirVersion, fhirVersion) || other.fhirVersion == fhirVersion)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&const DeepCollectionEquality().equals(other._patients, _patients)&&const DeepCollectionEquality().equals(other._observations, _observations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fhirVersion,lastSyncedAt,const DeepCollectionEquality().hash(_patients),const DeepCollectionEquality().hash(_observations));

@override
String toString() {
  return 'HealthSnapshot(fhirVersion: $fhirVersion, lastSyncedAt: $lastSyncedAt, patients: $patients, observations: $observations)';
}


}

/// @nodoc
abstract mixin class _$HealthSnapshotCopyWith<$Res> implements $HealthSnapshotCopyWith<$Res> {
  factory _$HealthSnapshotCopyWith(_HealthSnapshot value, $Res Function(_HealthSnapshot) _then) = __$HealthSnapshotCopyWithImpl;
@override @useResult
$Res call({
 String fhirVersion, DateTime lastSyncedAt, List<PatientSummary> patients, List<ObservationSummary> observations
});




}
/// @nodoc
class __$HealthSnapshotCopyWithImpl<$Res>
    implements _$HealthSnapshotCopyWith<$Res> {
  __$HealthSnapshotCopyWithImpl(this._self, this._then);

  final _HealthSnapshot _self;
  final $Res Function(_HealthSnapshot) _then;

/// Create a copy of HealthSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fhirVersion = null,Object? lastSyncedAt = null,Object? patients = null,Object? observations = null,}) {
  return _then(_HealthSnapshot(
fhirVersion: null == fhirVersion ? _self.fhirVersion : fhirVersion // ignore: cast_nullable_to_non_nullable
as String,lastSyncedAt: null == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime,patients: null == patients ? _self._patients : patients // ignore: cast_nullable_to_non_nullable
as List<PatientSummary>,observations: null == observations ? _self._observations : observations // ignore: cast_nullable_to_non_nullable
as List<ObservationSummary>,
  ));
}


}

// dart format on
