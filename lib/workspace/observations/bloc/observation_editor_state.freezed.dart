// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observation_editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObservationEditorState {

 HealthObservationRecordType get selectedType; DateTime get effectiveAt; DateTime get startAt; DateTime get endAt; String? get errorText;
/// Create a copy of ObservationEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObservationEditorStateCopyWith<ObservationEditorState> get copyWith => _$ObservationEditorStateCopyWithImpl<ObservationEditorState>(this as ObservationEditorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObservationEditorState&&(identical(other.selectedType, selectedType) || other.selectedType == selectedType)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.errorText, errorText) || other.errorText == errorText));
}


@override
int get hashCode => Object.hash(runtimeType,selectedType,effectiveAt,startAt,endAt,errorText);

@override
String toString() {
  return 'ObservationEditorState(selectedType: $selectedType, effectiveAt: $effectiveAt, startAt: $startAt, endAt: $endAt, errorText: $errorText)';
}


}

/// @nodoc
abstract mixin class $ObservationEditorStateCopyWith<$Res>  {
  factory $ObservationEditorStateCopyWith(ObservationEditorState value, $Res Function(ObservationEditorState) _then) = _$ObservationEditorStateCopyWithImpl;
@useResult
$Res call({
 HealthObservationRecordType selectedType, DateTime effectiveAt, DateTime startAt, DateTime endAt, String? errorText
});




}
/// @nodoc
class _$ObservationEditorStateCopyWithImpl<$Res>
    implements $ObservationEditorStateCopyWith<$Res> {
  _$ObservationEditorStateCopyWithImpl(this._self, this._then);

  final ObservationEditorState _self;
  final $Res Function(ObservationEditorState) _then;

/// Create a copy of ObservationEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedType = null,Object? effectiveAt = null,Object? startAt = null,Object? endAt = null,Object? errorText = freezed,}) {
  return _then(_self.copyWith(
selectedType: null == selectedType ? _self.selectedType : selectedType // ignore: cast_nullable_to_non_nullable
as HealthObservationRecordType,effectiveAt: null == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as DateTime,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,errorText: freezed == errorText ? _self.errorText : errorText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc


class _ObservationEditorState extends ObservationEditorState {
  const _ObservationEditorState({required this.selectedType, required this.effectiveAt, required this.startAt, required this.endAt, this.errorText}): super._();
  

@override final  HealthObservationRecordType selectedType;
@override final  DateTime effectiveAt;
@override final  DateTime startAt;
@override final  DateTime endAt;
@override final  String? errorText;

/// Create a copy of ObservationEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObservationEditorStateCopyWith<_ObservationEditorState> get copyWith => __$ObservationEditorStateCopyWithImpl<_ObservationEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObservationEditorState&&(identical(other.selectedType, selectedType) || other.selectedType == selectedType)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.errorText, errorText) || other.errorText == errorText));
}


@override
int get hashCode => Object.hash(runtimeType,selectedType,effectiveAt,startAt,endAt,errorText);

@override
String toString() {
  return 'ObservationEditorState(selectedType: $selectedType, effectiveAt: $effectiveAt, startAt: $startAt, endAt: $endAt, errorText: $errorText)';
}


}

/// @nodoc
abstract mixin class _$ObservationEditorStateCopyWith<$Res> implements $ObservationEditorStateCopyWith<$Res> {
  factory _$ObservationEditorStateCopyWith(_ObservationEditorState value, $Res Function(_ObservationEditorState) _then) = __$ObservationEditorStateCopyWithImpl;
@override @useResult
$Res call({
 HealthObservationRecordType selectedType, DateTime effectiveAt, DateTime startAt, DateTime endAt, String? errorText
});




}
/// @nodoc
class __$ObservationEditorStateCopyWithImpl<$Res>
    implements _$ObservationEditorStateCopyWith<$Res> {
  __$ObservationEditorStateCopyWithImpl(this._self, this._then);

  final _ObservationEditorState _self;
  final $Res Function(_ObservationEditorState) _then;

/// Create a copy of ObservationEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedType = null,Object? effectiveAt = null,Object? startAt = null,Object? endAt = null,Object? errorText = freezed,}) {
  return _then(_ObservationEditorState(
selectedType: null == selectedType ? _self.selectedType : selectedType // ignore: cast_nullable_to_non_nullable
as HealthObservationRecordType,effectiveAt: null == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as DateTime,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,errorText: freezed == errorText ? _self.errorText : errorText // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
