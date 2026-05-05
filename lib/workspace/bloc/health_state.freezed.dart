// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HealthPatientSelection {

 List<PatientSummary> get patientOptions; PatientSummary? get selectedPatient; LocalPatientProfile? get selectedOwnedProfile;
/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthPatientSelectionCopyWith<HealthPatientSelection> get copyWith => _$HealthPatientSelectionCopyWithImpl<HealthPatientSelection>(this as HealthPatientSelection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthPatientSelection&&const DeepCollectionEquality().equals(other.patientOptions, patientOptions)&&(identical(other.selectedPatient, selectedPatient) || other.selectedPatient == selectedPatient)&&(identical(other.selectedOwnedProfile, selectedOwnedProfile) || other.selectedOwnedProfile == selectedOwnedProfile));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(patientOptions),selectedPatient,selectedOwnedProfile);

@override
String toString() {
  return 'HealthPatientSelection(patientOptions: $patientOptions, selectedPatient: $selectedPatient, selectedOwnedProfile: $selectedOwnedProfile)';
}


}

/// @nodoc
abstract mixin class $HealthPatientSelectionCopyWith<$Res>  {
  factory $HealthPatientSelectionCopyWith(HealthPatientSelection value, $Res Function(HealthPatientSelection) _then) = _$HealthPatientSelectionCopyWithImpl;
@useResult
$Res call({
 List<PatientSummary> patientOptions, PatientSummary? selectedPatient, LocalPatientProfile? selectedOwnedProfile
});


$PatientSummaryCopyWith<$Res>? get selectedPatient;$LocalPatientProfileCopyWith<$Res>? get selectedOwnedProfile;

}
/// @nodoc
class _$HealthPatientSelectionCopyWithImpl<$Res>
    implements $HealthPatientSelectionCopyWith<$Res> {
  _$HealthPatientSelectionCopyWithImpl(this._self, this._then);

  final HealthPatientSelection _self;
  final $Res Function(HealthPatientSelection) _then;

/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? patientOptions = null,Object? selectedPatient = freezed,Object? selectedOwnedProfile = freezed,}) {
  return _then(_self.copyWith(
patientOptions: null == patientOptions ? _self.patientOptions : patientOptions // ignore: cast_nullable_to_non_nullable
as List<PatientSummary>,selectedPatient: freezed == selectedPatient ? _self.selectedPatient : selectedPatient // ignore: cast_nullable_to_non_nullable
as PatientSummary?,selectedOwnedProfile: freezed == selectedOwnedProfile ? _self.selectedOwnedProfile : selectedOwnedProfile // ignore: cast_nullable_to_non_nullable
as LocalPatientProfile?,
  ));
}
/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PatientSummaryCopyWith<$Res>? get selectedPatient {
    if (_self.selectedPatient == null) {
    return null;
  }

  return $PatientSummaryCopyWith<$Res>(_self.selectedPatient!, (value) {
    return _then(_self.copyWith(selectedPatient: value));
  });
}/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalPatientProfileCopyWith<$Res>? get selectedOwnedProfile {
    if (_self.selectedOwnedProfile == null) {
    return null;
  }

  return $LocalPatientProfileCopyWith<$Res>(_self.selectedOwnedProfile!, (value) {
    return _then(_self.copyWith(selectedOwnedProfile: value));
  });
}
}



/// @nodoc


class _HealthPatientSelection extends HealthPatientSelection {
  const _HealthPatientSelection({final  List<PatientSummary> patientOptions = const <PatientSummary>[], this.selectedPatient, this.selectedOwnedProfile}): _patientOptions = patientOptions,super._();
  

 final  List<PatientSummary> _patientOptions;
@override@JsonKey() List<PatientSummary> get patientOptions {
  if (_patientOptions is EqualUnmodifiableListView) return _patientOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_patientOptions);
}

@override final  PatientSummary? selectedPatient;
@override final  LocalPatientProfile? selectedOwnedProfile;

/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthPatientSelectionCopyWith<_HealthPatientSelection> get copyWith => __$HealthPatientSelectionCopyWithImpl<_HealthPatientSelection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthPatientSelection&&const DeepCollectionEquality().equals(other._patientOptions, _patientOptions)&&(identical(other.selectedPatient, selectedPatient) || other.selectedPatient == selectedPatient)&&(identical(other.selectedOwnedProfile, selectedOwnedProfile) || other.selectedOwnedProfile == selectedOwnedProfile));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_patientOptions),selectedPatient,selectedOwnedProfile);

@override
String toString() {
  return 'HealthPatientSelection(patientOptions: $patientOptions, selectedPatient: $selectedPatient, selectedOwnedProfile: $selectedOwnedProfile)';
}


}

/// @nodoc
abstract mixin class _$HealthPatientSelectionCopyWith<$Res> implements $HealthPatientSelectionCopyWith<$Res> {
  factory _$HealthPatientSelectionCopyWith(_HealthPatientSelection value, $Res Function(_HealthPatientSelection) _then) = __$HealthPatientSelectionCopyWithImpl;
@override @useResult
$Res call({
 List<PatientSummary> patientOptions, PatientSummary? selectedPatient, LocalPatientProfile? selectedOwnedProfile
});


@override $PatientSummaryCopyWith<$Res>? get selectedPatient;@override $LocalPatientProfileCopyWith<$Res>? get selectedOwnedProfile;

}
/// @nodoc
class __$HealthPatientSelectionCopyWithImpl<$Res>
    implements _$HealthPatientSelectionCopyWith<$Res> {
  __$HealthPatientSelectionCopyWithImpl(this._self, this._then);

  final _HealthPatientSelection _self;
  final $Res Function(_HealthPatientSelection) _then;

/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? patientOptions = null,Object? selectedPatient = freezed,Object? selectedOwnedProfile = freezed,}) {
  return _then(_HealthPatientSelection(
patientOptions: null == patientOptions ? _self._patientOptions : patientOptions // ignore: cast_nullable_to_non_nullable
as List<PatientSummary>,selectedPatient: freezed == selectedPatient ? _self.selectedPatient : selectedPatient // ignore: cast_nullable_to_non_nullable
as PatientSummary?,selectedOwnedProfile: freezed == selectedOwnedProfile ? _self.selectedOwnedProfile : selectedOwnedProfile // ignore: cast_nullable_to_non_nullable
as LocalPatientProfile?,
  ));
}

/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PatientSummaryCopyWith<$Res>? get selectedPatient {
    if (_self.selectedPatient == null) {
    return null;
  }

  return $PatientSummaryCopyWith<$Res>(_self.selectedPatient!, (value) {
    return _then(_self.copyWith(selectedPatient: value));
  });
}/// Create a copy of HealthPatientSelection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalPatientProfileCopyWith<$Res>? get selectedOwnedProfile {
    if (_self.selectedOwnedProfile == null) {
    return null;
  }

  return $LocalPatientProfileCopyWith<$Res>(_self.selectedOwnedProfile!, (value) {
    return _then(_self.copyWith(selectedOwnedProfile: value));
  });
}
}

/// @nodoc
mixin _$HealthObservationSelection {

 ObservationKind? get selectedKind; List<ObservationSummary> get filteredObservations;
/// Create a copy of HealthObservationSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthObservationSelectionCopyWith<HealthObservationSelection> get copyWith => _$HealthObservationSelectionCopyWithImpl<HealthObservationSelection>(this as HealthObservationSelection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthObservationSelection&&(identical(other.selectedKind, selectedKind) || other.selectedKind == selectedKind)&&const DeepCollectionEquality().equals(other.filteredObservations, filteredObservations));
}


@override
int get hashCode => Object.hash(runtimeType,selectedKind,const DeepCollectionEquality().hash(filteredObservations));

@override
String toString() {
  return 'HealthObservationSelection(selectedKind: $selectedKind, filteredObservations: $filteredObservations)';
}


}

/// @nodoc
abstract mixin class $HealthObservationSelectionCopyWith<$Res>  {
  factory $HealthObservationSelectionCopyWith(HealthObservationSelection value, $Res Function(HealthObservationSelection) _then) = _$HealthObservationSelectionCopyWithImpl;
@useResult
$Res call({
 ObservationKind? selectedKind, List<ObservationSummary> filteredObservations
});




}
/// @nodoc
class _$HealthObservationSelectionCopyWithImpl<$Res>
    implements $HealthObservationSelectionCopyWith<$Res> {
  _$HealthObservationSelectionCopyWithImpl(this._self, this._then);

  final HealthObservationSelection _self;
  final $Res Function(HealthObservationSelection) _then;

/// Create a copy of HealthObservationSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedKind = freezed,Object? filteredObservations = null,}) {
  return _then(_self.copyWith(
selectedKind: freezed == selectedKind ? _self.selectedKind : selectedKind // ignore: cast_nullable_to_non_nullable
as ObservationKind?,filteredObservations: null == filteredObservations ? _self.filteredObservations : filteredObservations // ignore: cast_nullable_to_non_nullable
as List<ObservationSummary>,
  ));
}

}



/// @nodoc


class _HealthObservationSelection extends HealthObservationSelection {
  const _HealthObservationSelection({this.selectedKind, final  List<ObservationSummary> filteredObservations = const <ObservationSummary>[]}): _filteredObservations = filteredObservations,super._();
  

@override final  ObservationKind? selectedKind;
 final  List<ObservationSummary> _filteredObservations;
@override@JsonKey() List<ObservationSummary> get filteredObservations {
  if (_filteredObservations is EqualUnmodifiableListView) return _filteredObservations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredObservations);
}


/// Create a copy of HealthObservationSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthObservationSelectionCopyWith<_HealthObservationSelection> get copyWith => __$HealthObservationSelectionCopyWithImpl<_HealthObservationSelection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthObservationSelection&&(identical(other.selectedKind, selectedKind) || other.selectedKind == selectedKind)&&const DeepCollectionEquality().equals(other._filteredObservations, _filteredObservations));
}


@override
int get hashCode => Object.hash(runtimeType,selectedKind,const DeepCollectionEquality().hash(_filteredObservations));

@override
String toString() {
  return 'HealthObservationSelection(selectedKind: $selectedKind, filteredObservations: $filteredObservations)';
}


}

/// @nodoc
abstract mixin class _$HealthObservationSelectionCopyWith<$Res> implements $HealthObservationSelectionCopyWith<$Res> {
  factory _$HealthObservationSelectionCopyWith(_HealthObservationSelection value, $Res Function(_HealthObservationSelection) _then) = __$HealthObservationSelectionCopyWithImpl;
@override @useResult
$Res call({
 ObservationKind? selectedKind, List<ObservationSummary> filteredObservations
});




}
/// @nodoc
class __$HealthObservationSelectionCopyWithImpl<$Res>
    implements _$HealthObservationSelectionCopyWith<$Res> {
  __$HealthObservationSelectionCopyWithImpl(this._self, this._then);

  final _HealthObservationSelection _self;
  final $Res Function(_HealthObservationSelection) _then;

/// Create a copy of HealthObservationSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedKind = freezed,Object? filteredObservations = null,}) {
  return _then(_HealthObservationSelection(
selectedKind: freezed == selectedKind ? _self.selectedKind : selectedKind // ignore: cast_nullable_to_non_nullable
as ObservationKind?,filteredObservations: null == filteredObservations ? _self._filteredObservations : filteredObservations // ignore: cast_nullable_to_non_nullable
as List<ObservationSummary>,
  ));
}


}

/// @nodoc
mixin _$HealthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HealthState()';
}


}

/// @nodoc
class $HealthStateCopyWith<$Res>  {
$HealthStateCopyWith(HealthState _, $Res Function(HealthState) __);
}



/// @nodoc


class HealthStateInitial extends HealthState {
  const HealthStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HealthState.initial()';
}


}




/// @nodoc


class HealthStateLoading extends HealthState {
  const HealthStateLoading({this.previous}): super._();
  

 final  HealthStateLoaded? previous;

/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthStateLoadingCopyWith<HealthStateLoading> get copyWith => _$HealthStateLoadingCopyWithImpl<HealthStateLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthStateLoading&&const DeepCollectionEquality().equals(other.previous, previous));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(previous));

@override
String toString() {
  return 'HealthState.loading(previous: $previous)';
}


}

/// @nodoc
abstract mixin class $HealthStateLoadingCopyWith<$Res> implements $HealthStateCopyWith<$Res> {
  factory $HealthStateLoadingCopyWith(HealthStateLoading value, $Res Function(HealthStateLoading) _then) = _$HealthStateLoadingCopyWithImpl;
@useResult
$Res call({
 HealthStateLoaded? previous
});




}
/// @nodoc
class _$HealthStateLoadingCopyWithImpl<$Res>
    implements $HealthStateLoadingCopyWith<$Res> {
  _$HealthStateLoadingCopyWithImpl(this._self, this._then);

  final HealthStateLoading _self;
  final $Res Function(HealthStateLoading) _then;

/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? previous = freezed,}) {
  return _then(HealthStateLoading(
previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as HealthStateLoaded?,
  ));
}


}

/// @nodoc


class HealthStateLoaded extends HealthState {
  const HealthStateLoaded({required this.availability, final  List<LocalPatientProfile> profiles = const <LocalPatientProfile>[], this.patientSelection = const HealthPatientSelection(), this.observationSelection = const HealthObservationSelection(), this.snapshot}): _profiles = profiles,super._();
  

 final  HealthAvailability availability;
 final  List<LocalPatientProfile> _profiles;
@JsonKey() List<LocalPatientProfile> get profiles {
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_profiles);
}

@JsonKey() final  HealthPatientSelection patientSelection;
@JsonKey() final  HealthObservationSelection observationSelection;
 final  HealthSnapshot? snapshot;

/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthStateLoadedCopyWith<HealthStateLoaded> get copyWith => _$HealthStateLoadedCopyWithImpl<HealthStateLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthStateLoaded&&(identical(other.availability, availability) || other.availability == availability)&&const DeepCollectionEquality().equals(other._profiles, _profiles)&&(identical(other.patientSelection, patientSelection) || other.patientSelection == patientSelection)&&(identical(other.observationSelection, observationSelection) || other.observationSelection == observationSelection)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot));
}


@override
int get hashCode => Object.hash(runtimeType,availability,const DeepCollectionEquality().hash(_profiles),patientSelection,observationSelection,snapshot);

@override
String toString() {
  return 'HealthState.loaded(availability: $availability, profiles: $profiles, patientSelection: $patientSelection, observationSelection: $observationSelection, snapshot: $snapshot)';
}


}

/// @nodoc
abstract mixin class $HealthStateLoadedCopyWith<$Res> implements $HealthStateCopyWith<$Res> {
  factory $HealthStateLoadedCopyWith(HealthStateLoaded value, $Res Function(HealthStateLoaded) _then) = _$HealthStateLoadedCopyWithImpl;
@useResult
$Res call({
 HealthAvailability availability, List<LocalPatientProfile> profiles, HealthPatientSelection patientSelection, HealthObservationSelection observationSelection, HealthSnapshot? snapshot
});


$HealthAvailabilityCopyWith<$Res> get availability;$HealthPatientSelectionCopyWith<$Res> get patientSelection;$HealthObservationSelectionCopyWith<$Res> get observationSelection;$HealthSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class _$HealthStateLoadedCopyWithImpl<$Res>
    implements $HealthStateLoadedCopyWith<$Res> {
  _$HealthStateLoadedCopyWithImpl(this._self, this._then);

  final HealthStateLoaded _self;
  final $Res Function(HealthStateLoaded) _then;

/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? availability = null,Object? profiles = null,Object? patientSelection = null,Object? observationSelection = null,Object? snapshot = freezed,}) {
  return _then(HealthStateLoaded(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as HealthAvailability,profiles: null == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<LocalPatientProfile>,patientSelection: null == patientSelection ? _self.patientSelection : patientSelection // ignore: cast_nullable_to_non_nullable
as HealthPatientSelection,observationSelection: null == observationSelection ? _self.observationSelection : observationSelection // ignore: cast_nullable_to_non_nullable
as HealthObservationSelection,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as HealthSnapshot?,
  ));
}

/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<$Res> get availability {
  
  return $HealthAvailabilityCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthPatientSelectionCopyWith<$Res> get patientSelection {
  
  return $HealthPatientSelectionCopyWith<$Res>(_self.patientSelection, (value) {
    return _then(_self.copyWith(patientSelection: value));
  });
}/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthObservationSelectionCopyWith<$Res> get observationSelection {
  
  return $HealthObservationSelectionCopyWith<$Res>(_self.observationSelection, (value) {
    return _then(_self.copyWith(observationSelection: value));
  });
}/// Create a copy of HealthState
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


class HealthStateError extends HealthState {
  const HealthStateError({required this.errorInfo, this.previous}): super._();
  

 final  ErrorInfo errorInfo;
 final  HealthStateLoaded? previous;

/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthStateErrorCopyWith<HealthStateError> get copyWith => _$HealthStateErrorCopyWithImpl<HealthStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthStateError&&(identical(other.errorInfo, errorInfo) || other.errorInfo == errorInfo)&&const DeepCollectionEquality().equals(other.previous, previous));
}


@override
int get hashCode => Object.hash(runtimeType,errorInfo,const DeepCollectionEquality().hash(previous));

@override
String toString() {
  return 'HealthState.error(errorInfo: $errorInfo, previous: $previous)';
}


}

/// @nodoc
abstract mixin class $HealthStateErrorCopyWith<$Res> implements $HealthStateCopyWith<$Res> {
  factory $HealthStateErrorCopyWith(HealthStateError value, $Res Function(HealthStateError) _then) = _$HealthStateErrorCopyWithImpl;
@useResult
$Res call({
 ErrorInfo errorInfo, HealthStateLoaded? previous
});


$ErrorInfoCopyWith<$Res> get errorInfo;

}
/// @nodoc
class _$HealthStateErrorCopyWithImpl<$Res>
    implements $HealthStateErrorCopyWith<$Res> {
  _$HealthStateErrorCopyWithImpl(this._self, this._then);

  final HealthStateError _self;
  final $Res Function(HealthStateError) _then;

/// Create a copy of HealthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorInfo = null,Object? previous = freezed,}) {
  return _then(HealthStateError(
errorInfo: null == errorInfo ? _self.errorInfo : errorInfo // ignore: cast_nullable_to_non_nullable
as ErrorInfo,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as HealthStateLoaded?,
  ));
}

/// Create a copy of HealthState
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
