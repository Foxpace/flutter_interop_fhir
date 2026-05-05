// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_workspace.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthWorkspace {

 HealthAvailability get availability; List<LocalPatientProfile> get profiles; HealthSnapshot? get snapshot;
/// Create a copy of HealthWorkspace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthWorkspaceCopyWith<HealthWorkspace> get copyWith => _$HealthWorkspaceCopyWithImpl<HealthWorkspace>(this as HealthWorkspace, _$identity);

  /// Serializes this HealthWorkspace to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthWorkspace&&(identical(other.availability, availability) || other.availability == availability)&&const DeepCollectionEquality().equals(other.profiles, profiles)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,availability,const DeepCollectionEquality().hash(profiles),snapshot);

@override
String toString() {
  return 'HealthWorkspace(availability: $availability, profiles: $profiles, snapshot: $snapshot)';
}


}

/// @nodoc
abstract mixin class $HealthWorkspaceCopyWith<$Res>  {
  factory $HealthWorkspaceCopyWith(HealthWorkspace value, $Res Function(HealthWorkspace) _then) = _$HealthWorkspaceCopyWithImpl;
@useResult
$Res call({
 HealthAvailability availability, List<LocalPatientProfile> profiles, HealthSnapshot? snapshot
});


$HealthAvailabilityCopyWith<$Res> get availability;$HealthSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class _$HealthWorkspaceCopyWithImpl<$Res>
    implements $HealthWorkspaceCopyWith<$Res> {
  _$HealthWorkspaceCopyWithImpl(this._self, this._then);

  final HealthWorkspace _self;
  final $Res Function(HealthWorkspace) _then;

/// Create a copy of HealthWorkspace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? availability = null,Object? profiles = null,Object? snapshot = freezed,}) {
  return _then(_self.copyWith(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as HealthAvailability,profiles: null == profiles ? _self.profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<LocalPatientProfile>,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as HealthSnapshot?,
  ));
}
/// Create a copy of HealthWorkspace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<$Res> get availability {
  
  return $HealthAvailabilityCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}/// Create a copy of HealthWorkspace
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
@JsonSerializable()

class _HealthWorkspace implements HealthWorkspace {
  const _HealthWorkspace({required this.availability, final  List<LocalPatientProfile> profiles = const <LocalPatientProfile>[], this.snapshot}): _profiles = profiles;
  factory _HealthWorkspace.fromJson(Map<String, dynamic> json) => _$HealthWorkspaceFromJson(json);

@override final  HealthAvailability availability;
 final  List<LocalPatientProfile> _profiles;
@override@JsonKey() List<LocalPatientProfile> get profiles {
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_profiles);
}

@override final  HealthSnapshot? snapshot;

/// Create a copy of HealthWorkspace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthWorkspaceCopyWith<_HealthWorkspace> get copyWith => __$HealthWorkspaceCopyWithImpl<_HealthWorkspace>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthWorkspaceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthWorkspace&&(identical(other.availability, availability) || other.availability == availability)&&const DeepCollectionEquality().equals(other._profiles, _profiles)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,availability,const DeepCollectionEquality().hash(_profiles),snapshot);

@override
String toString() {
  return 'HealthWorkspace(availability: $availability, profiles: $profiles, snapshot: $snapshot)';
}


}

/// @nodoc
abstract mixin class _$HealthWorkspaceCopyWith<$Res> implements $HealthWorkspaceCopyWith<$Res> {
  factory _$HealthWorkspaceCopyWith(_HealthWorkspace value, $Res Function(_HealthWorkspace) _then) = __$HealthWorkspaceCopyWithImpl;
@override @useResult
$Res call({
 HealthAvailability availability, List<LocalPatientProfile> profiles, HealthSnapshot? snapshot
});


@override $HealthAvailabilityCopyWith<$Res> get availability;@override $HealthSnapshotCopyWith<$Res>? get snapshot;

}
/// @nodoc
class __$HealthWorkspaceCopyWithImpl<$Res>
    implements _$HealthWorkspaceCopyWith<$Res> {
  __$HealthWorkspaceCopyWithImpl(this._self, this._then);

  final _HealthWorkspace _self;
  final $Res Function(_HealthWorkspace) _then;

/// Create a copy of HealthWorkspace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? availability = null,Object? profiles = null,Object? snapshot = freezed,}) {
  return _then(_HealthWorkspace(
availability: null == availability ? _self.availability : availability // ignore: cast_nullable_to_non_nullable
as HealthAvailability,profiles: null == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<LocalPatientProfile>,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as HealthSnapshot?,
  ));
}

/// Create a copy of HealthWorkspace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HealthAvailabilityCopyWith<$Res> get availability {
  
  return $HealthAvailabilityCopyWith<$Res>(_self.availability, (value) {
    return _then(_self.copyWith(availability: value));
  });
}/// Create a copy of HealthWorkspace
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

// dart format on
