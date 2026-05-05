import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/model/bridge/bridge_record_item.dart';
import 'package:flutter_interop_fhir/workspace/model/health_observation_input.dart';
import 'package:flutter_interop_fhir/workspace/observations/model/fhir/fhir_observation_resource.dart';

part 'observation_summary.freezed.dart';
part 'observation_summary.g.dart';

enum ObservationKind {
  @JsonValue('vital-signs')
  vitalSigns('vital-signs', 'Vital sign'),
  @JsonValue('body-measurement')
  bodyMeasurement('body-measurement', 'Body measurement'),
  @JsonValue('activity')
  activity('activity', 'Activity'),
  @JsonValue('laboratory')
  laboratory('laboratory', 'Laboratory');

  const ObservationKind(this.wireValue, this.label);

  final String wireValue;
  final String label;

  static ObservationKind? tryParse(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    return values.where((kind) => kind.wireValue == value).firstOrNull;
  }

  static ObservationKind fromBridgeKind(
    String? value, {
    required int? medicalResourceType,
  }) {
    final parsed = tryParse(value);
    if (parsed != null) {
      return parsed;
    }
    return (medicalResourceType ?? ObservationSummary.medicalVitalSignsType) ==
            ObservationSummary.medicalVitalSignsType
        ? ObservationKind.vitalSigns
        : ObservationKind.laboratory;
  }

  static ObservationKind fromRecordType(HealthObservationRecordType type) =>
      switch (type) {
        HealthObservationRecordType.steps => ObservationKind.activity,
        HealthObservationRecordType.weight => ObservationKind.bodyMeasurement,
        HealthObservationRecordType.height => ObservationKind.bodyMeasurement,
        HealthObservationRecordType.bloodGlucose => ObservationKind.vitalSigns,
        HealthObservationRecordType.bloodPressure => ObservationKind.vitalSigns,
        HealthObservationRecordType.heartRate => ObservationKind.vitalSigns,
      };
}

@freezed
abstract class ObservationSummary with _$ObservationSummary {
  const ObservationSummary._();

  const factory ObservationSummary({
    required String id,
    required String title,
    required String value,
    required ObservationKind kind,
    String? unit,
    String? category,
    String? status,
    DateTime? effectiveAt,
    String? sourceId,
    String? fhirObservationJson,
    String? recordType,
    String? recordId,
    DateTime? startAt,
    DateTime? endAt,
    double? primaryNumericValue,
    double? secondaryNumericValue,
    int? medicalResourceType,
    String? medicalDataSourceId,
  }) = _ObservationSummary;

  factory ObservationSummary.fromJson(Map<String, dynamic> json) =>
      _$ObservationSummaryFromJson(json);

  String get displayValue =>
      unit == null || unit!.isEmpty ? value : '$value $unit';

  String get kindLabel => kind.label;

  String get resolvedFhirObservationJson =>
      fhirObservationJson ?? _buildFhirObservationJson();

  bool get hasFhirObservation => resolvedFhirObservationJson.isNotEmpty;

  bool get supportsEdit => toObservationInput() != null;

  bool get supportsDelete =>
      (recordType != null && recordId != null) ||
      (medicalDataSourceId != null && id.isNotEmpty);

  static ObservationSummary? fromBridgeItem(BridgeRecordItem bridgeItem) {
    final data = bridgeItem.data;
    if (data == null || data.isEmpty) {
      return null;
    }

    final resource = FhirObservationResource.fromJson(
      jsonDecode(data) as Map<String, dynamic>,
    );
    if (resource.resourceType != 'Observation') {
      return null;
    }

    final value = resource.observationValue;
    if (value == null || value.$1.isEmpty) {
      return null;
    }

    final numericValues = resource.numericValues;

    return ObservationSummary(
      id: resource.id ?? bridgeItem.fhirResourceId ?? 'unknown',
      title: resource.title,
      value: value.$1,
      unit: value.$2,
      kind: ObservationKind.fromBridgeKind(
        bridgeItem.kind,
        medicalResourceType: bridgeItem.medicalResourceType,
      ),
      category: resource.categoryLabel,
      status: resource.status,
      effectiveAt: resource.effectiveAt,
      sourceId: bridgeItem.dataSourceId,
      fhirObservationJson: data,
      recordType: bridgeItem.recordType,
      recordId: bridgeItem.recordId,
      startAt: _parseDateTime(bridgeItem.startTime),
      endAt: _parseDateTime(bridgeItem.endTime),
      primaryNumericValue: numericValues.$1,
      secondaryNumericValue: numericValues.$2,
      medicalResourceType: bridgeItem.medicalResourceType,
      medicalDataSourceId: bridgeItem.dataSourceId,
    );
  }

  ObservationSummary ensureFhirObservation({String? patientId}) {
    if (_usesStoredMedicalFhirObservation) {
      return this;
    }
    return copyWith(
      fhirObservationJson: _buildFhirObservationJson(patientId: patientId),
    );
  }

  bool get _usesStoredMedicalFhirObservation =>
      medicalDataSourceId != null && fhirObservationJson?.isNotEmpty == true;

  HealthObservationInput? toObservationInput() {
    final type = switch (recordType) {
      'steps' => HealthObservationRecordType.steps,
      'weight' => HealthObservationRecordType.weight,
      'height' => HealthObservationRecordType.height,
      'blood-glucose' => HealthObservationRecordType.bloodGlucose,
      'blood-pressure' => HealthObservationRecordType.bloodPressure,
      'heart-rate' => HealthObservationRecordType.heartRate,
      _ => null,
    };
    if (type == null || effectiveAt == null || primaryNumericValue == null) {
      return null;
    }

    return HealthObservationInput(
      recordId: recordId,
      type: type,
      effectiveAt: effectiveAt!,
      startAt: startAt,
      endAt: endAt,
      primaryValue: primaryNumericValue!,
      secondaryValue: secondaryNumericValue,
    );
  }

  String _buildFhirObservationJson({String? patientId}) => jsonEncode(
    FhirObservationResource.fromSummary(
      summary: this,
      patientId: patientId,
    ).toJson(),
  );

  static const medicalVitalSignsType = 5;
}

DateTime? _parseDateTime(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return DateTime.tryParse(value);
}
