// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_selection.dart';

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

// dart format on
