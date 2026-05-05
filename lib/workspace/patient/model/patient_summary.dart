import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/model/bridge/bridge_record_item.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/fhir/fhir_patient_resource.dart';

part 'patient_summary.freezed.dart';
part 'patient_summary.g.dart';

@freezed
abstract class PatientSummary with _$PatientSummary {
  const PatientSummary._();

  const factory PatientSummary({
    required String id,
    required String displayName,
    String? gender,
    String? birthDate,
  }) = _PatientSummary;

  factory PatientSummary.fromJson(Map<String, dynamic> json) =>
      _$PatientSummaryFromJson(json);

  static PatientSummary? fromBridgeItem(BridgeRecordItem bridgeItem) {
    final data = bridgeItem.data;
    if (data == null || data.isEmpty) {
      return null;
    }

    final resource = FhirPatientResource.fromJson(
      jsonDecode(data) as Map<String, dynamic>,
    );
    if (resource.resourceType != 'Patient') {
      return null;
    }

    return PatientSummary(
      id: resource.id ?? bridgeItem.fhirResourceId ?? 'unknown',
      displayName: resource.displayName,
      gender: resource.gender,
      birthDate: resource.birthDate,
    );
  }
}
