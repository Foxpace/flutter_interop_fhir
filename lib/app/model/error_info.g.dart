// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorInfo _$ErrorInfoFromJson(Map<String, dynamic> json) => _ErrorInfo(
  message: json['message'] as String,
  stackTrace: _stackTraceFromJson(json['stackTrace'] as String?),
);

Map<String, dynamic> _$ErrorInfoToJson(_ErrorInfo instance) =>
    <String, dynamic>{
      'message': instance.message,
      'stackTrace': _stackTraceToJson(instance.stackTrace),
    };
