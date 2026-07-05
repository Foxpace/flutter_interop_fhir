// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patient_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PatientState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PatientState()';
}


}

/// @nodoc
class $PatientStateCopyWith<$Res>  {
$PatientStateCopyWith(PatientState _, $Res Function(PatientState) __);
}



/// @nodoc


class PatientStateInitial extends PatientState {
  const PatientStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PatientState.initial()';
}


}




/// @nodoc


class PatientStateLoading extends PatientState {
  const PatientStateLoading({this.previous}): super._();
  

 final  PatientStateLoaded? previous;

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatientStateLoadingCopyWith<PatientStateLoading> get copyWith => _$PatientStateLoadingCopyWithImpl<PatientStateLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientStateLoading&&const DeepCollectionEquality().equals(other.previous, previous));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(previous));

@override
String toString() {
  return 'PatientState.loading(previous: $previous)';
}


}

/// @nodoc
abstract mixin class $PatientStateLoadingCopyWith<$Res> implements $PatientStateCopyWith<$Res> {
  factory $PatientStateLoadingCopyWith(PatientStateLoading value, $Res Function(PatientStateLoading) _then) = _$PatientStateLoadingCopyWithImpl;
@useResult
$Res call({
 PatientStateLoaded? previous
});




}
/// @nodoc
class _$PatientStateLoadingCopyWithImpl<$Res>
    implements $PatientStateLoadingCopyWith<$Res> {
  _$PatientStateLoadingCopyWithImpl(this._self, this._then);

  final PatientStateLoading _self;
  final $Res Function(PatientStateLoading) _then;

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? previous = freezed,}) {
  return _then(PatientStateLoading(
previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as PatientStateLoaded?,
  ));
}


}

/// @nodoc


class PatientStateLoaded extends PatientState {
  const PatientStateLoaded({required this.availability, final  List<LocalPatientProfile> profiles = const <LocalPatientProfile>[], this.patientSelection = const HealthPatientSelection(), this.snapshot}): _profiles = profiles,super._();
  

 final  HealthAvailability availability;
 final  List<LocalPatientProfile> _profiles;
@JsonKey() List<LocalPatientProfile> get profiles {
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_profiles);
}

@JsonKey() final  HealthPatientSelection patientSelection;
 final  HealthSnapshot? snapshot;

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatientStateLoadedCopyWith<PatientStateLoaded> get copyWith => _$PatientStateLoadedCopyWithImpl<PatientStateLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientStateLoaded&&(identical(other.availability, availability) || other.availability == availability)&&const DeepCollectionEquality().equals(other._profiles, _profiles)&&(identical(other.patientSelection, patientSelection) || other.patientSelection == patientSelection)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot));
}


@override
int get hashCode => Object.hash(runtimeType,availability,const DeepCollectionEquality().hash(_profiles),patientSelection,snapshot);

@override
String toString() {
  return 'PatientState.loaded(availability: $availability, profiles: $profiles, patientSelection: $patientSelection, snapshot: $snapshot)';
}


}

/// @nodoc
abstract mixin class $PatientStateLoadedCopyWith<$Res> implements $PatientStateCopyWith<$Res> {
  factory $PatientStateLoadedCopyWith(PatientStateLoaded value, $Res Function(PatientStateLoaded) _then) = _$PatientStateLoadedCopyWithImpl;
@useResult
$Res call({
 HealthAvailability availability, List<LocalPatientProfile> profiles, HealthPatientSelection patientSelection, HealthSnapshot? snapshot
});


$HealthAvailabilityCopyWith<$Res> get availability;$HealthPatientSelectionCopyWith<$Res> get patientSelection;$HealthSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class _$PatientStateLoadedCopyWithImpl<$Res>
    implements $PatientStateLoadedCopyWith<$Res> {
  _$PatientStateLoadedCopyWithImpl(this._self, this._then);

  final PatientStateLoaded _self;
  final $Res Function(PatientStateLoaded) _then;

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? availability = null,Object? profiles = null,Object? patientSelection = null,Object? snapshot = freezed,}) {
  return _then(PatientStateLoaded(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as HealthAvailability,profiles: null == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<LocalPatientProfile>,patientSelection: null == patientSelection ? _self.patientSelection : patientSelection // ignore: cast_nullable_to_non_nullable
as HealthPatientSelection,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as HealthSnapshot?,
  ));
}

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<$Res> get availability {
  
  return $HealthAvailabilityCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthPatientSelectionCopyWith<$Res> get patientSelection {
  
  return $HealthPatientSelectionCopyWith<$Res>(_self.patientSelection, (value) {
    return _then(_self.copyWith(patientSelection: value));
  });
}/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthSnapshotCopyWith<$Res>? get snapshot {
    if (_self.snapshot == null) {
    return null;
  }

  return $HealthSnapshotCopyWith<$Res>(_self.snapshot!, (value) {
    return _then(_self.copyWith(snapshot: value));
  });
}
}

/// @nodoc


class PatientStateError extends PatientState {
  const PatientStateError({required this.errorInfo, this.previous}): super._();
  

 final  ErrorInfo errorInfo;
 final  PatientStateLoaded? previous;

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatientStateErrorCopyWith<PatientStateError> get copyWith => _$PatientStateErrorCopyWithImpl<PatientStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientStateError&&(identical(other.errorInfo, errorInfo) || other.errorInfo == errorInfo)&&const DeepCollectionEquality().equals(other.previous, previous));
}


@override
int get hashCode => Object.hash(runtimeType,errorInfo,const DeepCollectionEquality().hash(previous));

@override
String toString() {
  return 'PatientState.error(errorInfo: $errorInfo, previous: $previous)';
}


}

/// @nodoc
abstract mixin class $PatientStateErrorCopyWith<$Res> implements $PatientStateCopyWith<$Res> {
  factory $PatientStateErrorCopyWith(PatientStateError value, $Res Function(PatientStateError) _then) = _$PatientStateErrorCopyWithImpl;
@useResult
$Res call({
 ErrorInfo errorInfo, PatientStateLoaded? previous
});


$ErrorInfoCopyWith<$Res> get errorInfo;

}
/// @nodoc
class _$PatientStateErrorCopyWithImpl<$Res>
    implements $PatientStateErrorCopyWith<$Res> {
  _$PatientStateErrorCopyWithImpl(this._self, this._then);

  final PatientStateError _self;
  final $Res Function(PatientStateError) _then;

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorInfo = null,Object? previous = freezed,}) {
  return _then(PatientStateError(
errorInfo: null == errorInfo ? _self.errorInfo : errorInfo // ignore: cast_nullable_to_non_nullable
as ErrorInfo,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as PatientStateLoaded?,
  ));
}

/// Create a copy of PatientState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ErrorInfoCopyWith<$Res> get errorInfo {
  
  return $ErrorInfoCopyWith<$Res>(_self.errorInfo, (value) {
    return _then(_self.copyWith(errorInfo: value));
  });
}
}

// dart format on
