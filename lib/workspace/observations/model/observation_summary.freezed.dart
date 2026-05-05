// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'observation_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObservationSummary {

 String get id; String get title; String get value; ObservationKind get kind; String? get unit; String? get category; String? get status; DateTime? get effectiveAt; String? get sourceId; String? get fhirObservationJson; String? get recordType; String? get recordId; DateTime? get startAt; DateTime? get endAt; double? get primaryNumericValue; double? get secondaryNumericValue; int? get medicalResourceType; String? get medicalDataSourceId;
/// Create a copy of ObservationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObservationSummaryCopyWith<ObservationSummary> get copyWith => _$ObservationSummaryCopyWithImpl<ObservationSummary>(this as ObservationSummary, _$identity);

  /// Serializes this ObservationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObservationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.value, value) || other.value == value)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.fhirObservationJson, fhirObservationJson) || other.fhirObservationJson == fhirObservationJson)&&(identical(other.recordType, recordType) || other.recordType == recordType)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.primaryNumericValue, primaryNumericValue) || other.primaryNumericValue == primaryNumericValue)&&(identical(other.secondaryNumericValue, secondaryNumericValue) || other.secondaryNumericValue == secondaryNumericValue)&&(identical(other.medicalResourceType, medicalResourceType) || other.medicalResourceType == medicalResourceType)&&(identical(other.medicalDataSourceId, medicalDataSourceId) || other.medicalDataSourceId == medicalDataSourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,value,kind,unit,category,status,effectiveAt,sourceId,fhirObservationJson,recordType,recordId,startAt,endAt,primaryNumericValue,secondaryNumericValue,medicalResourceType,medicalDataSourceId);

@override
String toString() {
  return 'ObservationSummary(id: $id, title: $title, value: $value, kind: $kind, unit: $unit, category: $category, status: $status, effectiveAt: $effectiveAt, sourceId: $sourceId, fhirObservationJson: $fhirObservationJson, recordType: $recordType, recordId: $recordId, startAt: $startAt, endAt: $endAt, primaryNumericValue: $primaryNumericValue, secondaryNumericValue: $secondaryNumericValue, medicalResourceType: $medicalResourceType, medicalDataSourceId: $medicalDataSourceId)';
}


}

/// @nodoc
abstract mixin class $ObservationSummaryCopyWith<$Res>  {
  factory $ObservationSummaryCopyWith(ObservationSummary value, $Res Function(ObservationSummary) _then) = _$ObservationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String title, String value, ObservationKind kind, String? unit, String? category, String? status, DateTime? effectiveAt, String? sourceId, String? fhirObservationJson, String? recordType, String? recordId, DateTime? startAt, DateTime? endAt, double? primaryNumericValue, double? secondaryNumericValue, int? medicalResourceType, String? medicalDataSourceId
});




}
/// @nodoc
class _$ObservationSummaryCopyWithImpl<$Res>
    implements $ObservationSummaryCopyWith<$Res> {
  _$ObservationSummaryCopyWithImpl(this._self, this._then);

  final ObservationSummary _self;
  final $Res Function(ObservationSummary) _then;

/// Create a copy of ObservationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? value = null,Object? kind = null,Object? unit = freezed,Object? category = freezed,Object? status = freezed,Object? effectiveAt = freezed,Object? sourceId = freezed,Object? fhirObservationJson = freezed,Object? recordType = freezed,Object? recordId = freezed,Object? startAt = freezed,Object? endAt = freezed,Object? primaryNumericValue = freezed,Object? secondaryNumericValue = freezed,Object? medicalResourceType = freezed,Object? medicalDataSourceId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ObservationKind,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,effectiveAt: freezed == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,fhirObservationJson: freezed == fhirObservationJson ? _self.fhirObservationJson : fhirObservationJson // ignore: cast_nullable_to_non_nullable
as String?,recordType: freezed == recordType ? _self.recordType : recordType // ignore: cast_nullable_to_non_nullable
as String?,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime?,primaryNumericValue: freezed == primaryNumericValue ? _self.primaryNumericValue : primaryNumericValue // ignore: cast_nullable_to_non_nullable
as double?,secondaryNumericValue: freezed == secondaryNumericValue ? _self.secondaryNumericValue : secondaryNumericValue // ignore: cast_nullable_to_non_nullable
as double?,medicalResourceType: freezed == medicalResourceType ? _self.medicalResourceType : medicalResourceType // ignore: cast_nullable_to_non_nullable
as int?,medicalDataSourceId: freezed == medicalDataSourceId ? _self.medicalDataSourceId : medicalDataSourceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ObservationSummary extends ObservationSummary {
  const _ObservationSummary({required this.id, required this.title, required this.value, required this.kind, this.unit, this.category, this.status, this.effectiveAt, this.sourceId, this.fhirObservationJson, this.recordType, this.recordId, this.startAt, this.endAt, this.primaryNumericValue, this.secondaryNumericValue, this.medicalResourceType, this.medicalDataSourceId}): super._();
  factory _ObservationSummary.fromJson(Map<String, dynamic> json) => _$ObservationSummaryFromJson(json);

@override final  String id;
@override final  String title;
@override final  String value;
@override final  ObservationKind kind;
@override final  String? unit;
@override final  String? category;
@override final  String? status;
@override final  DateTime? effectiveAt;
@override final  String? sourceId;
@override final  String? fhirObservationJson;
@override final  String? recordType;
@override final  String? recordId;
@override final  DateTime? startAt;
@override final  DateTime? endAt;
@override final  double? primaryNumericValue;
@override final  double? secondaryNumericValue;
@override final  int? medicalResourceType;
@override final  String? medicalDataSourceId;

/// Create a copy of ObservationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObservationSummaryCopyWith<_ObservationSummary> get copyWith => __$ObservationSummaryCopyWithImpl<_ObservationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ObservationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObservationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.value, value) || other.value == value)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.category, category) || other.category == category)&&(identical(other.status, status) || other.status == status)&&(identical(other.effectiveAt, effectiveAt) || other.effectiveAt == effectiveAt)&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.fhirObservationJson, fhirObservationJson) || other.fhirObservationJson == fhirObservationJson)&&(identical(other.recordType, recordType) || other.recordType == recordType)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.primaryNumericValue, primaryNumericValue) || other.primaryNumericValue == primaryNumericValue)&&(identical(other.secondaryNumericValue, secondaryNumericValue) || other.secondaryNumericValue == secondaryNumericValue)&&(identical(other.medicalResourceType, medicalResourceType) || other.medicalResourceType == medicalResourceType)&&(identical(other.medicalDataSourceId, medicalDataSourceId) || other.medicalDataSourceId == medicalDataSourceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,value,kind,unit,category,status,effectiveAt,sourceId,fhirObservationJson,recordType,recordId,startAt,endAt,primaryNumericValue,secondaryNumericValue,medicalResourceType,medicalDataSourceId);

@override
String toString() {
  return 'ObservationSummary(id: $id, title: $title, value: $value, kind: $kind, unit: $unit, category: $category, status: $status, effectiveAt: $effectiveAt, sourceId: $sourceId, fhirObservationJson: $fhirObservationJson, recordType: $recordType, recordId: $recordId, startAt: $startAt, endAt: $endAt, primaryNumericValue: $primaryNumericValue, secondaryNumericValue: $secondaryNumericValue, medicalResourceType: $medicalResourceType, medicalDataSourceId: $medicalDataSourceId)';
}


}

/// @nodoc
abstract mixin class _$ObservationSummaryCopyWith<$Res> implements $ObservationSummaryCopyWith<$Res> {
  factory _$ObservationSummaryCopyWith(_ObservationSummary value, $Res Function(_ObservationSummary) _then) = __$ObservationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String value, ObservationKind kind, String? unit, String? category, String? status, DateTime? effectiveAt, String? sourceId, String? fhirObservationJson, String? recordType, String? recordId, DateTime? startAt, DateTime? endAt, double? primaryNumericValue, double? secondaryNumericValue, int? medicalResourceType, String? medicalDataSourceId
});




}
/// @nodoc
class __$ObservationSummaryCopyWithImpl<$Res>
    implements _$ObservationSummaryCopyWith<$Res> {
  __$ObservationSummaryCopyWithImpl(this._self, this._then);

  final _ObservationSummary _self;
  final $Res Function(_ObservationSummary) _then;

/// Create a copy of ObservationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? value = null,Object? kind = null,Object? unit = freezed,Object? category = freezed,Object? status = freezed,Object? effectiveAt = freezed,Object? sourceId = freezed,Object? fhirObservationJson = freezed,Object? recordType = freezed,Object? recordId = freezed,Object? startAt = freezed,Object? endAt = freezed,Object? primaryNumericValue = freezed,Object? secondaryNumericValue = freezed,Object? medicalResourceType = freezed,Object? medicalDataSourceId = freezed,}) {
  return _then(_ObservationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ObservationKind,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,effectiveAt: freezed == effectiveAt ? _self.effectiveAt : effectiveAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sourceId: freezed == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String?,fhirObservationJson: freezed == fhirObservationJson ? _self.fhirObservationJson : fhirObservationJson // ignore: cast_nullable_to_non_nullable
as String?,recordType: freezed == recordType ? _self.recordType : recordType // ignore: cast_nullable_to_non_nullable
as String?,recordId: freezed == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String?,startAt: freezed == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endAt: freezed == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime?,primaryNumericValue: freezed == primaryNumericValue ? _self.primaryNumericValue : primaryNumericValue // ignore: cast_nullable_to_non_nullable
as double?,secondaryNumericValue: freezed == secondaryNumericValue ? _self.secondaryNumericValue : secondaryNumericValue // ignore: cast_nullable_to_non_nullable
as double?,medicalResourceType: freezed == medicalResourceType ? _self.medicalResourceType : medicalResourceType // ignore: cast_nullable_to_non_nullable
as int?,medicalDataSourceId: freezed == medicalDataSourceId ? _self.medicalDataSourceId : medicalDataSourceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
