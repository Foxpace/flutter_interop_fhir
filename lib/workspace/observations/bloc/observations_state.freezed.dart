// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observations_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObservationsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObservationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObservationsState()';
}


}

/// @nodoc
class $ObservationsStateCopyWith<$Res>  {
$ObservationsStateCopyWith(ObservationsState _, $Res Function(ObservationsState) __);
}



/// @nodoc


class ObservationsStateInitial extends ObservationsState {
  const ObservationsStateInitial(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObservationsStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ObservationsState.initial()';
}


}




/// @nodoc


class ObservationsStateLoading extends ObservationsState {
  const ObservationsStateLoading({this.previous}): super._();
  

 final  ObservationsStateLoaded? previous;

/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObservationsStateLoadingCopyWith<ObservationsStateLoading> get copyWith => _$ObservationsStateLoadingCopyWithImpl<ObservationsStateLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObservationsStateLoading&&const DeepCollectionEquality().equals(other.previous, previous));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(previous));

@override
String toString() {
  return 'ObservationsState.loading(previous: $previous)';
}


}

/// @nodoc
abstract mixin class $ObservationsStateLoadingCopyWith<$Res> implements $ObservationsStateCopyWith<$Res> {
  factory $ObservationsStateLoadingCopyWith(ObservationsStateLoading value, $Res Function(ObservationsStateLoading) _then) = _$ObservationsStateLoadingCopyWithImpl;
@useResult
$Res call({
 ObservationsStateLoaded? previous
});




}
/// @nodoc
class _$ObservationsStateLoadingCopyWithImpl<$Res>
    implements $ObservationsStateLoadingCopyWith<$Res> {
  _$ObservationsStateLoadingCopyWithImpl(this._self, this._then);

  final ObservationsStateLoading _self;
  final $Res Function(ObservationsStateLoading) _then;

/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? previous = freezed,}) {
  return _then(ObservationsStateLoading(
previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as ObservationsStateLoaded?,
  ));
}


}

/// @nodoc


class ObservationsStateLoaded extends ObservationsState {
  const ObservationsStateLoaded({required this.availability, this.range = HealthObservationRange.lastMonth, this.observationSelection = const HealthObservationSelection(), this.snapshot}): super._();
  

 final  HealthAvailability availability;
@JsonKey() final  HealthObservationRange range;
@JsonKey() final  HealthObservationSelection observationSelection;
 final  HealthSnapshot? snapshot;

/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObservationsStateLoadedCopyWith<ObservationsStateLoaded> get copyWith => _$ObservationsStateLoadedCopyWithImpl<ObservationsStateLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObservationsStateLoaded&&(identical(other.availability, availability) || other.availability == availability)&&(identical(other.range, range) || other.range == range)&&(identical(other.observationSelection, observationSelection) || other.observationSelection == observationSelection)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot));
}


@override
int get hashCode => Object.hash(runtimeType,availability,range,observationSelection,snapshot);

@override
String toString() {
  return 'ObservationsState.loaded(availability: $availability, range: $range, observationSelection: $observationSelection, snapshot: $snapshot)';
}


}

/// @nodoc
abstract mixin class $ObservationsStateLoadedCopyWith<$Res> implements $ObservationsStateCopyWith<$Res> {
  factory $ObservationsStateLoadedCopyWith(ObservationsStateLoaded value, $Res Function(ObservationsStateLoaded) _then) = _$ObservationsStateLoadedCopyWithImpl;
@useResult
$Res call({
 HealthAvailability availability, HealthObservationRange range, HealthObservationSelection observationSelection, HealthSnapshot? snapshot
});


$HealthAvailabilityCopyWith<$Res> get availability;$HealthObservationSelectionCopyWith<$Res> get observationSelection;$HealthSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class _$ObservationsStateLoadedCopyWithImpl<$Res>
    implements $ObservationsStateLoadedCopyWith<$Res> {
  _$ObservationsStateLoadedCopyWithImpl(this._self, this._then);

  final ObservationsStateLoaded _self;
  final $Res Function(ObservationsStateLoaded) _then;

/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? availability = null,Object? range = null,Object? observationSelection = null,Object? snapshot = freezed,}) {
  return _then(ObservationsStateLoaded(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as HealthAvailability,range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as HealthObservationRange,observationSelection: null == observationSelection ? _self.observationSelection : observationSelection // ignore: cast_nullable_to_non_nullable
as HealthObservationSelection,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as HealthSnapshot?,
  ));
}

/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<$Res> get availability {
  
  return $HealthAvailabilityCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthObservationSelectionCopyWith<$Res> get observationSelection {
  
  return $HealthObservationSelectionCopyWith<$Res>(_self.observationSelection, (value) {
    return _then(_self.copyWith(observationSelection: value));
  });
}/// Create a copy of ObservationsState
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


class ObservationsStateError extends ObservationsState {
  const ObservationsStateError({required this.errorInfo, this.previous}): super._();
  

 final  ErrorInfo errorInfo;
 final  ObservationsStateLoaded? previous;

/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObservationsStateErrorCopyWith<ObservationsStateError> get copyWith => _$ObservationsStateErrorCopyWithImpl<ObservationsStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObservationsStateError&&(identical(other.errorInfo, errorInfo) || other.errorInfo == errorInfo)&&const DeepCollectionEquality().equals(other.previous, previous));
}


@override
int get hashCode => Object.hash(runtimeType,errorInfo,const DeepCollectionEquality().hash(previous));

@override
String toString() {
  return 'ObservationsState.error(errorInfo: $errorInfo, previous: $previous)';
}


}

/// @nodoc
abstract mixin class $ObservationsStateErrorCopyWith<$Res> implements $ObservationsStateCopyWith<$Res> {
  factory $ObservationsStateErrorCopyWith(ObservationsStateError value, $Res Function(ObservationsStateError) _then) = _$ObservationsStateErrorCopyWithImpl;
@useResult
$Res call({
 ErrorInfo errorInfo, ObservationsStateLoaded? previous
});


$ErrorInfoCopyWith<$Res> get errorInfo;

}
/// @nodoc
class _$ObservationsStateErrorCopyWithImpl<$Res>
    implements $ObservationsStateErrorCopyWith<$Res> {
  _$ObservationsStateErrorCopyWithImpl(this._self, this._then);

  final ObservationsStateError _self;
  final $Res Function(ObservationsStateError) _then;

/// Create a copy of ObservationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorInfo = null,Object? previous = freezed,}) {
  return _then(ObservationsStateError(
errorInfo: null == errorInfo ? _self.errorInfo : errorInfo // ignore: cast_nullable_to_non_nullable
as ErrorInfo,previous: freezed == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as ObservationsStateLoaded?,
  ));
}

/// Create a copy of ObservationsState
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
