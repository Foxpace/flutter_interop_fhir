// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bridge_record_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BridgeRecordItem _$BridgeRecordItemFromJson(Map<String, dynamic> json) =>
    _BridgeRecordItem(
      data: json['data'] as String?,
      fhirResourceId: json['fhirResourceId'] as String?,
      fhirResourceType: json['fhirResourceType'] as String?,
      kind: json['kind'] as String?,
      medicalResourceType: (json['medicalResourceType'] as num?)?.toInt(),
      dataSourceId: json['dataSourceId'] as String?,
      recordType: json['recordType'] as String?,
      recordId: json['recordId'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
    );

Map<String, dynamic> _$BridgeRecordItemToJson(_BridgeRecordItem instance) =>
    <String, dynamic>{
      'data': instance.data,
      'fhirResourceId': instance.fhirResourceId,
      'fhirResourceType': instance.fhirResourceType,
      'kind': instance.kind,
      'medicalResourceType': instance.medicalResourceType,
      'dataSourceId': instance.dataSourceId,
      'recordType': instance.recordType,
      'recordId': instance.recordId,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
    };
