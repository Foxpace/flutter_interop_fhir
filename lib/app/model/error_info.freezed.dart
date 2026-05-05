// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ErrorInfo {

 String get message;@JsonKey(fromJson: _stackTraceFromJson, toJson: _stackTraceToJson) StackTrace? get stackTrace;@JsonKey(includeFromJson: false, includeToJson: false) Object? get object;
/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorInfoCopyWith<ErrorInfo> get copyWith => _$ErrorInfoCopyWithImpl<ErrorInfo>(this as ErrorInfo, _$identity);

  /// Serializes this ErrorInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorInfo&&(identical(other.message, message) || other.message == message)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace)&&const DeepCollectionEquality().equals(other.object, object));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,stackTrace,const DeepCollectionEquality().hash(object));

@override
String toString() {
  return 'ErrorInfo(message: $message, stackTrace: $stackTrace, object: $object)';
}


}

/// @nodoc
abstract mixin class $ErrorInfoCopyWith<$Res>  {
  factory $ErrorInfoCopyWith(ErrorInfo value, $Res Function(ErrorInfo) _then) = _$ErrorInfoCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(fromJson: _stackTraceFromJson, toJson: _stackTraceToJson) StackTrace? stackTrace,@JsonKey(includeFromJson: false, includeToJson: false) Object? object
});




}
/// @nodoc
class _$ErrorInfoCopyWithImpl<$Res>
    implements $ErrorInfoCopyWith<$Res> {
  _$ErrorInfoCopyWithImpl(this._self, this._then);

  final ErrorInfo _self;
  final $Res Function(ErrorInfo) _then;

/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? stackTrace = freezed,Object? object = freezed,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,object: freezed == object ? _self.object : object ,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ErrorInfo extends ErrorInfo {
  const _ErrorInfo({required this.message, @JsonKey(fromJson: _stackTraceFromJson, toJson: _stackTraceToJson) this.stackTrace, @JsonKey(includeFromJson: false, includeToJson: false) this.object}): super._();
  factory _ErrorInfo.fromJson(Map<String, dynamic> json) => _$ErrorInfoFromJson(json);

@override final  String message;
@override@JsonKey(fromJson: _stackTraceFromJson, toJson: _stackTraceToJson) final  StackTrace? stackTrace;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  Object? object;

/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorInfoCopyWith<_ErrorInfo> get copyWith => __$ErrorInfoCopyWithImpl<_ErrorInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ErrorInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorInfo&&(identical(other.message, message) || other.message == message)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace)&&const DeepCollectionEquality().equals(other.object, object));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,stackTrace,const DeepCollectionEquality().hash(object));

@override
String toString() {
  return 'ErrorInfo(message: $message, stackTrace: $stackTrace, object: $object)';
}


}

/// @nodoc
abstract mixin class _$ErrorInfoCopyWith<$Res> implements $ErrorInfoCopyWith<$Res> {
  factory _$ErrorInfoCopyWith(_ErrorInfo value, $Res Function(_ErrorInfo) _then) = __$ErrorInfoCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(fromJson: _stackTraceFromJson, toJson: _stackTraceToJson) StackTrace? stackTrace,@JsonKey(includeFromJson: false, includeToJson: false) Object? object
});




}
/// @nodoc
class __$ErrorInfoCopyWithImpl<$Res>
    implements _$ErrorInfoCopyWith<$Res> {
  __$ErrorInfoCopyWithImpl(this._self, this._then);

  final _ErrorInfo _self;
  final $Res Function(_ErrorInfo) _then;

/// Create a copy of ErrorInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? stackTrace = freezed,Object? object = freezed,}) {
  return _then(_ErrorInfo(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,stackTrace: freezed == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace?,object: freezed == object ? _self.object : object ,
  ));
}


}

// dart format on
