// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bridge_record_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BridgeRecordItem {

 String? get data;@JsonKey(name: 'fhirResourceId') String? get fhirResourceId;@JsonKey(name: 'fhirResourceType') String? get fhirResourceType; String? get kind; int? get medicalResourceType; String? get dataSourceId; String? get recordType; String? get recordId; String? get startTime; String? get endTime;
/// Create a copy of BridgeRecordItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BridgeRecordItemCopyWith<BridgeRecordItem> get copyWith => _$BridgeRecordItemCopyWithImpl<BridgeRecordItem>(this as BridgeRecordItem, _$identity);

  /// Serializes this BridgeRecordItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BridgeRecordItem&&(identical(other.data, data) || other.data == data)&&(identical(other.fhirResourceId, fhirResourceId) || other.fhirResourceId == fhirResourceId)&&(identical(other.fhirResourceType, fhirResourceType) || other.fhirResourceType == fhirResourceType)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.medicalResourceType, medicalResourceType) || other.medicalResourceType == medicalResourceType)&&(identical(other.dataSourceId, dataSourceId) || other.dataSourceId == dataSourceId)&&(identical(other.recordType, recordType) || other.recordType == recordType)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data,fhirResourceId,fhirResourceType,kind,medicalResourceType,dataSourceId,recordType,recordId,startTime,endTime);

@override
String toString() {
  return 'BridgeRecordItem(data: $data, fhirResourceId: $fhirResourceId, fhirResourceType: $fhirResourceType, kind: $kind, medicalResourceType: $medicalResourceType, dataSourceId: $dataSourceId, recordType: $recordType, recordId: $recordId, startTime: $startTime, endTime: $endTime)';
}


}

/// @nodoc
abstract mixin class $BridgeRecordItemCopyWith<$Res>  {
  factory $BridgeRecordItemCopyWith(BridgeRecordItem value, $Res Function(BridgeRecordItem) _then) = _$BridgeRecordItemCopyWithImpl;
@useResult
$Res call({
 String? data,@JsonKey(name: 'fhirResourceId') String? fhirResourceId,@JsonKey(name: 'fhirResourceType') String? fhirResourceType, String? kind, int? medicalResourceType, String? dataSourceId, String? recordType, String? recordId, String? startTime, String? endTime
});




}
/// @nodoc
class _$BridgeRecordItemCopyWithImpl<$Res>
    implements $BridgeRecordItemCopyWith<$Res> {
  _$BridgeRecordItemCopyWithImpl(this._self, this._then);

  final BridgeRecordItem _self;
  final $Res Function(BridgeRecordItem) _then;

/// Create a copy of BridgeRecordItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? fhirResourceId = freezed,Object? fhirResourceType = freezed,Object? kind = freezed,Object? medicalResourceType = freezed,Object? dataSourceId = freezed,Object? recordType = freezed,Object? recordId = freezed,Object? startTime = freezed,Object? endTime = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String?,fhirResourceId: freezed == fhirResourceId ? _self.fhirResourceId : fhirResourceId // ignore: cast_nullable_to_non_nullable
as String?,fhirResourceType: freezed == fhirResourceType ? _self.fhirResourceType : fhirResourceType // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,medicalResourceType: freezed == medicalResourceType ? _self.medicalResourceType : medicalResourceType // ignore: cast_nullable_to_non_nullable
as int?,dataSourceId: freezed == dataSourceId ? _self.dataSourceId : dataSourceId // ignore: cast_nullable_to_non_nullable
as String?,recordType: freezed == recordType ? _self.recordType : recordType // ignore: cast_nullable_to_non_nullable
as String?,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _BridgeRecordItem implements BridgeRecordItem {
  const _BridgeRecordItem({this.data, @JsonKey(name: 'fhirResourceId') this.fhirResourceId, @JsonKey(name: 'fhirResourceType') this.fhirResourceType, this.kind, this.medicalResourceType, this.dataSourceId, this.recordType, this.recordId, this.startTime, this.endTime});
  factory _BridgeRecordItem.fromJson(Map<String, dynamic> json) => _$BridgeRecordItemFromJson(json);

@override final  String? data;
@override@JsonKey(name: 'fhirResourceId') final  String? fhirResourceId;
@override@JsonKey(name: 'fhirResourceType') final  String? fhirResourceType;
@override final  String? kind;
@override final  int? medicalResourceType;
@override final  String? dataSourceId;
@override final  String? recordType;
@override final  String? recordId;
@override final  String? startTime;
@override final  String? endTime;

/// Create a copy of BridgeRecordItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BridgeRecordItemCopyWith<_BridgeRecordItem> get copyWith => __$BridgeRecordItemCopyWithImpl<_BridgeRecordItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BridgeRecordItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BridgeRecordItem&&(identical(other.data, data) || other.data == data)&&(identical(other.fhirResourceId, fhirResourceId) || other.fhirResourceId == fhirResourceId)&&(identical(other.fhirResourceType, fhirResourceType) || other.fhirResourceType == fhirResourceType)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.medicalResourceType, medicalResourceType) || other.medicalResourceType == medicalResourceType)&&(identical(other.dataSourceId, dataSourceId) || other.dataSourceId == dataSourceId)&&(identical(other.recordType, recordType) || other.recordType == recordType)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,data,fhirResourceId,fhirResourceType,kind,medicalResourceType,dataSourceId,recordType,recordId,startTime,endTime);

@override
String toString() {
  return 'BridgeRecordItem(data: $data, fhirResourceId: $fhirResourceId, fhirResourceType: $fhirResourceType, kind: $kind, medicalResourceType: $medicalResourceType, dataSourceId: $dataSourceId, recordType: $recordType, recordId: $recordId, startTime: $startTime, endTime: $endTime)';
}


}

/// @nodoc
abstract mixin class _$BridgeRecordItemCopyWith<$Res> implements $BridgeRecordItemCopyWith<$Res> {
  factory _$BridgeRecordItemCopyWith(_BridgeRecordItem value, $Res Function(_BridgeRecordItem) _then) = __$BridgeRecordItemCopyWithImpl;
@override @useResult
$Res call({
 String? data,@JsonKey(name: 'fhirResourceId') String? fhirResourceId,@JsonKey(name: 'fhirResourceType') String? fhirResourceType, String? kind, int? medicalResourceType, String? dataSourceId, String? recordType, String? recordId, String? startTime, String? endTime
});




}
/// @nodoc
class __$BridgeRecordItemCopyWithImpl<$Res>
    implements _$BridgeRecordItemCopyWith<$Res> {
  __$BridgeRecordItemCopyWithImpl(this._self, this._then);

  final _BridgeRecordItem _self;
  final $Res Function(_BridgeRecordItem) _then;

/// Create a copy of BridgeRecordItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? fhirResourceId = freezed,Object? fhirResourceType = freezed,Object? kind = freezed,Object? medicalResourceType = freezed,Object? dataSourceId = freezed,Object? recordType = freezed,Object? recordId = freezed,Object? startTime = freezed,Object? endTime = freezed,}) {
  return _then(_BridgeRecordItem(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as String?,fhirResourceId: freezed == fhirResourceId ? _self.fhirResourceId : fhirResourceId // ignore: cast_nullable_to_non_nullable
as String?,fhirResourceType: freezed == fhirResourceType ? _self.fhirResourceType : fhirResourceType // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,medicalResourceType: freezed == medicalResourceType ? _self.medicalResourceType : medicalResourceType // ignore: cast_nullable_to_non_nullable
as int?,dataSourceId: freezed == dataSourceId ? _self.dataSourceId : dataSourceId // ignore: cast_nullable_to_non_nullable
as String?,recordType: freezed == recordType ? _self.recordType : recordType // ignore: cast_nullable_to_non_nullable
as String?,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
