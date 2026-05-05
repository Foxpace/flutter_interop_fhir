import 'package:freezed_annotation/freezed_annotation.dart';

part 'bridge_record_item.freezed.dart';
part 'bridge_record_item.g.dart';

@freezed
abstract class BridgeRecordItem with _$BridgeRecordItem {
  const factory BridgeRecordItem({
    String? data,
    @JsonKey(name: 'fhirResourceId') String? fhirResourceId,
    @JsonKey(name: 'fhirResourceType') String? fhirResourceType,
    String? kind,
    int? medicalResourceType,
    String? dataSourceId,
    String? recordType,
    String? recordId,
    String? startTime,
    String? endTime,
  }) = _BridgeRecordItem;

  factory BridgeRecordItem.fromJson(Map<String, dynamic> json) =>
      _$BridgeRecordItemFromJson(json);
}
